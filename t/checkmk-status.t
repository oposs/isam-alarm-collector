use FindBin;
use lib $FindBin::Bin.'/../thirdparty/lib/perl5';
use lib $FindBin::Bin.'/../lib';

use Mojo::Base -strict;

use Test::More;
use Mojo::Base;
use Mojo::JSON qw(decode_json);
use Mojo::Server::Daemon;
use IsamAlarmCollector::Server::CheckMk;

# Build the object without its constructor, which would open a listening
# socket, and fill the maps the way the SNMP model does after a trap.
# DESTROY stops the daemon, so it gets one that never started.
my $ip = '192.0.2.10';
my $srv = Mojo::Base::new('IsamAlarmCollector::Server::CheckMk',
    daemon => Mojo::Server::Daemon->new,
    alarmFilter => { 1 => [1] },
    alarmMap => { $ip => { 1 => { 1 => {
        Category => 'equipment', Severity => 'critical', SrvAff => 'yes',
    }}}},
    # The device does not list the occurrences in time order: the newest
    # one sits in the middle and the oldest one comes last.
    activeAlarmMap => { $ip => { 1 => { 1 => [
        { Time => '2026-11-03T08:15:00', Index1 => 1, Index2 => '-' },
        { Time => '2026-11-10T22:40:12', Index1 => 2, Index2 => '-' },
        { Time => '2026-10-28T13:05:44', Index1 => 3, Index2 => '-' },
    ]}}},
);

my $out;
$srv->checkMkStatus($ip)->then(sub { $out = shift })->wait;
my ($header, @lines) = split /\n/, $out;
is $header, '<<<isam_alarm_status:sep(0)>>>', 'section header';
is scalar @lines, 1, 'one service line';

my $row = decode_json($lines[0]);
is $row->{service}, 'Equip[1]/persist-data-loss[1]', 'service name';
is $row->{status}, 2, 'active alarm is critical';

my ($first) = split /\n/, $row->{info};
like $first, qr/\[2026-11-10T22:40:12\]$/,
    'first line shows the newest occurrence';

my @times = $row->{info} =~ /^(\d{4}-\d\d-\d\dT[\d:]+) - /mg;
is_deeply \@times,
    ['2026-11-10T22:40:12', '2026-11-03T08:15:00', '2026-10-28T13:05:44'],
    'occurrences are listed newest first';

done_testing();
