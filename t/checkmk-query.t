use FindBin;
use lib $FindBin::Bin.'/../thirdparty/lib/perl5';
use lib $FindBin::Bin.'/../lib';

use Mojo::Base -strict, -signatures;

use Test::More;
use Mojo::EventEmitter;
use Mojo::File qw(tempdir);
use Mojo::IOLoop::Server;
use Mojo::Promise;
use Mojo::Transaction::HTTP;
use Mojo::UserAgent;
use Mojolicious;

# Stand-in for the SNMP model, so no device is needed. It records the
# community each read used and fails the read when told to.
my @communities;
my $snmpError;
{
    package IsamAlarmCollector::Model::SNMP;
    use Mojo::Base -base, -signatures;
    has [qw(app host community)];
    sub new ($class, @args) {
        my $self = $class->SUPER::new(@args);
        push @communities, $self->community;
        return $self;
    }
    sub get_alarm_map_p ($self) {
        return $snmpError ? Mojo::Promise->reject($snmpError)
            : Mojo::Promise->resolve({ 1 => { 1 => {
                Category => 'equipment', Severity => 'critical',
                SrvAff => 'yes' }}});
    }
    sub get_active_alarm_map_p ($self) {
        return $snmpError ? Mojo::Promise->reject($snmpError)
            : Mojo::Promise->resolve({});
    }
    $INC{'IsamAlarmCollector/Model/SNMP.pm'} = __FILE__;
}
use IsamAlarmCollector::Server::CheckMk;

my $app = Mojolicious->new;
$app->log->level('fatal');
$app->config(community => 'public', alarmFilter => { 1 => [1] });

my $dir = tempdir;
my $port = Mojo::IOLoop::Server->generate_port;
my $tl = Mojo::EventEmitter->new;
my $srv = IsamAlarmCollector::Server::CheckMk->new(
    listen => "http://127.0.0.1:$port",
    app => $app,
    tl => $tl,
    communityCacheFile => $dir->child('isam-contacts.json'),
);
$srv->start;

# The daemon runs on the shared event loop, so the requests must run there
# too: a blocking request would wait on a loop of its own.
my $ua = Mojo::UserAgent->new(inactivity_timeout => 5);
sub get ($url) {
    my $tx;
    $ua->get_p($url)->then(sub ($t) { $tx = $t },
        sub ($err) { fail "$url answers: $err" })->wait;
    return $tx // Mojo::Transaction::HTTP->new;
}
my $base = "http://127.0.0.1:$port/isam";

# A device that answers: the query returns the section.
my $tx = get("$base/192.0.2.20");
is $tx->res->code, 200, 'query for a readable device answers 200';
like $tx->res->body, qr/^<<<isam_alarm_status:sep\(0\)>>>\n/,
    'the answer is the section';

# A device whose SNMP read fails: the query must answer with an error the
# special agent reports, not with services that claim there is no alarm.
$snmpError = "No response from remote host '192.0.2.21'";
$tx = get("$base/192.0.2.21");
is $tx->res->code, 500, 'failed SNMP read answers 500';
like $tx->res->message, qr/No response from remote host '192\.0\.2\.21'/,
    'the status line names the SNMP error';
unlike $tx->res->body, qr/No active alarms/,
    'no service claims there is no alarm';
$snmpError = undef;

# Any other failure while building the answer must close the request too.
my $cacheFile = $srv->communityCacheFile;
$srv->communityCacheFile($dir->child('missing', 'isam-contacts.json'));
$tx = get("$base/192.0.2.22");
is $tx->res->code, 500, 'an unwritable community cache answers 500';
like $tx->res->message, qr/^Reading alarms from 192\.0\.2\.22 failed: Can't open file/,
    'the status line names the failure';
$srv->communityCacheFile($cacheFile);

# The trap listener and the query handler share one server object: the
# community a trap brings is the one the next query uses.
@communities = ();
$tl->emit(trap => {
    srcAddress => '192.0.2.30',
    payload => { community => 's3cret', pdu_type => { snmpv2_trap => {
        varbindlist => [ {}, { value => { oid => '1.3.6.1.4.1.637' } } ],
    }}},
});
# let the trap handler finish before the cached alarms get dropped
Mojo::Promise->timer(0.2)->wait;
is_deeply \@communities, ['s3cret'], 'the trap read uses its community';
$srv->activeAlarmMap->{'192.0.2.30'} = undef;
$tx = get("$base/192.0.2.30");
is $tx->res->code, 200, 'query after the trap answers 200';
is_deeply \@communities, ['s3cret', 's3cret'],
    'the query reads the device with the community from the trap';

undef $srv;
done_testing();
