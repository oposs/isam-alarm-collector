package IsamAlarmCollector::Server::TrapListener;

=head1 NAME

IsamAlarmCollector::Server::TrapListener - receive and unpack snmp traps

=head1 SYNOPSIS

 use IsamAlarmCollector::Server::TrapListener;
 use Mojo::Util qw(dumper);

 my $tl = IsamAlarmCollector::Server::TrapListener->new(
    port => 4000
    address => '10.12.22.1'
 );

 $tl->on(trap => sub ($tl,$data) {
    print dumper $data;
 });
 Mojo::IOLoop->start

=head1 DESCRIPTION

Listen for udp packets and try to unpack them using the snmp trap ASN.

=cut

use Mojo::Base 'Mojo::EventEmitter', -signatures, -async_await;
use Mojo::Exception;
# test with $ snmptrap -c public -v 2c 127.0.0.1:4000 "" 1.3.6.1.2.1.43.18.2.0.1
use EV;
use AnyEvent::Handle::UDP;
use AnyEvent::Socket;
use Convert::ASN1;

has 'app';
has log => sub {
    shift->app->log;
};

has port => 162;
has address => '0.0.0.0';
has snmpASN => sub ($self) {
    my $asn = Convert::ASN1->new->prepare(<<ASN_END);
        PDU ::= SEQUENCE {
            version   INTEGER,
            community STRING,
            pdu_type  PDUs
        }
        PDUs ::= CHOICE {
            response        Response_PDU,
            trap            Trap_PDU,
            inform_request  InformRequest_PDU,
            snmpv2_trap     SNMPv2_Trap_PDU
        }
        Response_PDU      ::= [2] IMPLICIT PDUv2
        Trap_PDU          ::= [4] IMPLICIT PDUv1
        InformRequest_PDU ::= [6] IMPLICIT PDUv2
        SNMPv2_Trap_PDU   ::= [7] IMPLICIT PDUv2
    
        IPAddress ::= [APPLICATION 0] STRING
        Counter32 ::= [APPLICATION 1] INTEGER
        Guage32   ::= [APPLICATION 2] INTEGER
        TimeTicks ::= [APPLICATION 3] INTEGER
        Opaque    ::= [APPLICATION 4] STRING
        Counter64 ::= [APPLICATION 6] INTEGER
    
        PDUv1 ::= SEQUENCE {
            ent_oid         OBJECT IDENTIFIER,
            agent_addr      IPAddress,
            generic_trap    INTEGER,
            specific_trap   INTEGER,
            timeticks       TimeTicks,
            varbindlist     VARBINDS
        }
        PDUv2 ::= SEQUENCE {
            request_id      INTEGER,
            error_status    INTEGER,
            error_index     INTEGER,
            varbindlist     VARBINDS
        }
        VARBINDS ::= SEQUENCE OF SEQUENCE {
            oid    OBJECT IDENTIFIER,
            value  CHOICE {
                integer   INTEGER,
                string    STRING,
                oid       OBJECT IDENTIFIER,
                ipaddr    IPAddress,
                counter32 Counter32,
                guage32   Guage32,
                timeticks TimeTicks,
                opaque    Opaque,
                counter64 Counter64,
                null      NULL
            }
        }
ASN_END
    return $asn->find('PDU');
};

sub new ($class,@args) {
    my $self = $class->SUPER::new(@args);
    AnyEvent::Handle::UDP->new(
        bind => [ $self->address,$self->port],
        on_recv => sub ($datagram, $ae_handle, $client_addr) {
            my ($service,$host) 
                = AnyEvent::Socket::unpack_sockaddr $client_addr;
            if (my $trap = eval {
                $self->unpackTrapDatagram($datagram);
            }){
                $self->emit(
                    trap => {
                        srcAddress => format_address $host,
                        srcPort => $service,
                        payload => $trap
                    }
                );
                return;
            }
            if ($@){
                if (ref $@ and $@->isa('Mojo::Exception')){
                    $self->log->debug($@->message)
                }
                else {
                    die $@;
                }
            }
        }
    );
    return $self;
}

sub unpackTrapDatagram ($self,$datagram) {
    my $asn = $self->snmpASN;
    my $trap = $asn->decode($datagram);
    if (my $err = $asn->error) {
        Mojo::Exception->throw($err);
    }
    return $trap;
}
1;

=head1 ACKNOWLEDGEMENT

The code for parsing the traps has been heavily inspired by L<Net::SNMPTrapd>.

=head1 LICENSE

This program is free software, you can redistribute it and/or modify it under the terms of the Artistic License version 2.0.

=head1 COPYRIGHT

Copyright (c) 2020 by Oetiker+Partner AG. All rights reserved.

=head1 AUTHORS

S<Tobias Oetiker E<lt>tobi@oetiker.chE<gt>>

=cut