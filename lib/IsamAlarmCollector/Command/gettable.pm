package IsamAlarmCollector::Command::gettable;

use Mojo::Base 'Mojolicious::Command', -signatures, -async_await;
use Getopt::Long qw(GetOptionsFromArray :config no_auto_abbrev no_ignore_case);
use Pod::Usage;
use Mojo::Util qw(dumper);
use Mojo::JSON qw(encode_json);

use IsamAlarmCollector::Server::TrapListener;
use IsamAlarmCollector::Model::MIB;
use IsamAlarmCollector::Model::SNMP;
has description => "Download ISAM Table\n";
has usage       => <<"EOF";
usage: $0 gettable --community=x <host> <table>

  Tables:
    asamCurrentAlarmTable

  --community=my_fancy_community

EOF

my %opt = (
    community => 'public'
);

has log => sub ($self) {
    return $self->app->log;
};

sub run ($self,@args) {
    GetOptionsFromArray \@args, \%opt,qw(community=s) or exit 1;
    my ($host,$table) = @args;
    for ($table) {
        /^alarmChanges$/ && do {
            my $snmp = IsamAlarmCollector::Model::SNMP->new(
                app => $self->app,
                host => $host,
                community => $opt{community}
            );
            $snmp->get_alarm_changes_p()->then(sub ($alarms) {
                print dumper $alarms;
            })->catch(sub ($err) {
                $self->log->error($err);
            })->wait;
            next;
        };
        /^asamCurrentAlarmTable$/ && do {
            my $snmp = IsamAlarmCollector::Model::SNMP->new(
                app => $self->app,
                host => $host,
                community => $opt{community}
            );
            $snmp->get_current_alarm_table_p()->then(sub ($data) {
                print $snmp->format_current_alarm_table($data);
            })->catch(sub ($err) {
                print "ERROR: $err";
            })->wait;
            last;
        };
        /^asamAlarmTable$/ && do {
            my $snmp = IsamAlarmCollector::Model::SNMP->new(
                app => $self->app,
                host => $host,
                community => $opt{community}
            );
            $snmp->get_alarm_table_p()->then(sub ($data) {
                print $snmp->format_alarm_table($data);
            })->catch(sub ($err) {
                print "ERROR: $err";
            })->wait;
            last;
        };
        print "ERROR: unknown table $table\n";
    }
}

1;
__END__
