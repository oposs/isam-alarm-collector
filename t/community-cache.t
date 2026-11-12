use FindBin;
use lib $FindBin::Bin.'/../thirdparty/lib/perl5';
use lib $FindBin::Bin.'/../lib';

use Mojo::Base -strict;

use Test::More;
use Mojo::Base;
use Mojo::File qw(tempdir);
use Mojo::JSON qw(decode_json);
use Mojo::Server::Daemon;
use Mojolicious;
use IsamAlarmCollector::Server::CheckMk;

# The collector remembers the community each device used in its last trap,
# so a Checkmk query after a restart can read the device before the next
# trap arrives. The cache file goes to a temporary directory here.
my $dir = tempdir;
my $file = $dir->child('isam-contacts.json');
my $app = Mojolicious->new;
$app->log->level('fatal');
$app->config(community => 'public');

# Build the objects without their constructor, which would open a
# listening socket. DESTROY stops the daemon, so each gets one that never
# started.
sub server {
    return Mojo::Base::new('IsamAlarmCollector::Server::CheckMk',
        daemon => Mojo::Server::Daemon->new,
        app => $app,
        communityCacheFile => $file,
    );
}

my $srv = server();
is $srv->communityCache('192.0.2.10'), 'public',
    'unknown device falls back to the configured community';
is $srv->communityCache('192.0.2.10', 's3cret'), 's3cret',
    'a trap community is stored';
is $srv->communityCache('192.0.2.10'), 's3cret',
    'the stored community is returned';
is_deeply decode_json($file->slurp),
    { community => { '192.0.2.10' => 's3cret' } },
    'the cache file holds the community';

my $restarted = server();
is $restarted->communityCache('192.0.2.10'), 's3cret',
    'after a restart the community comes from the cache file';
is $restarted->communityCache('192.0.2.11'), 'public',
    'other devices still fall back to the configured community';

done_testing();
