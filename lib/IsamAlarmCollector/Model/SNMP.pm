package IsamAlarmCollector::Model::SNMP;
use Mojo::Base -base, -signatures, -async_await;
use Mojo::SNMP;
use Time::Piece;
use Text::ASCIITable;
use Mojo::Util qw(dumper);
use IsamAlarmCollector::Model::AlarmInfo;

has 'host';
has 'community';
has 'app';
has 'log' => sub ($self) {
    $self->app->log;
};

async sub snmp_bulk_walk_p ($self,$oid) {
    my $snmp = Mojo::SNMP->new;
    my $p = Mojo::Promise->new;
    $snmp->bulk_walk($self->host => {
         version=>'v2c',
         community => $self->community,
    }, [ $oid ], sub ($snmp, $err, $session) {
        return $p->reject($err) if $err;
        $p->resolve($session->var_bind_list);
    });
    return $p;
}

async sub get_current_alarm_table_p ($self) {
    state $timeOffset;
    my $now = time;
    my $data = await $self->snmp_bulk_walk_p("1.3.6.1.4.1.637.61.1.3.7.1");
    # $self->log->debug(dumper $data);
    my $proc = {
        3 => sub ($in) {
            for my $pow (1..16){
                my $filter = 2**$pow;

            }
            return [ map { ( $in & 2**($_) ) ? $_ : () } 0..31 ];
        },
        4 => sub ($in) {
           $in < 0 ? $in+(2**32-1) : $in; 
        },
        5 => sub ($in) {
           $in < 0 ? $in+(2**32-1) : $in; 
        },
        7 => sub ($in) {
           $in < 0 ? $in+(2**32-1) : $in; 
        },
        8 => sub ($in) {
            if ($in){
                $in =~ s/\s([:,])/$1/g;
            }
            return $in;
        }
    };
    my %grid;
    my $maxSysTime = 0;
    for my $key (keys %$data) {
        if ($key =~ /(\d+)\.(\d+)$/){
            my ($c,$r) = ($1,$2);
            my $in = $data->{$key};
            $in =~ s/\x00+$//;
            if (my $cf = $proc->{$c}){
                $in = $cf->($in);
            }
            if ($c == 7) {
                if ($in > $maxSysTime){
                    $maxSysTime = $in;
                }
            }
            $grid{$r}[$c-1] = $in;
        }
    }
    # time fixup
    $timeOffset //= $now - $maxSysTime;
    for my $key (keys %grid){
        $grid{$key}[6]=gmtime($grid{$key}[6] + $timeOffset);
    }
    my $ret = [
        map { $grid{$_} } keys %grid 
    ];
    return [ sort { $a->[6]->epoch <=> $b->[6]->epoch } @$ret ];
}

async sub get_alarm_changes_p ($self) {
    state %alarmStatus;
    state %alarmsTable;
    my $timeStamp = gmtime->datetime;
    my $currentAlarms = await $self->get_current_alarm_table_p;
    if (not keys %alarmsTable){
        $self->log->debug("loading alarms table started");
        for my $alarm (@{await $self->get_alarm_table_p}){
            $alarmsTable{$alarm->[0]}{$alarm->[1]} = {
                Category => $alarm->[2],
                Severity => $alarm->[3],
                SrvAff => $alarm->[4],
            };
        }
        $self->log->debug("loading alarms table done");
    }
    my %alarmActive;
    my %alarmNew;
    my %alarmResolved;
    for my $alarm (@$currentAlarms) {
        my $epoch = $alarm->[6]->epoch;
        # $self->log->debug("time epo:".$epoch." now:".time);
        next if time - $epoch > 10 * 60; #ignore all old alarms
        for my $number (@{$alarm->[2]}) {
            my $key = $alarm->[1] # alarm type
                .':'.$number # alarm numbers
                .":".$alarm->[3] # idx1
                .":".$alarm->[4] # idx2
                .":".$epoch;
            $alarmActive{$key} = 1;
            if (exists $alarmStatus{$key}){
                next;
            }
            my $alarmInfo = IsamAlarmCollector::Model::AlarmInfo::lookup($alarm->[1],$number);
            $alarmNew{$key} = $alarmStatus{$key} = {
                %{$alarmInfo},
                %{$alarmsTable{$alarm->[1]}{$number}},
                Time => $alarm->[6]->datetime,
                Type => $alarm->[1],
                Index1 => $alarm->[3],
                Index2 => $alarm->[4],
                Note => $alarm->[7],
                Number => $number,
            };
        }
    }

    for my $key (keys %alarmStatus) {
        next if $alarmActive{$key};
        $alarmResolved{$key} = delete $alarmStatus{$key};
    }

    #$self->log->debug("alarmStatus: ".dumper \%alarmStatus);
    #$self->log->debug("alarmNew: ".dumper \%alarmNew);
    #$self->log->debug("alarmActive: ".dumper \%alarmActive);
    #$self->log->debug("alarmResolved: ".dumper \%alarmResolved);

    return [
        map {{ 
                %{$alarmStatus{$_}}, 
                State => 'NEW',
            }} keys %alarmNew,
        map {{ 
                %{$alarmResolved{$_}}, 
                Time => $timeStamp, 
                State => 'RESOLVED',
            }} keys %alarmResolved,
    ];
}

sub format_current_alarm_table ($self,$table) {
    return $self->tabulator({
        1 => {
            name => 'AType',
            col => 1,
        },
        2 => {
            name => 'ANumb',
            col => 2,
            convert => sub ($in) {
                join (", ",@$in)
            }
        },
        3 => {
            name => 'Index1',
            col => 3,
        },
        4 => {
            name => 'Index2',
            col => 4,
        },
        # 5 - not in use
        6 => {
            name => 'Time',
            col => 0,
            convert => sub ($in) {
                $in->datetime;
            }
        },
        7 => {
            name => 'Info',
            col => 5,
            width => 30,
        }
    },$table);
}

async sub get_alarm_table_p ($self) {
    my $data = await $self->snmp_bulk_walk_p("1.3.6.1.4.1.637.61.1.3.1.1");
    my %grid;
    my $proc = {
        1 => sub ($in) {
           $in = $in < 0 ? $in+(2**32-1) : $in; 
           return {
               AType => int($in / 2**16),
               ANumber => $in & 2**16-1
           }
        },
        2 => sub ($in) { # asamAlarmCategory
            {
                1 => 'communications',
                2 => 'qualityofService',
                3 => 'processingError',
                4 => 'equipment',
                5 => 'environmental'
            }->{$in}
        },
        3 => sub ($in) { # AsamAlarmSeverityType
            {
                0 => 'alllevel',
                1 => 'indeterminate',
                2 => 'warning',
                3 => 'minor',
                4 => 'major',
                5 => 'critical',
                6 => 'ignore',
            }->{$in}
        },
        4 => sub ($in) {  # AsamAlarmServAffType
            {
               0 => 'allAffecting',
               1 => 'serviceAffecting',
               2 => 'notServiceAffecting',
            }->{$in}
        },
        9 => sub ($in) {  # asamAlarmRepMode
            {
               1 => 'enabled',
               2 => 'disabled',
            }->{$in}
        },
        10 => sub ($in) {  # asamAlarmLogMode
            {
               1 => 'enabled',
               2 => 'disabled',
            }->{$in}
        },
    };
    for my $key (keys %$data) {
        if ($key =~ /(\d+)\.(\d+)$/){
            my ($c,$r) = ($1,$2);
            my $in = $data->{$key};
            $in =~ s/\x00+$//;
            if (my $cf = $proc->{$c}){
                $in = $cf->($in);
            }
            if ($c == 1) {
               $grid{$r}[0] = $in->{AType}; 
               $grid{$r}[1] = $in->{ANumber}; 
            }
            else {
                $grid{$r}[$c] = $in;
            }
        }
    }
    [
        map { $grid{$_} } sort { $a <=> $b } keys %grid 
    ];
}

sub format_alarm_table ($self,$table) {
    return $self->tabulator({
        0 => {
            name => 'AType',
            col => 0,
        },
        1 => {
            name => 'ANumb',
            col => 1,
        },
        2 => {
            name => 'Category',
            col => 2,
        },
        3 => {
            name => 'Severity',
            col => 3,
        },
        4 => {
            name => 'SrvAff',
            col => 4,
        },
        9 => {
            name => 'Report',
            col => 5,
        },
        10 => {
            name => 'Log',
            col => 6,
        },
    },$table);
}

sub tabulator ($self,$cfg,$data) {
    my @grid;
    for my $r (0..$#$data) {
        for my $c (0..$#{$data->[$r]}) {
            if (my $cf = $cfg->{$c}){
                my $in = $data->[$r][$c];
                if (my $conv = $cf->{convert}){
                    $in = $conv->($in);
                }
                $grid[$r][$cf->{col}] = $in;
            }
        }
    }
    my $t = Text::ASCIITable->new;
    $t->setCols(map { $cfg->{$_}{name} } 
        sort { $cfg->{$a}{col} <=> $cfg->{$b}{col} } keys %$cfg);
    $t->setColWidth($cfg->{$_}{name},$cfg->{$_}{width}) 
        for grep {$cfg->{$_}{width}} keys %$cfg;
    $t->addRow(\@grid);
    $t->setOptions(
        drawRowLine => 1
    );
    return $t;
}
1;