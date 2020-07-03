package IsamAlarmCollector::Command::collect;

use Mojo::Base 'Mojolicious::Command', -signatures, -async_await;
use Getopt::Long qw(GetOptionsFromArray :config no_auto_abbrev no_ignore_case);
use Pod::Usage;
use Mojo::Util qw(dumper);
use Mojo::JSON qw(encode_json);

use IsamAlarmCollector::Server::TrapListener;
use IsamAlarmCollector::Model::MIB;
use IsamAlarmCollector::Model::SNMP;
has description => "ISAM Alarm Collector\n";
has usage       => <<"EOF";
usage: $0 collect [option]

  --port=i

EOF

my %opt = (
    port => 162,
);

has log => sub ($self) {
    return $self->app->log;
};

has mib => sub ($self) {
    return IsamAlarmCollector::Model::MIB->new(app=>$self->app);
};

sub run ($self,@args) {
    GetOptionsFromArray \@args, \%opt,qw(port=i) or exit 1;
    #say $self->mib->convert_oid('1.3.6.1.4.1.637.61.1');
    #exit 0;
    my $tl = IsamAlarmCollector::Server::TrapListener->new(
        port => $opt{port}
    );
    $tl->on(trap => async sub ($tl,$data) {
        my $trap = $data->{payload}{pdu_type}{snmpv2_trap};
        my $snmpTrapOID = $trap->{varbindlist}[1]{value}{oid};
        my $srcAddress = $data->{srcAddress};
        my $community = $data->{payload}{community};
        $self->log->debug("tarp $snmpTrapOID from $srcAddress");
        for ($snmpTrapOID){
            /^.*$/ && do {
                my $snmp = IsamAlarmCollector::Model::SNMP->new(
                    app => $self->app,
                    host => $srcAddress,
                    community => $community
                );
                $snmp->get_alarm_changes_p()->then(sub ($alarms) {
                    print dumper $alarms;
                })->catch(sub ($err) {
                    $self->log->error($err);
                });
            };
        }
        $self->mib->oid_convert($data);        
    });
    $self->log->info("Starting UDP Collector on port $opt{port}");
    Mojo::IOLoop->start unless Mojo::IOLoop->is_running;
}



1;
__END__


sub AlarmId ($AlarmType,$AlarmNumber) { 
    $AlarmType * 2**16 + $AlarmNumber
}



sub AlarmOid($severity,$type,$id) {
    return "1.3.6.1.4.1.637.61.1.3.".$AlarmSeverity{$severity}.".1.2.".AlarmId($type,$number);
}

1.3.6.1.4.1.637.61.1.3.$severity_oid.1.2.$number

1.3.6.1.2.1.1.3.0 - sysUpTimeInstance

1.3.6.1.6.3.1.1.4.1.0 - snmpTrapOID 

1.3.6.1.4.1.637.61.1.3.x
asam(1)
  asamAlarmMIB(3)
    asamAlarmTable(1)
    AsamAlarmEntry ::= SEQUENCE {
      asamAlarmId             INTEGER (0..4294967295),
      asamAlarmCategory       AsamAlarmCategoryType,
      asamAlarmSeverity       AsamAlarmSeverityType,
      asamAlarmServAffect     AsamAlarmServAffType, 
      asamAlarmOnThreshold    INTEGER (0..4294967295), 
      asamAlarmOffThreshold   INTEGER (0..4294967295), 
      asamAlarmOnTimebase     TimeTicks, 
      asamAlarmOffTimebase    TimeTicks, 
      asamAlarmRepMode        AsamAlarmModeType,
      asamAlarmLogMode        AsamAlarmModeType,
      asamAlarmEntryConfigState RowConfigState
   }

    asamAlarmChangeOccurredTrapEnable(2)
    asamNumberofAlarmChanges(3)
    asamNumberofAlarmEntries(4)
    asamCurrentAlarmSeverityStatus(5)
    asamCurrentAlarmTable(7)
    AsamCurrentAlarmEntry ::= SEQUENCE {
      asamCurrentAlarmIndex      INTEGER (0..4294967295),
      asamCurrentAlarmType       AsamAlarmType,
      asamCurrentAlarmStatus     INTEGER (0..4294967295),
      asamCurrentAlarmIndex1     INTEGER (0..4294967295),
      asamCurrentAlarmIndex2     INTEGER (0..4294967295),
      asamCurrentAlarmPtr        OBJECT IDENTIFIER,
      asamCurrentAlarmTime       NetworkTimeInSeconds,
      asamCurrentAlarmAddInfo    DisplayString
   }
    asamAlarmLogLastEntry(8)
    asamAlarmLogReset(9)
    asamAlarmLogResetTime(10)
    asamAlarmLogSeverityLevel(11)
    asamAlarmLogBufferSize(12)
    asamAlarmLogFullAction(13)  1 = wrap
    asamAlarmLogOverflowed(14)
    asamAlarmLogTable(15) .1 ... 
    AsamAlarmLogEntry ::= SEQUENCE {
      asamAlarmLogIndex               INTEGER (0..4294967295),
      asamAlarmLogAlarmType           AsamAlarmType,
      asamAlarmLogAlarmStatus         INTEGER (0..4294967295),
      asamAlarmLogStatusChange        INTEGER (0..4294967295),
      asamAlarmLogIndex1              INTEGER (0..4294967295),
      asamAlarmLogIndex2              INTEGER (0..4294967295),
      asamAlarmLogPtr                 OBJECT IDENTIFIER,
      asamAlarmLogTime                NetworkTimeInSeconds,
      asamAlarmLogAddInfo             DisplayString,
      asamAlarmLogBasicAlarmId        INTEGER (0..4294967295)
      }

    asamAlarmSnapshotTableStatus(16)
    asamAlarmSnapshotOwner(17)
    asamAlarmSnapshotTimeout(18)
    asamAlarmSnapshotSeverityLevel(19)
    asamNumberOfAlarmSnapshotEntries(20)
    asamNumberOfTotalChanges(23)
    asamNumberOfIndeterminateChanges(24)
    asamNumberOfWarningChanges(25)
    asamNumberOfMinorChanges(26)
    asamNumberOfMajorChanges(27)
    asamNumberOfCriticalChanges(28)

1.3.6.1.4.1.637.61.1.6.4
asam(1)
  asamItfMIB(6)
    asamPhyItfNumberChangeOccurred(4)

1.3.6.1.4.1.637.61.1.23.1.6.0
asam(1)
  asamEquipmentMIB(23)
    eqptAsam(1)
      eqptHwNumberOfChanges(6)

1.3.6.1.4.1.637.61.1.11.9.0
asam(1)
  asamTransactionMIB(11)
    asamNumberOfSets(9)

1.3.6.1.4.1.637.61.1.3.24.0
1.3.6.1.4.1.637.61.1.3.25.0
1.3.6.1.4.1.637.61.1.23.1.7.0
1.3.6.1.4.1.637.61.1.9.25.1.0
1.3.6.1.4.1.637.61.1.23.1.8.0
1.3.6.1.4.1.637.61.1.9.12.22.0
1.3.6.1.4.1.637.61.1.23.14.0

asam(1) nokia                OBJECT IDENTIFIER ::= { enterprises 637 }
   fn                   OBJECT IDENTIFIER ::= { nokia 61 }
   asam                 OBJECT IDENTIFIER ::= { fn 1 }
   asamAlarmMIB         OBJECT IDENTIFIER ::= { asam 3 }
   asamItfMIB           OBJECT IDENTIFIER ::= { asam 6 }
   asamSystemMIB        OBJECT IDENTIFIER ::= { asam 9 }
   asamTransactionMIB   OBJECT IDENTIFIER ::= { asam 11 }
   asamEquipmentMIB     OBJECT IDENTIFIER ::= { asam 23 }
   apon                 OBJECT IDENTIFIER ::= { asam 35 }

  asamAlarmMIB(3) 
    1.3.6.1.4.1.637.61.1.3.X
    asamNumberOfTotalChanges 23
    asamNumberOfIndeterminateChanges 24
    asamNumberOfWarningChanges 25
    asamNumberOfMinorChanges 26
    asamNumberOfMajorChanges 27
    asamNumberOfCriticalChanges 28
    