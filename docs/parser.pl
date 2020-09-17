#!/bin/perl
use strict;
my %data;
open my $csv, '<', 'ISAMAlarms.csv' or die $!;
my @headers = map { s/\n//; s/"(.+)"/$1/; $_ } split /\t/, <$csv>;
while (<$csv>){
    chomp;
    my %row;
    @row{@headers} = map { s/"(.+)"/$1/; $_ } split /\t/;
    $row{"Alarm type"} =~ s/\s*\(\d+\)\s*$//;
        
    $data{$row{Type}}{$row{Id}} = {
        CliName => $row{"CLI name"},
        Class => $row{"Class"},
        Severity => $row{"Severity"},
        ServiceAffecting => $row{"Service affecting"},
        Type => $row{"Alarm type"},
        Number => $row{'CLI name'},
        Description => $row{Description},
        Repair => $row{Repair}
    }
}


use Data::Dumper;
print Dumper \%data;
