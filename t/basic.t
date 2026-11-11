use FindBin;
use lib $FindBin::Bin.'/../thirdparty/lib/perl5';
use lib $FindBin::Bin.'/../lib';

use Mojo::Base -strict;

use Test::More;
use Test::Mojo;

# The app reads etc/isam-alarm-collector.cfg at startup; CI copies the
# shipped .cfg.dist there.
my $t = Test::Mojo->new('IsamAlarmCollector');
my $config = $t->app->config;
is_deeply $config->{secrets}, ['change-me'], 'secrets from the config file';
is $config->{community}, 'public', 'default community from the config file';
is ref $config->{alarmFilter}, 'HASH', 'alarmFilter is a hash';

done_testing();
