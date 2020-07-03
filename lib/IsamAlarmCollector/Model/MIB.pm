package IsamAlarmCollector::Model::MIB;
use Mojo::Base -base,-signatures;
use SNMP::MIB::Compiler;

has 'app';
has 'log' => sub ($self) {
    $self->app->log;
};
has mib => sub ($self) {
    # http://www.circitor.fr/Mibs/
    my $mib = new SNMP::MIB::Compiler;
    $mib->add_path($self->app->home->child('share','mib'));
    $mib->add_extension('');
    $mib->repository($self->app->home->child('share','mib'));
    $mib->{'make_dump'} = 1;
    $mib->{'use_dump'} = 1;
    $mib->{'do_imports'} = 1;
    $mib->{'accept_smiv1'} = 1;
    $mib->{'accept_smiv2'} = 1;
    $mib->{'allow_underscore'} = 1;
    $mib->compile('ASAM-EQUIP-MIB');
    #say $mib->tree('iso');
    #exit 1;
    #$mib->{'debug_lexer'}     = 1;
    #$mib->{'debug_recursive'} = 1;
    for my $file (glob $self->app->home->child('share','mib','*')){
        next if $file =~ /dump$/;
        $file =~ s/.+\///;
        #say $file;
       # $mib->load($file) || $mib->compile($file);
    }

    return $mib;
};

=head2 oid_convert($map)

Walk the map and convert all oid key values into human readable

=cut

sub oid_convert ($self,$map) {
    for (ref $map){
        /HASH/ && do {
            for my $key (keys %$map) {
                if (ref $map->{$key}){
                    $self->oid_convert($map->{$key});
                }
                elsif ($key eq 'oid') {
                    $map->{$key} = $self->mib->convert_oid($map->{$key})
                    ." ($map->{$key})";
                }
            }
        };
        /ARRAY/ && do {
            $self->oid_convert($_) for @$map;
        };
    }
    return $map;
}

1;