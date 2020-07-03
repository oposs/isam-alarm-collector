package IsamAlarmCollector;
use Mojo::Base 'Mojolicious', -signatures;

# This method will run once at server start
sub startup ($self) {
  $self->commands->namespaces([__PACKAGE__.'::Command']);


  # Load configuration from hash returned by config file
  my $config = $self->plugin('Config', 
    file => $self->home->rel_file('etc/isam-alarm-collector.cfg')
  );

  # Configure the application
  $self->secrets($config->{secrets});

  # Router
  my $r = $self->routes;

  # Normal route to controller
  $r->get('/')->to('example#welcome');
}

1;
