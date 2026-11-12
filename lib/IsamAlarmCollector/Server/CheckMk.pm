package IsamAlarmCollector::Server::CheckMk;
use Mojo::Base -base,-signatures,-async_await;
use Mojo::Server::Daemon;
use IO::Socket;
use IsamAlarmCollector::Model::AlarmInfo;
use Time::Piece;
use Mojo::JSON qw(decode_json encode_json);
use Mojo::Util qw(dumper);
use Mojo::File;

has 'daemon' => sub {
    die "daemon is not set yet";
};

has listen => 'http://*:6559';
has 'tl';

has alarmInfo => sub {
    IsamAlarmCollector::Model::AlarmInfo->new;
};

has alarmFilter => sub {
    shift->app->config->{alarmFilter};
};

has 'daemon';
has 'app';
has log => sub {
    shift->app->log;
};

sub new ($class,@args) {
    my $self = $class->SUPER::new(@args);
    my $daemon = Mojo::Server::Daemon->new(listen => [$self->listen]);
    $daemon->unsubscribe('request')->on(request => sub ($daemon, $tx) { 
        # Request
        my ($ip) = ( $tx->req->url->path =~ m{/([^/]+)$} );
        # Response
        if (not $ip){
            $tx->res->code(404);
            $tx->res->headers->content_type('text/plain');
            $tx->res->body("Not Found");
            $tx->resume;
            return;
        } 
        $self->log->debug("connection from ".$tx->remote_address. " for $ip");
        $tx->res->headers->content_type('text/plain');
        # Answer every request. An error goes into the status line, which
        # the special agent shows in Checkmk when it gives up on the reply.
        $self->checkMkStatus($ip)->then(sub ($status) {
            $tx->res->code(200);
            $tx->res->body($status);
        }, sub ($err) {
            my ($msg) = split /\n/, "$err";
            $msg =~ s/[^\x20-\x7e]//g;
            $msg = "Reading alarms from $ip failed: $msg";
            $self->log->error($msg);
            $tx->res->code(500);
            $tx->res->message($msg);
            $tx->res->body("$msg\n");
        })->finally(sub {
            $tx->resume;
        });
    });

    # my $id = Mojo::IOLoop->server({port => $self->port} => 
    #     sub ($loop, $stream, $id) {
    #         $self->log->debug("connection from ".$stream->handle->peerhost);
    #         $stream->write($self->checkMkStatus);
    #         $loop->remove($id);
    #     }
    # );
    $self->daemon($daemon);
    $daemon->start;
    $self->log->debug("http listener ready");
    return $self;
}

sub start ($self) {
    $self->tl->on(trap => async sub ($tl,$data) {
        my $trap = $data->{payload}{pdu_type}{snmpv2_trap};
        my $snmpTrapOID = $trap->{varbindlist}[1]{value}{oid};
        my $srcAddress = $data->{srcAddress};
        my $community = $data->{payload}{community};
        $self->log->debug("tarp $snmpTrapOID from $srcAddress");
        # loadAlarms logs the error itself
        $self->loadAlarms($srcAddress,$community)->catch(sub ($err) {});
    });
    $self->log->debug("trap listener ready");
}

sub loadAlarms ($self,$srcAddress,$community) {
    $self->log->debug("loading alarmMap and activeAlarmMap from $srcAddress");
    my $snmp =
        IsamAlarmCollector::Model::SNMP->new(
            app => $self->app,
            host => $srcAddress,
            community => $community
        );
    $self->communityCache($srcAddress,$community);
    Mojo::Promise->all(
        $self->alarmMap->{$srcAddress} ? () : (
        $snmp->get_alarm_map_p()->then(sub ($am) {
            $self->log->debug("alarmMap for $srcAddress populated");
            $self->alarmMap->{$srcAddress} = $am;
        })),
        $snmp->get_active_alarm_map_p()->then(sub ($aam ) {
            $self->log->debug("activeAlarmMap for $srcAddress populated");
            $self->activeAlarmMap->{$srcAddress} = $aam;
        })
    )->catch(sub ($err) {
        $self->log->error("loading alarms from $srcAddress: $err");
        return Mojo::Promise->reject($err);
    });
}

has communityCacheFile => sub {
    Mojo::File->new("/var/tmp/isam-contacts.$<.json");
};

has communityCacheData => sub ($self) {
    eval { decode_json($self->communityCacheFile->slurp) } // {};
};

sub communityCache ($self,$srcAddress,$community=undef) {
    my $backupFile = $self->communityCacheFile;
    my $cache = $self->communityCacheData;
    if (not defined $community){
        return $cache->{community}{$srcAddress} 
            // $self->app->config->{community};
    }
    if (not $cache->{community}{$srcAddress} or $cache->{community}{$srcAddress} ne $community) {
        $self->log->debug("updating community cache for $srcAddress");
        $cache->{community}{$srcAddress} = $community;
        $backupFile->spurt(encode_json($cache));
    }
    return $community;
}

has alarmMap => sub ($self) {
    {}
};

has activeAlarmMap => sub ($self) {
    {}
};

async sub checkMkStatus ($self,$ip) {
    if (not $self->alarmMap->{$ip} or not $self->activeAlarmMap->{$ip}) {
        my $community = $self->communityCache($ip);
        await $self->loadAlarms($ip,$community);
    }
    my $ret = '<<<isam_alarm_status:sep(0)>>>'."\n";
        for my $typeId (sort { $a <=> $b } keys %{$self->alarmFilter}) {
        for my $numberId (sort { $a <=> $b } 
            @{$self->alarmFilter->{$typeId}}) {
            my $info = $self->alarmInfo->lookup($typeId,$numberId);
            my $alarm = $self->alarmMap->{$ip}{$typeId}{$numberId};
            my $activeAlarm = 
                $self->activeAlarmMap->{$ip}{$typeId}{$numberId};
            my %row = ( status => $activeAlarm ? 2 : 0, info => 'No active alarms' );
            $row{service} = "$info->{Type}\[$typeId]/$info->{CliName}\[$numberId]";
            if ($activeAlarm) {
                my $lastTime = [sort {$a->{Time} cmp $b->{Time}} @$activeAlarm]->[-1]->{Time};
                $row{info} = <<INFO_END;
$info->{Description} [$lastTime]
Category: $alarm->{Category}
Severity: $alarm->{Severity}
Service Affecting: $alarm->{SrvAff}
Description: $info->{Description}
Repair: $info->{Repair}

INFO_END
                for my $s (sort { $b->{Time} cmp $a->{Time} } @$activeAlarm) {
                    $row{info} .= "$s->{Time} - Idx1:$s->{Index1}/Idx2:$s->{Index2} \n";
                    $row{info} .= "Note: $s->{Note}\n\n" if $s->{Note};
                }
            }
            $ret .= encode_json(\%row)."\n";
        }
    }
    return $ret;
}

sub stop ($self) {
    $self->daemon->stop;    
}

sub DESTROY ($self) {
    $self->stop;
}

1;