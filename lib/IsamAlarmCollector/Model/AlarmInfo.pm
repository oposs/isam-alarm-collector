package IsamAlarmCollector::Model::AlarmInfo;
use Mojo::Base -base, -signatures;

my $INFO;
sub lookup ($self,$type,$number) {
    $INFO->{$type}{$number};
}

sub alertList ($self) {
    my %alertInfo;
    for my $type (sort keys %$INFO) {
        for my $number (sort keys %{$INFO->{$type}}){
            my $d = $INFO->{$type}{$number};
            $alertInfo{
                $type.".".$number
            } = "$d->{Type} / $d->{Number}";
        }
    }
    return \%alertInfo;
}

=pod

The Alarm Info has been extracted from the csv dump of the excel file by this script:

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
        Number => $row{'Id'},
        Description => $row{Description},
        Repair => $row{Repair}
    }
    }


    use Data::Dumper;
    print Dumper \%data;
=cut

$INFO = {
          '230' => {
                     '9' => {
                              'Description' => 'Temperature is higher than warn threshold.',
                              'Number' => 'ont-gen-temp-hwarn',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ont-gen-temp-hwarn',
                              'Class' => 'Equ',
                              'Severity' => 'Warn',
                              'Repair' => 'Check and decrease ONT SFP temperature.',
                              'Type' => 'ONT General Supplemental 2'
                            },
                     '3' => {
                              'Severity' => 'Min',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Type' => 'ONT General Supplemental 2',
                              'CliName' => 'ont-gen-tx-pwr-high',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Tx power is higher than high threshold.',
                              'Number' => 'ont-gen-tx-pwr-high'
                            },
                     '11' => {
                               'Severity' => 'Warn',
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Type' => 'ONT General Supplemental 2',
                               'CliName' => 'ont-gen-volt-hwarn',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Voltage is higher than warn threshold.',
                               'Number' => 'ont-gen-volt-hwarn'
                             },
                     '5' => {
                              'Severity' => 'Warn',
                              'Repair' => 'Check and decrease ONT SFP Rx power.',
                              'Type' => 'ONT General Supplemental 2',
                              'CliName' => 'ont-gen-rx-hwarn',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Rx power is higher than warn threshold.',
                              'Number' => 'ont-gen-rx-hwarn'
                            },
                     '14' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Bias is lower than warn threshold.',
                               'Number' => 'ont-gen-bias-lwarn',
                               'Type' => 'ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP bias.',
                               'Severity' => 'Warn',
                               'Class' => 'Equ',
                               'CliName' => 'ont-gen-bias-lwarn'
                             },
                     '8' => {
                              'CliName' => 'ont-gen-tx-lwarn',
                              'Class' => 'Equ',
                              'Severity' => 'Warn',
                              'Type' => 'ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'Description' => 'Tx power is lower than warn threshold.',
                              'Number' => 'ont-gen-tx-lwarn',
                              'ServiceAffecting' => 'N'
                            },
                     '6' => {
                              'Number' => 'ont-gen-rx-lwarn',
                              'Description' => 'Rx power is lower than warn threshold.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-rx-lwarn',
                              'Type' => 'ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Rx power.',
                              'Severity' => 'Warn'
                            },
                     '13' => {
                               'Type' => 'ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP bias.',
                               'Severity' => 'Warn',
                               'Class' => 'Equ',
                               'CliName' => 'ont-gen-bias-hwarn',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Bias is higher than warn threshold.',
                               'Number' => 'ont-gen-bias-hwarn'
                             },
                     '7' => {
                              'Type' => 'ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Severity' => 'Warn',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-tx-hwarn',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Tx power is higher than warn threshold.',
                              'Number' => 'ont-gen-tx-hwarn'
                            },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'ont-gen-bias-low',
                              'Description' => 'Bias is lower than lower threshold.',
                              'Severity' => 'Min',
                              'Repair' => 'Check and increase ONT SFP bias.',
                              'Type' => 'ONT General Supplemental 2',
                              'CliName' => 'ont-gen-bias-low',
                              'Class' => 'Equ'
                            },
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Temperature is lower than low threshold.',
                              'Number' => 'ont-gen-temp-low',
                              'Repair' => 'Check and increase ONT SFP temperature.',
                              'Type' => 'ONT General Supplemental 2',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-temp-low'
                            },
                     '2' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Voltage is lower than low threshold.',
                              'Number' => 'ont-gen-volt-low',
                              'Severity' => 'Min',
                              'Repair' => 'Check and increase ONT SFP voltage.',
                              'Type' => 'ONT General Supplemental 2',
                              'CliName' => 'ont-gen-volt-low',
                              'Class' => 'Equ'
                            },
                     '12' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Voltage is lower than warn threshold.',
                               'Number' => 'ont-gen-volt-lwarn',
                               'Repair' => 'Check and increase ONT SFP voltage.',
                               'Type' => 'ONT General Supplemental 2',
                               'Severity' => 'Warn',
                               'Class' => 'Equ',
                               'CliName' => 'ont-gen-volt-lwarn'
                             },
                     '10' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'ont-gen-temp-lwarn',
                               'Description' => 'Temperature is lower than warn threshold.',
                               'Severity' => 'Warn',
                               'Repair' => 'Check and increase ONT SFP temperature.',
                               'Type' => 'ONT General Supplemental 2',
                               'CliName' => 'ont-gen-temp-lwarn',
                               'Class' => 'Equ'
                             }
                   },
          '220' => {
                     '3' => {
                              'Severity' => 'Maj',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Type' => 'SOHO ONT General Supplemental',
                              'CliName' => 'soho-sup-temp-high-warn',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'soho-sup-temp-high-warn',
                              'Description' => 'Abnormally high temperature at the ONT/ONU'
                            },
                     '21' => {
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT.  Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair  AND  Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2 . NOTE:  This alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1)',
                               'Number' => 'soho-sup-ont-tune-fail',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Comm',
                               'CliName' => 'soho-sup-ont-tune-fail',
                               'Repair' => '1. Check OLT and/or ONT to see why failed to tune.',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Severity' => 'Maj'
                             },
                     '5' => {
                              'Description' => 'Emergency Call active on ONT.',
                              'Number' => 'soho-sup-emergency-call',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'soho-sup-emergency-call',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'Indication that an emergency phone call is active.  Wait for the call to terminate. Note: During an emergency call, no upgrade or modification to the system should be performed which could cause call termination.',
                              'Type' => 'SOHO ONT General Supplemental'
                            },
                     '14' => {
                               'CliName' => 'soho-sup-sfp-bias-high',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => 'Check and decrease ONT SFP bias current',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold',
                               'Number' => 'soho-sup-sfp-bias-high',
                               'ServiceAffecting' => 'N'
                             },
                     '17' => {
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'soho-sup-olt-rx-high',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit.',
                               'Number' => 'soho-sup-olt-rx-high'
                             },
                     '8' => {
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output',
                              'Type' => 'SOHO ONT General Supplemental',
                              'Severity' => 'Crit',
                              'Class' => 'Equ',
                              'CliName' => 'soho-sup-poe-exceed-max',
                              'ServiceAffecting' => 'N',
                              'Number' => 'soho-sup-poe-exceed-max',
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU'
                            },
                     '4' => {
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.',
                              'Number' => 'soho-sup-temp-shutoff',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'soho-sup-temp-shutoff',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature'
                            },
                     '7' => {
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO ,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Type' => 'SOHO ONT General Supplemental',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'soho-sup-swverctrl-err',
                              'ServiceAffecting' => 'N',
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'Number' => 'soho-sup-swverctrl-err'
                            },
                     '20' => {
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => '-',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'soho-sup-tod-out-sync',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'soho-sup-tod-out-sync',
                               'Description' => 'ONU lost the TOD sync from OLT'
                             },
                     '10' => {
                               'Number' => 'soho-sup-rssi-cfg-mism',
                               'Description' => 'ONT RSSI configuration mismatch',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'soho-sup-rssi-cfg-mism',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => 'Check ONT capability and whether support this function or parameter',
                               'Type' => 'SOHO ONT General Supplemental'
                             },
                     '9' => {
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok 3. Retry the download again.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'soho-sup-cfg-dnld-fail',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'soho-sup-cfg-dnld-fail',
                              'Description' => 'Download of voice xml file to ONT failed (For OMCI download method)'
                            },
                     '18' => {
                               'Class' => 'Comm',
                               'CliName' => 'soho-sup-olt-rx-lo-warn',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Severity' => 'Warn',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'Number' => 'soho-sup-olt-rx-lo-warn',
                               'ServiceAffecting' => 'N'
                             },
                     '16' => {
                               'CliName' => 'soho-sup-olt-rx-low',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (Decrease the number of ONT or remove optical attenuator)',
                               'Number' => 'soho-sup-olt-rx-low',
                               'ServiceAffecting' => 'Y'
                             },
                     '11' => {
                               'Class' => 'Equ',
                               'CliName' => 'soho-sup-sfp-tx-low',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check and increase ONT Tx power',
                               'Severity' => 'Min',
                               'Number' => 'soho-sup-sfp-tx-low',
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold',
                               'ServiceAffecting' => 'N'
                             },
                     '24' => {
                               'Severity' => 'Min',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check the Power of PDs under the ONT.',
                               'CliName' => 'soho-sup-poe-overload-yell',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'soho-sup-poe-overload-yell',
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.'
                             },
                     '22' => {
                               'Severity' => 'Min',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check HGU TR069 parameters to see why failed to be provisioned.',
                               'CliName' => 'soho-tr069-parm-fail',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.',
                               'Number' => 'soho-tr069-parm-fail'
                             },
                     '13' => {
                               'Number' => 'soho-sup-sfp-volt-high',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'soho-sup-sfp-volt-high',
                               'Repair' => 'Check and decrease ONT SFP voltage',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Severity' => 'Min'
                             },
                     '25' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'soho-opti-malfunc',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.',
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'soho-opti-malfunc'
                             },
                     '15' => {
                               'Description' => 'ONT loop detection configuration mismatch',
                               'Number' => 'soho-sup-ld-cfg-mism',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'soho-sup-ld-cfg-mism',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support loop detection'
                             },
                     '1' => {
                              'CliName' => 'soho-sup-sw-file-error',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT.  2. Retry the download again.  3. Reload the ONT image on the OLT.  Call Nokia customer service.',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.',
                              'Number' => 'soho-sup-sw-file-error',
                              'ServiceAffecting' => 'N'
                            },
                     '2' => {
                              'Description' => 'Fan Failure at the ONT/ONU',
                              'Number' => 'soho-sup-fan-failure',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'soho-sup-fan-failure',
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Severity' => 'Maj'
                            },
                     '23' => {
                               'Class' => 'Equ',
                               'CliName' => 'soho-sup-tod-mismatch',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check whether multiple PTP Port Profiles are supported by ONT.',
                               'Severity' => 'Min',
                               'Number' => 'soho-sup-tod-mismatch',
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.',
                               'ServiceAffecting' => 'N'
                             },
                     '12' => {
                               'Severity' => 'Min',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP temperrature',
                               'CliName' => 'soho-sup-sfp-temp-high',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'soho-sup-sfp-temp-high',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold'
                             },
                     '19' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'soho-sup-olt-rx-hi-warn',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.',
                               'Severity' => 'Warn',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SOHO ONT General Supplemental',
                               'CliName' => 'soho-sup-olt-rx-hi-warn',
                               'Class' => 'Comm'
                             }
                   },
          '240' => {
                     '3' => {
                              'Severity' => 'Min',
                              'Type' => 'Ethernet Ring',
                              'Repair' => 'Check configurations, two or more nodes are configured as an RPL owner in a ring, make the owner unique in an ERPS Ring Instance.',
                              'CliName' => 'ethernet-ring-fop-pm',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Raised when a node configured as an RPL owner in an ERPS Ring receives an NR-RB with a node ID different from its own node ID and cleared when the node is not receiving any NR-RB packets for a period of (k * RAPS Frame Interval) sec, where 3.25 is smaller or equal then k and k is smaller or equal then 3.5.',
                              'Number' => 'ethernet-ring-fop-pm'
                            },
                     '1' => {
                              'Class' => 'Comm',
                              'CliName' => 'ethernet-ring-pthfwst',
                              'Repair' => 'Check for the connectivity break down of the reported path on the Eth-Ring.',
                              'Type' => 'Ethernet Ring',
                              'Severity' => 'Min',
                              'Description' => 'Raised when the Ring Path state is blocked and Cleared when the ring path state is forward or shutdown of Ring instance or path.',
                              'Number' => 'ethernet-ring-pthfwst',
                              'ServiceAffecting' => 'N'
                            },
                     '2' => {
                              'Description' => 'Raised when an eth-ring node does not receive any R-APS messages for 3.5 times the interval.',
                              'Number' => 'ethernet-ring-fop-to',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Comm',
                              'CliName' => 'ethernet-ring-fop-to',
                              'Type' => 'Ethernet Ring',
                              'Repair' => 'Check for the connectivity break down of the reported path on the Eth-Ring.',
                              'Severity' => 'Min'
                            }
                   },
          '204' => {
                     '1' => {
                              'Repair' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned TR069 management server. Possible reasons are:         1. It is not supported by the ONT.         2. Some parameters are not proper Possible solutions are to restart ONT, restart LT, or to deprovision the TR069 management server since not supported.',
                              'Type' => 'ONT TR069SERV',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-tr069-serv-mis',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-tr069-serv-mis',
                              'Description' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned TR069 management server'
                            }
                   },
          '213' => {
                     '1' => {
                              'Number' => 'ont-loopdetect',
                              'Description' => 'Port loop happened at ONT side  index2=logical number of ONT LAN port',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-loopdetect',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'ONT Diagnostics',
                              'Repair' => 'Chenk ONT LAN link and figure out which ports are looped'
                            }
                   },
          '112' => {
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'queue-load',
                              'Description' => 'NoDescription',
                              'Severity' => 'Min',
                              'Type' => 'QueueCounter',
                              'Repair' => 'NoRepairAction',
                              'CliName' => 'queue-load',
                              'Class' => 'QOS'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'NoDescription',
                              'Number' => 'queue-drop',
                              'Severity' => 'Min',
                              'Type' => 'QueueCounter',
                              'Repair' => 'NoRepairAction',
                              'CliName' => 'queue-drop',
                              'Class' => 'QOS'
                            },
                     '3' => {
                              'CliName' => 'queue-peak-usage',
                              'Class' => 'QOS',
                              'Severity' => 'Min',
                              'Repair' => 'NoRepairAction',
                              'Type' => 'QueueCounter',
                              'Description' => 'NoDescription',
                              'Number' => 'queue-peak-usage',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '105' => {
                     '1' => {
                              'Description' => 'The system is not able to connect to the file server for file transfer or the file transfer has failed. This alarm is raised when this event occurs. The alarm is cleared when a successful file transfer has been completed.',
                              'Number' => 'fileserv-unavail',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Comm',
                              'CliName' => 'fileserv-unavail',
                              'Repair' => 'Check whether the file transfer server has been correctly configured, check the network to file transfer server. Check if the file to be transferred exists.',
                              'Type' => 'FileTransfer',
                              'Severity' => 'Maj'
                            }
                   },
          '246' => {
                     '1' => {
                              'Class' => 'Equ',
                              'CliName' => 'lldpmed-portcfg-mis',
                              'Repair' => '.',
                              'Type' => 'LldpMed',
                              'Severity' => 'Min',
                              'Number' => 'lldpmed-portcfg-mis',
                              'Description' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned LLDPMed Port Configuration.',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'lldpmed-mediapl-mis',
                              'Description' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned LLDPMed Media Policy.',
                              'Repair' => '.',
                              'Type' => 'LldpMed',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'lldpmed-mediapl-mis'
                            }
                   },
          '187' => {
                     '2' => {
                              'Type' => 'ONT MGC',
                              'Repair' => 'A condition meaning that the association with the MGC timed out. Possible solutions are: Check the MGC configuration at both the MGC and ONT (i.e., IP address, message ID) Verify MGC server configuration. Check network alarms.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-mgc-timeout',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'MGC timeout - A condition meaning that the association with the MGC timed out.',
                              'Number' => 'ont-mgc-timeout'
                            },
                     '1' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-mgc-mis',
                              'Type' => 'ONT MGC',
                              'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned MGC (Media Gateway Controller).  Possible reasons are:         1.  The interface is not supported by the ONT.         2.  LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the MGC since not supported.',
                              'Severity' => 'Min',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned MGC (Media Gateway Controller).',
                              'Number' => 'ont-mgc-mis',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '153' => {
                     '4' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'dhcp-session-oor',
                              'Description' => 'The alarm is raised when the sum of all DHCPv4 and DHCPv6 L3 relay sessions ( for all VRFS) is above 95 % of the maximum. This maximum is currently set to 24K ( a SW limit ).   The alarm is cleared when the actual value goes below 90 % of the maximum.',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB General',
                              'Repair' => 'System is almost used above it\'s capacity, it cannot store that many DHCP sessions in the system. Consider reducing DHCP lease time or reducing the allowed DHCP sessions for that ISAM in DHCP server',
                              'CliName' => 'dhcp-session-oor',
                              'Class' => 'Comm'
                            },
                     '2' => {
                              'Class' => 'Comm',
                              'CliName' => 'gen-switch-out-of-res',
                              'Repair' => 'The alarm can be raised as result of a recent configuration change. If this is the case then check most recent new configuration for: i) IP Interface If no shutdown but operationally is Down check for underlying failure. If none, then Make I/F Down, clear alarm, then I/F back UP.  Check Alarm again. If alarm present, then   1. Make I/F Down and try back later,   2. Remove Static MAC addresses,   3. Reduce number of subnets,   4. Clear IPv6 Neighbor cache entries. ii) Static-MAC Remove Static-MAC. Manually Clear Alarm. Add Static-MAC back. Check for Alarm again. If present, then remove other Static MACs. iii) Static IP Multicast Group Remove Static-Group. Manually Clear Alarm. Add Static-Group back. Check for Alarm again.  If present then reduce size of various subnets. iiii) SAP  Remove SAP of VPLS. Manually Clear Alarm. Try using a SAP with different encapsulation value. If no recent configuration change was done, then check the current network topology.',
                              'Type' => 'IHUB General',
                              'Severity' => 'Maj',
                              'Number' => 'gen-switch-out-of-res',
                              'Description' => 'Switch-Out of Resources.  The alarm is raised from the moment the Hardware is out of resources, i.e. to accommodate the current configuration or the current network topology (e.g. the learned dynamic routes) or the learned multicast forwarding entries.  Other reasons for raising this alarm (non-exhaustive): - a DHCPv6 managed route could not be installed  - a v6 Neighbor Cache entry (host address)  could not be installed: either a managed Neighbor Cache entry snooped from Dhcpv6 or a dynamically learned Neighbor Cache entry - Self LinkLocal IPv6 address could not be installed  - a configured self Ipv6 address could not be installed. - Static MAC entries for a MEP/MIP created cannot be installed. The alarm can only be raised again when such condition occurs, after it has been cleared manually by the operator. Note: Requires MANUAL clearing.',
                              'ServiceAffecting' => 'N'
                            },
                     '6' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Internal MAC entries are used by L3 interfaces, interfaces in a true VPLS and CFM end points. Hence when the internal mac entries corss a limit this alarm will be raised .Hardware MAC table sizes are different for NANT-E and NANT-D.  NANT-E =  Raise = 23% and Clear = 18 % of the hardware MAC table size                NANT-D = Raise = 33 % and Clear = 28 %  of the hardware MAC table size. Higher the level of a MEP more is the number of internal MACs used Possible Reasons:  Too many CFM MEPs have been configured. Reduce the number of MEPs',
                              'Number' => 'ihub-mac-limit',
                              'Type' => 'IHUB General',
                              'Repair' => 'Condition occurs when number of of internal MAC entries used by IHUB has reached 20% of the hardware MAC table size.Internal MAC entries are used by L3 interfaces, interfaces in a true VPLS and CFM end points. Higher the level of a MEP more is the number of internal MACs used Possible Reasons:  Too many CFM MEPs have been configured. Reduce the number of MEPs',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ihub-mac-limit'
                            },
                     '1' => {
                              'Class' => 'Comm',
                              'CliName' => 'general-arp-limit',
                              'Type' => 'IHUB General',
                              'Repair' => 'Condition occurs when number of ARP entries in the system\'s ARP cache has exceeded its resource limits. Possible Reasons: Too many subscriber Host Devices are using L3 Services on the NT. Possible Solutions: 1. Check and reduce the number of directly attached hosts to local subnets in the instance, 2. Check Subscribers\' Residential Gateway to see if in Bridge mode when it should be in Router mode, 3. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port and enable anti-spoofing (if feature supported).',
                              'Severity' => 'Maj',
                              'Description' => 'The number of ARP entries has reached the maximum threshold.  This alarm clears, when number of ARP entries drops below the threshold.',
                              'Number' => 'general-arp-limit',
                              'ServiceAffecting' => 'N'
                            },
                     '5' => {
                              'Description' => 'The alarm is raised when the filling level of the iHUB Layer 2 FDB table for the node has reached an upper threshold (95%).  This alarm acts as a warning. Once the L2 FDB table is full the system will not be able to learn any new mac address on interfaces of the NT board.  The alarm is cleared when the filling level of the iHUB Layer 2 FDB table for the drops below the low watermark (90%).',
                              'Number' => 'ihub-fdb-limit',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ihub-fdb-limit',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'The alarm informs about the fact that the amount of MAC addresses being learned for all layer 2 services is nearing the node\'s limit. Possible Solutions:  1. Check Subscriber\'s Gateway to see if in Bridge mode when it should be in router mode, 2. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port (if feature supported), 3. Check Aggregation Network that connects multiple Access Nodes together is operating in split horizon L2 forwarding. If not, then the Access Node may also be learning subscriber MACs from another Access Node, 4. If subtending off of a Hub Access node, make sure the Hub node\'s port connected to the subtended Access Node is configured as Residential. If not, then the subtended Access Node may also be learning subscriber MACs from the Hub Access node.',
                              'Type' => 'IHUB General'
                            },
                     '3' => {
                              'Type' => 'IHUB General',
                              'Repair' => 'Condition occurs when number of NC entries (IPv6) in the system\'s Neighbor Cache is about to exceed its resource limits. Possible Reasons: Too many    1. Check and reduce the number of directly attached hosts to localPossible Solutions:subscriber Host Devices are using L3 Services on the NT. subnets in the instance, 2. Check Subscribers\' Residential Gateway to see if in Bridge mode when it should be in Router mode, 3. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port and enable anti-spoofing (if feature supported).',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ipv6-nc-limit',
                              'ServiceAffecting' => 'N',
                              'Number' => 'ipv6-nc-limit',
                              'Description' => 'The alarm is raised when the filling level of the Systems IPv6 Neighbor Cache entry reaches the high watermark (95%).  The alarm is cleared when the filling level of the Systems IPv6 Neighbor Cache drops below the low watermark (90%).'
                            }
                   },
          '45' => {
                    '10' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Indicates that a Rogue ONU detection test (part of PON diagnostics) is currently running on the PON. Index 2 not used.',
                              'Number' => 'olt-gen-pon-diagnostic',
                              'Type' => 'OLT General',
                              'Repair' => 'Wait for test to complete or abort/stop current test. Once test completes, look for any ONTs diagnosed as misbehaving (INACT alarm) and resolve.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'olt-gen-pon-diagnostic'
                            },
                    '20' => {
                              'Class' => 'Equ',
                              'CliName' => 'olt-gen-deact-hightca',
                              'Repair' => 'Check the reason that the ONUs under the PON are deactivated.',
                              'Type' => 'OLT General',
                              'Severity' => 'Crit',
                              'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the high threshold.  Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number,% is the percent).',
                              'Number' => 'olt-gen-deact-hightca',
                              'ServiceAffecting' => 'N'
                            },
                    '7' => {
                             'Type' => 'OLT General',
                             'Repair' => 'No repair necessary, indication to operator that further provisioning should commence newly installed ONT/MDU on PON.',
                             'Severity' => 'Min',
                             'Class' => 'Equ',
                             'CliName' => 'olt-gen-unprov-ont',
                             'ServiceAffecting' => 'N',
                             'Number' => 'olt-gen-unprov-ont',
                             'Description' => 'An unprovisioned ONT has been discovered on the PON. (Index 2 = 1 to 128).  This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number, SLID, LOID and UsRate of the discovered ONT. SNMP table also contains additional appended text. DISABLED meaning ONT has been told via a PLOAM message to turn off its laser. PWRERR meaning extraneous power bursts have been detected for this ONT. DIFREACH meaning ONT has been deactivated because its location on the PON has exceeded its differential reach capability. \'Null string\' (i.e. no text) meaning none of the above are true. Additional Info contains the values for Serial Number, SLID, LOID of the discovered ONT. E.G. SERNUM=ALCL00000001, SLID=SLIDabcd0001, LOID=admin1. In case of XGSPON the additional info also contains the Upstream Rate (USRATE). E.G. SERNUM=ALCL00000001, SLID=SLIDabcd0001, LOID=admin1, USRATE=10g.'
                           },
                    '8' => {
                             'Description' => 'PON failed to be provisioned. Mismatch between PON Equipment and PON provisioning attributes. Index2 not used.',
                             'Number' => 'olt-gen-pon-eqpt-prov',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Equ',
                             'CliName' => 'olt-gen-pon-eqpt-prov',
                             'Type' => 'OLT General',
                             'Repair' => 'Provisioned attributes failed to be provisioned for PON. Reprovision the PON.',
                             'Severity' => 'Maj'
                           },
                    '17' => {
                              'CliName' => 'olt-gen-alien-detect',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'A symptom of the presence of such Alien device on the PON can be that new ONUs are not able to range correctly. Check the last devices connected to the PON at the subscriber premises, as one of those is likely to dazzle the PON by continuously sending light in the upstream direction.',
                              'Type' => 'OLT General',
                              'Number' => 'olt-gen-alien-detect',
                              'Description' => 'Indicates that the OLT suspects the presence of an Alien end-user device on the PON, as a result of an Alien Detection Test. Index 2 not used.',
                              'ServiceAffecting' => 'N'
                            },
                    '14' => {
                              'Number' => 'olt-gen-loid-pwderr',
                              'Description' => 'An ONT has been discovered on the PON (Index 2 = 1 to 128). But its LOID Password is not correct. This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number, SLID and LOID of the discovered ONT.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'olt-gen-loid-pwderr',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Type' => 'OLT General',
                              'Repair' => 'No repair necessary, indication to operator that there is a Loid Password Error ONT/MDU on the PON.'
                            },
                    '21' => {
                              'CliName' => 'olt-gen-deact-lowtca',
                              'Class' => 'Equ',
                              'Severity' => 'Warn',
                              'Type' => 'OLT General',
                              'Repair' => 'Check the reason that the ONUs under the PON are deactivated.',
                              'Number' => 'olt-gen-deact-lowtca',
                              'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the low threshold.  Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number,i % is the percent).',
                              'ServiceAffecting' => 'N'
                            },
                    '19' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'This alarm indicates that there is a mismatch between the PON provisioned SFP laser characteristics and actual SFP laser transceiver that is plugged in.',
                              'Number' => 'olt-gen-sfp-mism',
                              'Severity' => 'Maj',
                              'Repair' => 'This alarm indicates that there is a mismatch between the PON provisioned SFP laser characteristics and actual SFP laser transceiver that is plugged in.  Either re-provision the PON to match the SFP. Or plug in a new SFP that matches the provisioning, or do both.',
                              'Type' => 'OLT General',
                              'CliName' => 'olt-gen-sfp-mism',
                              'Class' => 'Equ'
                            },
                    '23' => {
                              'Class' => 'Equ',
                              'CliName' => 'olt-gen-ddr-fault',
                              'Repair' => 'Plug out/in the board or send board to repair.',
                              'Type' => 'OLT General',
                              'Severity' => 'Crit',
                              'Number' => 'olt-gen-ddr-fault',
                              'Description' => 'This alarm is raise when DDR Fault is detected in PONMAC chip.',
                              'ServiceAffecting' => 'Y'
                            },
                    '2' => {
                             'Repair' => 'Laser of OLT optical module could be damaged. Consider replacing the module.',
                             'Type' => 'OLT General',
                             'Severity' => 'Crit',
                             'Class' => 'Equ',
                             'CliName' => 'olt-gen-tx-fail',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Transmitter Failure on OLT Port. Index2 not used.',
                             'Number' => 'olt-gen-tx-fail'
                           },
                    '1' => {
                             'Severity' => 'Crit',
                             'Type' => 'OLT General',
                             'Repair' => 'Suggest to put the PON interface administratively down then up again. Alternatively, try to pull out then plug back the OLT optical module in the cage..',
                             'CliName' => 'olt-gen-pon-com-fail',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'olt-gen-pon-com-fail',
                             'Description' => 'PON Communication Failure on OLT Port. Index2 not used.'
                           },
                    '15' => {
                              'Description' => 'This alarm Indicates that due to \'rogue ONT testing\' an \'unranged ONT\' on the PON may have been DISABLED via OLT broadcast \'disable laser\' command. Index 2 = not used.',
                              'Number' => 'none',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'none',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'Indicates that due to rogue ONT testing an unranged ONT on the PON may have been DISABLED via OLT broadcast disable laser command. This alarm clears automatically after 12 hours. If such an ONT was disabled, the only way to re-range it is to plan it via direct provisioning of its Serial Number. But prior to doing that, the physical ONT should be examined to determine if it has a stuck laser.',
                              'Type' => 'OLT General'
                            },
                    '13' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'olt-gen-loid-conflict',
                              'Description' => 'An ONT has been discovered on the PON (Index 2 = 1 to 128). But it\'s LOID is already in use. This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number, SLID and LOID of the discovered ONT.',
                              'Severity' => 'Min',
                              'Repair' => 'No repair necessary, indication to operator that there is a Loid Conflict ONT/MDU on the PON.',
                              'Type' => 'OLT General',
                              'CliName' => 'olt-gen-loid-conflict',
                              'Class' => 'Equ'
                            },
                    '22' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'This alarm is raised when the number of SIP configured and ranged ONTs in the PON having SIPREGTO alarm has crossed the data path integrity threshold OR this alarm is raised when the number of configured and ranged ONTs in the PON having OMCICOMM alarm has crossed the data path integrity threshold.',
                              'Number' => 'olt-gen-dp-integ',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the reason for SIP Registration Timeout alarms on POTS lines associated with this PON or Check the reason for OMCICOMM alarms associated with this PON.',
                              'Type' => 'OLT General',
                              'CliName' => 'olt-gen-dp-integ',
                              'Class' => 'Equ'
                            },
                    '16' => {
                              'Class' => 'Equ',
                              'CliName' => 'olt-gen-pon-alien-test',
                              'Repair' => 'Wait for test to complete or abort/stop current test. Once test completes, look for PONALIENDETECTED alarm to resolve the problem.',
                              'Type' => 'OLT General',
                              'Severity' => 'Maj',
                              'Description' => 'Indicates that an Alien Detection Test (part of PON diagnostics) is currently running on the PON. Index 2 not used.',
                              'Number' => 'olt-gen-pon-alien-test',
                              'ServiceAffecting' => 'N'
                            },
                    '18' => {
                              'Number' => 'olt-gen-rng-mism',
                              'Description' => 'Indicates that there are more ONUs physically connected on the PON than what is allowed by configuration (max-ranging-ont parameter).  Index 2 not used.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'olt-gen-rng-mism',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'OLT General',
                              'Repair' => 'Disconnect some ONUs from the PON or increase the parameter that is limiting the maximum number of ONUs allowed to be connected. The alarm is cleared after 12 hours or if the operator clears the alarm manually. The alarm will be raised again when the condition still exists.'
                            },
                    '9' => {
                             'Description' => 'PON Loss of Signal. OLT is not receiving any upstream transmissions. Index2 not used.',
                             'Number' => 'olt-gen-pon-loss-sig',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Comm',
                             'CliName' => 'olt-gen-pon-loss-sig',
                             'Repair' => 'The fiber connected to the corresponding OLT optical module could be damaged or broken. Check that there is no fiber cut on the feeder section. Check that the fiber connector is correctly inserted in the OLT optical module. Alternatively, the Loss of Signal could be caused by the presence of a rogue ONU connected to the PON. Consider running a Rogue Test. Please note that a Loss of Signal alarm is also raised when none of the provisioned ONUs are connected on the PON.',
                             'Type' => 'OLT General',
                             'Severity' => 'Maj'
                           }
                  },
          '172' => {
                     '1' => {
                              'CliName' => 'sdp-instance-down',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Type' => 'IHUB SDP',
                              'Repair' => 'Verify what the reason is to be operational down, use the given index to read sdpBindOperStatus of SDPbind table TLPD parameters mismatch: VC-TYPE , MTU  ? Associated service operational down ? Associated SDP operational down No configuration at the peer for this VC-id, so no egress label received',
                              'Description' => 'The alarm is raised when the operational state of the SDP is down because:   The underlying LSP is operationally down.   The LDP sessions are down. The alarm is cleared when the SDP is shutdown. The alarm is cleared when the SDP  becomes Operational up Index2=0 additional info contains:    ,',
                              'Number' => 'sdp-instance-down',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'Severity' => 'Crit',
                              'Repair' => 'Verify whether configured far end router is alive, ping configured far end IP address. Verify own status LDP, MPLS Verify LDP session/adjacency status Verify path towards far end ip accessible via network ports',
                              'Type' => 'IHUB SDP',
                              'CliName' => 'sdp-binding-down',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'sdp-binding-down',
                              'Description' => 'The alarm is raised when the SDP binding administrative state is up and the SDP binding operational state is not up. The alarm is cleared when the SDP binding is shutdown. The alarm is cleared when the SDP is shutdown. The alarm is cleared when the service is shutdown. The alarm is cleared when the SDP binding becomes  operational up. Index2=VCid ( type : TmnxVcId Unsigned32 (1..4294967295) ) Additional Info contains:    svcId, SDPbindId  Note: additional info contains data needed by AWS to access the SDP bind table that has as index svcId, sdpBindId Note: index1, index2 also uniquely identify a SDPbinding'
                            }
                   },
          '212' => {
                     '3' => {
                              'Class' => 'Comm',
                              'CliName' => 'eth-cfm-defremoteccm',
                              'Repair' => 'Restore CCM misconfigurations (peer MEP list), device failures, link failures. Check for admin status of the ccm from peer MEP.',
                              'Type' => 'IHUB ETHCFM',
                              'Severity' => 'Maj',
                              'Description' => 'The alarm is raised when this MAC address is not receiving CCMs from some remote MEP in its configured list. Loss of continuity (LOC).  The alarm is cleared . When a valid CCM frame is received from the remote MEP. . When remote MEP is removed. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Number' => 'eth-cfm-defremoteccm',
                              'ServiceAffecting' => 'Y'
                            },
                     '4' => {
                              'Description' => 'The alarm is raised when the system receives at least one invalid CCM from remote mep whose CCM Interval has not yet timed out.  The alarm is cleared  . When the defect condition no longer holds for an interval which equal to 3.5 times the remote MEP\'s last CCM interval. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Number' => 'eth-cfm-deferrorccm',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'eth-cfm-deferrorccm',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Check MA configuration: peer MEP list, MEPIDs, CCM interval etc to see if there is any mis-configuration or mis-match between MEP peers.',
                              'Type' => 'IHUB ETHCFM'
                            },
                     '1' => {
                              'Severity' => 'Min',
                              'Type' => 'IHUB ETHCFM',
                              'Repair' => 'Check for MEPS in MA the CCIEnabled flag.  Check operational status of links needed for the CCM transmission towards peer.',
                              'CliName' => 'eth-cfm-defrdiccm',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'eth-cfm-defrdiccm',
                              'Description' => 'The alarm is raised when the last CCM received in this MA from some remote MEP contains the RDI bit.    The alarm is cleared . When a CCM frame is received from a remote MEP with RDI bit clear. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.'
                            },
                     '5' => {
                              'Class' => 'Comm',
                              'CliName' => 'eth-cfm-defxconccm',
                              'Type' => 'IHUB ETHCFM',
                              'Repair' => 'Check MAID configuration. Check service configuration.',
                              'Severity' => 'Maj',
                              'Description' => 'The alarm is raised when the system receives at least one CCM from either another MAID or a lower MD Level or unsupported MD format whose CCM Interval has not yet timed out.   The alarm is cleared  . When the defect condition no longer holds for an interval which equal to 3.5 times the remote MEP\'s last CCM interval. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Number' => 'eth-cfm-defxconccm',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'Number' => 'eth-cfm-defmacstatus',
                              'Description' => 'The alarm is raised when the last CCM received in this MA from some remote MEP indicated that the transmitting MEP\'s associated MAC is reporting an error status via the port status TLV or interface status TLV.    The alarm is cleared  . When a CCM frame is received from the   remote MEP with reporting problem is cleared. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'eth-cfm-defmacstatus',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'IHUB ETHCFM',
                              'Repair' => 'Remote MEP found in dot1agCfmMepDbTable, check operational status of physical links on that MEP.'
                            }
                   },
          '192' => {
                     '2' => {
                              'Description' => 'Too many invalid attempts to login alarm via Management Access.The Session number Will have the range of  [100 65535],This alarm will be reported after a certain period of its previous occurrence.Note: This alarm shall be cleared manually.Additional Info contains:  Login Timestamp, OperatorName, Type, Session Number. Index2 = Session Number',
                              'Number' => 'login-failure',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'login-failure',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'MGMT Security Access',
                              'Repair' => 'Generated due to too many invalid attempts to login via Management Access. Check for security measures.'
                            },
                     '1' => {
                              'Type' => 'MGMT Security Access',
                              'Repair' => 'Generated due to successful login attempt via Management Access. Check for security measures.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'login-successful',
                              'ServiceAffecting' => 'N',
                              'Description' => 'A user attempted successful login via Management Access. The Session Number will have the range of 1  13 for CLI and 0...17 for TL1 Note: This alarm shall be cleared automatically, when the same user logsoff from the same user session.Additional Info contains:  Login/Logout Timestamp, OperatorName, Type.  Index2 = Management Type [upper 16 bits: CLI (0), TL1 (1)] + Session Number [lower 16 bits  Note: Management Type will have value 0 for CLI and value 1 for TL1.  It means the upper 16 bits will represent value  0  for CLI and value 1 for TL1. Note 2: this alarm is only supported on netwerk elements with IHUB-based NT\'s and 7363 MX netwerk elements!',
                              'Number' => 'login-successful'
                            }
                   },
          '10' => {
                    '14' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'he-custom4',
                              'Description' => '-',
                              'Severity' => 'Ind',
                              'Type' => 'CustomizableAlarm',
                              'Repair' => '-',
                              'CliName' => 'he-custom4',
                              'Class' => 'Env'
                            },
                    '5' => {
                             'CliName' => 'custom5',
                             'Class' => 'Env',
                             'Severity' => 'Ind',
                             'Repair' => '-',
                             'Type' => 'CustomizableAlarm',
                             'Number' => 'custom5',
                             'Description' => '-',
                             'ServiceAffecting' => 'N'
                           },
                    '13' => {
                              'Class' => 'Env',
                              'CliName' => 'he-custom3',
                              'Type' => 'CustomizableAlarm',
                              'Repair' => '-',
                              'Severity' => 'Ind',
                              'Description' => '-',
                              'Number' => 'he-custom3',
                              'ServiceAffecting' => 'N'
                            },
                    '4' => {
                             'Description' => '-',
                             'Number' => 'custom4',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'custom4',
                             'Class' => 'Env',
                             'Severity' => 'Ind',
                             'Type' => 'CustomizableAlarm',
                             'Repair' => '-'
                           },
                    '3' => {
                             'Severity' => 'Ind',
                             'Type' => 'CustomizableAlarm',
                             'Repair' => '-',
                             'CliName' => 'custom3',
                             'Class' => 'Env',
                             'ServiceAffecting' => 'N',
                             'Number' => 'custom3',
                             'Description' => '-'
                           },
                    '11' => {
                              'Description' => '-',
                              'Number' => 'he-custom1',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'he-custom1',
                              'Class' => 'Env',
                              'Severity' => 'Ind',
                              'Repair' => '-',
                              'Type' => 'CustomizableAlarm'
                            },
                    '1' => {
                             'Class' => 'Env',
                             'CliName' => 'custom1',
                             'Repair' => '-',
                             'Type' => 'CustomizableAlarm',
                             'Severity' => 'Ind',
                             'Description' => '-',
                             'Number' => 'custom1',
                             'ServiceAffecting' => 'N'
                           },
                    '12' => {
                              'Repair' => '-',
                              'Type' => 'CustomizableAlarm',
                              'Severity' => 'Ind',
                              'Class' => 'Env',
                              'CliName' => 'he-custom2',
                              'ServiceAffecting' => 'N',
                              'Description' => '-',
                              'Number' => 'he-custom2'
                            },
                    '2' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'custom2',
                             'Description' => '-',
                             'Severity' => 'Ind',
                             'Type' => 'CustomizableAlarm',
                             'Repair' => '-',
                             'CliName' => 'custom2',
                             'Class' => 'Env'
                           },
                    '15' => {
                              'Type' => 'CustomizableAlarm',
                              'Repair' => '-',
                              'Severity' => 'Ind',
                              'Class' => 'Env',
                              'CliName' => 'he-custom5',
                              'ServiceAffecting' => 'N',
                              'Number' => 'he-custom5',
                              'Description' => 'Not applicable to ERAM-A.'
                            }
                  },
          '197' => {
                     '3' => {
                              'CliName' => 'bfd-stale-entry',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB BFD',
                              'Repair' => 'Remove the bfd-enable configuration from the session for which this alarm is raised. The raised alarm can also be cleared by the following ways:  For static route:  1. When the operator succeeds in configuring the BFD Session by deleting few BFD Sessions or by manipulating Tx / Rx rates and then recreating the failed session. 2. When the static route is disabled 3. When the interface is shutdown 4. When the interface goes operationally down   For OSPF: 1. When the OSPF Neighbor state becomes not FULL or 2way. 2. When VPRN service or the OSPF protocol or the OSPF interface or the IP interface is shutdown or when the OSPF configuration is deleted.  For ISIS: 1. When the ISIS state with the adjacency  (isisISAdjState) becomes failed or down.   2. When the ISIS protocol or the ISIS interface or the ISIS interface for a level or the IP interface is shutdown or when the ISIS configuration is deleted.  For PIM: 1. When the PIM Neighbor adjacency goes down 2. PIM interface is made admin down 3. PIM node is made admin down 4. Interface is removed  For BGP: 1. When the BGP peer goes to an operational state other than Up.   2. When the VPRN service is shutdown or when the BGP protocol or BGP group or BGP peer is shutdown.   For T-LDP: 1. When the TCP session goes down. 2. When the explicit configured peer is removed.  3. When the LDP instance is stopped or when the LDP configuration is deleted. 4. When the operational state of the SDP goes down 5. When the SDP is shutdown. 6. When the SDP binding is shutdown. 7. When the service is shutdown.  For OSPF, ISIS, PIM, BGP: 1. These protocols have a retry mechanism to add the failed BFD sessions. Retry will happen for every 30 seconds interval. 2. When the operator deletes few BFD Sessions or by manipulating tx / rx rates and while retrying, existing failed session succeeds in configuring the new BFD Session.',
                              'Description' => 'The alarm is raised when an operator configures a BFD Session which fails due to following reasons: 1. crossing of 100% of BFD Max Resources 2. due to other/environment issues.  Index1: VPRN Service Identifier (svcId in the svcBaseInfoTable) or Base Router (value 0 indicates Base Router) Index2: unique identification for the alarm  Additional Info Contains: IPInterfaceName,RemoteIpAddressType,RemoteIpAddress,LocalIpaddressType,LocalIpaddress,,,Protocol vRtrId,vRtrIfIndex  The RemoteIpAddress refers to the BFD Session Remote Ip Address and the LocalIpAddress refers to the BFD Session Local Ip Address. RemoteIpAddressType and LocalIpaddressType can be either 1 or 2 for IPv4 or IPv6 respectively.  Protocol will have one of the below protocol values in string as defined in MIB:  vRtrIfBfdSessionProtocols  OBJECT-TYPE  SYNTAX  BITS { ospfv2 (0), pim (1), isis (2), staticRoute (3), mcRing (4), rsvp (5), bgp (6), vrrp (7), srrp (8), mcep (9), ldp (10), ipsecTunnel(11) } The strings used will be ospf2, pim, isis, static, mc-ring, rsvp, bgp, vrrp, srrp, mcep, ldp and ipsecTun respectively to align with the CLI display format.',
                              'Number' => 'bfd-stale-entry',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'Class' => 'Comm',
                              'CliName' => 'bfd-max-resource',
                              'Type' => 'IHUB BFD',
                              'Repair' => '1. Deletes sessions so that the number of sessions go below 90% of the maximum supported sessions. 2. Increases the receive / transmit interval in interface bfd configuration or deletes sessions so that the Tx / Rx rate goes below 90% of the maximum.',
                              'Severity' => 'Maj',
                              'Description' => 'The alarm is raised when: Case 1: More than 95%of Max supported sessions reached  Case 2:  Tx / Rx rate exceeded above 95% of the maximum  Index1=not used, Index2=not used  Additional Info Contains: ,,,,,MaxResourceReason,MaxResourceValue,  The MaxResourceReason will have values 0,1 or 2 for exceeding the 95% limits of max number of sessions, Tx rate and Rx rate as per mib definitions below: #define VAL_vRtrBfdMaxSessionReason_maxRxPacketRate 2 #define VAL_vRtrBfdMaxSessionReason_maxTxPacketRate 1 #define VAL_vRtrBfdMaxSessionReason_maxSessionsPerSlot 0  The MaxResourceValue will have the value of number of sessions, Tx rate or Rx rate depending on the MaxResourceReason.',
                              'Number' => 'bfd-max-resource',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'Severity' => 'Maj',
                              'Repair' => '1. Bring the BFD session UP. 2. Delete the BFD session by disabling bfd-enable on the routing protocol(s). 3. Remove the session by disabling bfd on the interface using no bfd. 4. Shutdown the interface on which bfd is enabled. 5. Remove all the associated protocols on which bfd is enabled corresponding to that interface. 6. Shutdown the protocol/s for which bfd is enabled.',
                              'Type' => 'IHUB BFD',
                              'CliName' => 'bfd-session-down',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when BFD session goes down.  Index1 : VPRN Service Identifier (svcId in the svcBaseInfoTable) or Base Router (value 0 indicates Base Router) Index2: unique identification for the alarm  Additional Info Contains: IPInterfaceName,RemoteIpAddressType,RemoteIpAddress,LocalIpaddressType,LocalIpaddress,,,vRtrId,vRtrIfIndex  The RemoteIpAddress refers to the BFD Session Remote Ip Address and the LocalIpAddress refers to the BFD Session Local Ip Address. RemoteIpAddressType and LocalIpaddressType can be either 1 or 2 for IPv4 or IPv6 respectively.',
                              'Number' => 'bfd-session-down'
                            }
                   },
          '61' => {
                    '3' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'A condition meaning the RF Video signal being generated out the ONT has a high power level.',
                             'Number' => 'ont-svc-video-pw-high',
                             'Repair' => '1. Check RF Video output level for being too high. 2. If Level too high, replace failed ONT. 3. Else RESET ONT. 4. Replace ONT if failure persists.',
                             'Type' => 'ONT Services Video',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'ont-svc-video-pw-high'
                           },
                    '4' => {
                             'Repair' => '1. Check RF Video output level for being too low. 2. If Level too low, replace failed ONT. 3. Else RESET ONT. 4. Replace ONT if failure persists.',
                             'Type' => 'ONT Services Video',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'ont-svc-video-pw-low',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'A condition meaning the RF Video signal being generated out the ONT has a low power level.',
                             'Number' => 'ont-svc-video-pw-low'
                           },
                    '1' => {
                             'Severity' => 'Min',
                             'Repair' => 'The provisioned VIDEO Service was rejected by the ONT during OMCI configuration requests. Verify RF Video Overlay service capability of ONT. Restart ONT to see if problem persists, or delete unsupported Video port. (Note: This service is for Video Overlay).',
                             'Type' => 'ONT Services Video',
                             'CliName' => 'ont-svc-video-conf-mis',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-svc-video-conf-mis',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the Video service.'
                           }
                  },
          '20' => {
                    '3' => {
                             'Severity' => 'Maj',
                             'Type' => 'Redundancy',
                             'Repair' => 'Check the Tx fiber. Check the default Gateway configuration. Check if the configured IP address of ping connectivity check is correct.',
                             'CliName' => 'ping-check-fail',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Notification alarm raised by NT in order to inform the operator that the ping connectivity check to the specific destination IP address has failed.',
                             'Number' => 'ping-check-fail'
                           },
                    '1' => {
                             'Severity' => 'Maj',
                             'Type' => 'Redundancy',
                             'Repair' => 'Check link on standby NT.  Check standby boards. Wait for Quench time-out.',
                             'CliName' => 'loss-over-cap',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'N',
                             'Number' => 'loss-over-cap',
                             'Description' => 'Switchover capability in a redundant system has been lost.'
                           }
                  },
          '233' => {
                     '11' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Voltage is higher than warn threshold.',
                               'Number' => 'mdu-sup2-volt-hwarn',
                               'Severity' => 'Warn',
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Type' => 'MDU ONT General Supplemental 2',
                               'CliName' => 'mdu-sup2-volt-hwarn',
                               'Class' => 'Equ'
                             },
                     '9' => {
                              'Description' => 'Temperature is higher than warn threshold.',
                              'Number' => 'mdu-sup2-temp-hwarn',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'mdu-sup2-temp-hwarn',
                              'Repair' => 'Check and decrease ONT SFP temperature.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Severity' => 'Warn'
                            },
                     '3' => {
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'mdu-sup2-tx-high',
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-sup2-tx-high',
                              'Description' => 'Tx power is higher than high threshold.'
                            },
                     '4' => {
                              'Number' => 'mdu-sup2-bias-low',
                              'Description' => 'Bias is lower than lower threshold.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'mdu-sup2-bias-low',
                              'Repair' => 'Check and increase ONT SFP bias.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Severity' => 'Min'
                            },
                     '7' => {
                              'Description' => 'Tx power is higher than warn threshold.',
                              'Number' => 'mdu-sup2-tx-hwarn',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'mdu-sup2-tx-hwarn',
                              'Class' => 'Equ',
                              'Severity' => 'Warn',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Type' => 'MDU ONT General Supplemental 2'
                            },
                     '13' => {
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup2-bias-hwarn',
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP bias.',
                               'Severity' => 'Warn',
                               'Description' => 'Bias is higher than warn threshold.',
                               'Number' => 'mdu-sup2-bias-hwarn',
                               'ServiceAffecting' => 'N'
                             },
                     '6' => {
                              'Severity' => 'Warn',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Rx power.',
                              'CliName' => 'mdu-sup2-rx-lwarn',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-sup2-rx-lwarn',
                              'Description' => 'Rx power is lower than warn threshold.'
                            },
                     '8' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-sup2-tx-lwarn',
                              'Description' => 'Tx power is lower than warn threshold.',
                              'Severity' => 'Warn',
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'CliName' => 'mdu-sup2-tx-lwarn',
                              'Class' => 'Equ'
                            },
                     '5' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-sup2-rx-hwarn',
                              'Description' => 'Rx power is higher than warn threshold.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Rx power.',
                              'Severity' => 'Warn',
                              'Class' => 'Equ',
                              'CliName' => 'mdu-sup2-rx-hwarn'
                            },
                     '14' => {
                               'Description' => 'Bias is lower than warn threshold.',
                               'Number' => 'mdu-sup2-bias-lwarn',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup2-bias-lwarn',
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP bias.',
                               'Severity' => 'Warn'
                             },
                     '10' => {
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP temperature.',
                               'Severity' => 'Warn',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup2-temp-lwarn',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Temperature is lower than warn threshold.',
                               'Number' => 'mdu-sup2-temp-lwarn'
                             },
                     '2' => {
                              'Severity' => 'Min',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP voltage.',
                              'CliName' => 'mdu-sup2-volt-low',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-sup2-volt-low',
                              'Description' => 'Voltage is lower than low threshold.'
                            },
                     '12' => {
                               'Description' => 'Voltage is lower than warn threshold.',
                               'Number' => 'mdu-sup2-volt-lwarn',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'mdu-sup2-volt-lwarn',
                               'Class' => 'Equ',
                               'Severity' => 'Warn',
                               'Repair' => 'Check and increase ONT SFP voltage.',
                               'Type' => 'MDU ONT General Supplemental 2'
                             },
                     '1' => {
                              'Number' => 'mdu-sup2-temp-low',
                              'Description' => 'Temperature is lower than low threshold.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'mdu-sup2-temp-low',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Repair' => 'Check and increase ONT SFP temperature.',
                              'Type' => 'MDU ONT General Supplemental 2'
                            }
                   },
          '29' => {
                    '8' => {
                             'Number' => 'cde-hash-error',
                             'Description' => 'Alarm raised by NT when activation of a new CDE profile failed because the CDE profile hash key is wrong.',
                             'ServiceAffecting' => 'Y',
                             'CliName' => 'cde-hash-error',
                             'Class' => 'Proc',
                             'Severity' => 'Maj',
                             'Type' => 'SwMgnt',
                             'Repair' => 'Download a new CDE profile with valid hash key. Activate the downloaded CDE profile.'
                           },
                    '6' => {
                             'Severity' => 'Maj',
                             'Type' => 'SwMgnt',
                             'Repair' => 'Download the desired CDE file again. Activate the downloaded CDE file.',
                             'CliName' => 'miss-cde-file',
                             'Class' => 'Proc',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'miss-cde-file',
                             'Description' => 'When a LSM request to download a CDE file from the NT, but the NT does not find this type of CDE file, the NT shall raise this alarm.'
                           },
                    '2' => {
                             'CliName' => 'db-rollback',
                             'Class' => 'Proc',
                             'Severity' => 'Maj',
                             'Repair' => 'Download the desired database again.',
                             'Type' => 'SwMgnt',
                             'Number' => 'db-rollback',
                             'Description' => 'The system is not able to make the selected OSWP and linked database operational (error detected in the linked database). The system comes up with the selected OSWP and the previous linked database (if possible). Index1 = eqptSlotId of the NT.',
                             'ServiceAffecting' => 'Y'
                           },
                    '5' => {
                             'Description' => 'Alarm raised by NT in case of an Xvps experiences a Customer Dependent Engineering file corruption, the Xvps board will start with default CDE values. Index1 = lowest eqptSlotId of the Xvps pair.',
                             'Number' => 'inv-cde-file',
                             'ServiceAffecting' => 'Y',
                             'CliName' => 'inv-cde-file',
                             'Class' => 'Proc',
                             'Severity' => 'Maj',
                             'Repair' => 'Download the desired CDE file again. Activate the downloaded CDE file.',
                             'Type' => 'SwMgnt'
                           },
                    '1' => {
                             'CliName' => 'sw-rollback',
                             'Class' => 'Proc',
                             'Severity' => 'Maj',
                             'Type' => 'SwMgnt',
                             'Repair' => 'Remove the corrupted OSWP (ABORT operation). Download the desired OSWP again. Activate the downloaded OSWP.',
                             'Number' => 'sw-rollback',
                             'Description' => 'The system is not able to make the NotActive OSWP and linked database operational (although no error in database is detected). The system performs an implicit rollback to the previous active OSWP (and linked database). Index1 = eqptSlotId of the NT.',
                             'ServiceAffecting' => 'Y'
                           },
                    '4' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Alarm raised by NT in case of a Xvps experiences a database corruption, the Xvps board starts with a default database. Index1 = lowest eqptSlotId of the Xvps pair.',
                             'Number' => 'xvps-inv-dbase',
                             'Repair' => 'Download the desired database again. Restore the desired database.',
                             'Type' => 'SwMgnt',
                             'Severity' => 'Maj',
                             'Class' => 'Proc',
                             'CliName' => 'xvps-inv-dbase'
                           },
                    '9' => {
                             'Description' => 'Alarm raised by NT when there is insufficient space for Sw download. A cleanup and re-download is required.',
                             'Number' => 'low-disk-space',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'low-disk-space',
                             'Class' => 'Proc',
                             'Severity' => 'Maj',
                             'Type' => 'SwMgnt',
                             'Repair' => 'Cleanup the software storage and re-download.'
                           }
                  },
          '190' => {
                     '1' => {
                              'Class' => 'Equ',
                              'CliName' => 'otdr-cap-mismatch',
                              'Repair' => 'Replace the SFP with an OTDR capable SFP or disable OTDR on that SFP.',
                              'Type' => 'OTDR',
                              'Severity' => 'Min',
                              'Number' => 'otdr-cap-mismatch',
                              'Description' => 'The alarm is raised when OTDR is enabled on a SFP and the currently plugged-in SFP does not support OTDR. The alarm is cleared when the SFP is plugged-out or when an OTDR capable SFP is plugged-in or when OTDR is disabled.',
                              'ServiceAffecting' => 'N'
                            }
                   },
          '164' => {
                     '30' => {
                               'Number' => 'sfu-gen-opt-sig-low',
                               'Description' => 'Received Optical signal level is too LOW',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-gen-opt-sig-low',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'Check Received Optical signal and increase signal level.',
                               'Severity' => 'Maj'
                             },
                     '28' => {
                               'Severity' => 'Min',
                               'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server.  A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server.  Note: If the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised.  To troubleshoot, 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.',
                               'Type' => 'SFU ONT General',
                               'CliName' => 'sfu-gen-nw-time-err',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                               'Number' => 'sfu-gen-nw-time-err'
                             },
                     '3' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-gen-ac-pwr-fail',
                              'Description' => 'Loss of external AC power to the ONT',
                              'Type' => 'SFU ONT General',
                              'Repair' => 'Wait for or repair AC power to ONT.',
                              'Severity' => 'Min',
                              'Class' => 'Env',
                              'CliName' => 'sfu-gen-ac-pwr-fail'
                            },
                     '4' => {
                              'Number' => 'sfu-gen-bat-missing',
                              'Description' => 'Battery is provisioned for ONT, but is missing',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'sfu-gen-bat-missing',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Repair' => 'Change provisioning or determine why battery is missing.',
                              'Type' => 'SFU ONT General'
                            },
                     '8' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-gen-sw-dnload-f',
                              'Description' => 'Download of software to ONT has failed',
                              'Type' => 'SFU ONT General',
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-gen-sw-dnload-f'
                            },
                     '17' => {
                               'Description' => 'ONT Mismatch detected between actual and planned upstream rate.',
                               'Number' => 'sfu-gen-us-rate-mis',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-gen-us-rate-mis',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'Correct the ONT configuration for the uptream rate.',
                               'Severity' => 'Maj'
                             },
                     '6' => {
                              'Description' => 'Battery is provisioned and present, but cannot recharge',
                              'Number' => 'sfu-gen-bat-fail',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-gen-bat-fail',
                              'Type' => 'SFU ONT General',
                              'Repair' => 'Customer needs to replace.',
                              'Severity' => 'Min'
                            },
                     '5' => {
                              'Severity' => 'Min',
                              'Type' => 'SFU ONT General',
                              'Repair' => 'If power is present, determine why battery wont charge, or why its low.',
                              'CliName' => 'sfu-gen-bat-low',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-gen-bat-low',
                              'Description' => 'Battery charge is low'
                            },
                     '12' => {
                               'Type' => 'SFU ONT General',
                               'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or  2. Change the physical ONT so that the reported Version ID will match the provisioned Version ID.',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-gen-eqpt-vers-mis',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT',
                               'Number' => 'sfu-gen-eqpt-vers-mis'
                             },
                     '23' => {
                               'Repair' => 'Provisioned attributes failed to be provisioned in ONT.  Check ONTs supported features. Delete the ONT and reprovision.',
                               'Type' => 'SFU ONT General',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-gen-eqpt-prov-sa',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'sfu-gen-eqpt-prov-sa',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes'
                             },
                     '2' => {
                              'Repair' => 'Command another ONT self-test.  If Pass, OK. If Fail, implement creative diagnostics.',
                              'Type' => 'SFU ONT General',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-gen-eqpt-selftest',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'sfu-gen-eqpt-selftest',
                              'Description' => 'ONT has failed a self-test (either autonomous or operator commanded)'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'sfu-gen-omci-fail',
                              'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications)',
                              'Severity' => 'Maj',
                              'Repair' => 'Attempt to restart the ONT.',
                              'Type' => 'SFU ONT General',
                              'CliName' => 'sfu-gen-omci-fail',
                              'Class' => 'Comm'
                            },
                     '11' => {
                               'Number' => 'sfu-gen-sw-dnload-p',
                               'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'sfu-gen-sw-dnload-p',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'Not a problem. This is a transient condition that self clears once download activity ceases.'
                             },
                     '16' => {
                               'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                               'Number' => 'sfu-gen-sw-vers-mis',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-gen-sw-vers-mis',
                               'Type' => 'SFU ONT General',
                               'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.',
                               'Severity' => 'Min'
                             },
                     '9' => {
                              'CliName' => 'sfu-gen-sw-act-fail',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Type' => 'SFU ONT General',
                              'Number' => 'sfu-gen-sw-act-fail',
                              'Description' => 'ONT failed to activate the passive image designated by the OLT.',
                              'ServiceAffecting' => 'Y'
                            },
                     '29' => {
                               'Description' => 'Received Optical signal level is too HIGH',
                               'Number' => 'sfu-gen-opt-sig-high',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'sfu-gen-opt-sig-high',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => 'Check ReceivedOptical signal and decrease signal level.',
                               'Type' => 'SFU ONT General'
                             },
                     '31' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting',
                               'Number' => 'sfu-gen-eqpt-prov-nsa',
                               'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT.  Check supported capabilites of ONT and deprovision unsupported features.',
                               'Type' => 'SFU ONT General',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-gen-eqpt-prov-nsa'
                             }
                   },
          '34' => {
                    '30' => {
                              'Number' => 'der-temp30',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Der',
                              'CliName' => 'der-temp30',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Severity' => 'Ind'
                            },
                    '10' => {
                              'Number' => 'der-temp10',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Der',
                              'CliName' => 'der-temp10',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Severity' => 'Ind'
                            },
                    '28' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-temp28',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp28'
                            },
                    '20' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-temp20',
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-temp20',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '4' => {
                             'CliName' => 'der-temp4',
                             'Class' => 'Der',
                             'Severity' => 'Ind',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Number' => 'der-temp4',
                             'ServiceAffecting' => 'N'
                           },
                    '7' => {
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Number' => 'der-temp7',
                             'ServiceAffecting' => 'N',
                             'Class' => 'Der',
                             'CliName' => 'der-temp7',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Severity' => 'Ind'
                           },
                    '17' => {
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp17',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'der-temp17',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter'
                            },
                    '8' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'der-temp8',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Severity' => 'Ind',
                             'Class' => 'Der',
                             'CliName' => 'der-temp8'
                           },
                    '6' => {
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Number' => 'der-temp6',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'der-temp6',
                             'Class' => 'Der',
                             'Severity' => 'Ind',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.'
                           },
                    '5' => {
                             'Number' => 'der-temp5',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'ServiceAffecting' => 'N',
                             'Class' => 'Der',
                             'CliName' => 'der-temp5',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Severity' => 'Ind'
                           },
                    '14' => {
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp14',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'der-temp14',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.'
                            },
                    '21' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-temp21',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Severity' => 'Ind',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'CliName' => 'der-temp21',
                              'Class' => 'Der'
                            },
                    '3' => {
                             'Number' => 'der-temp3',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'ServiceAffecting' => 'N',
                             'Class' => 'Der',
                             'CliName' => 'der-temp3',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Type' => 'TmpFilter',
                             'Severity' => 'Ind'
                           },
                    '19' => {
                              'CliName' => 'der-temp19',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Number' => 'der-temp19',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'ServiceAffecting' => 'N'
                            },
                    '2' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'der-temp2',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Severity' => 'Ind',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'CliName' => 'der-temp2',
                             'Class' => 'Der'
                           },
                    '23' => {
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'CliName' => 'der-temp23',
                              'Class' => 'Der',
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-temp23',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '12' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-temp12',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'CliName' => 'der-temp12',
                              'Class' => 'Der'
                            },
                    '1' => {
                             'Number' => 'der-temp1',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'ServiceAffecting' => 'N',
                             'Class' => 'Der',
                             'CliName' => 'der-temp1',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Severity' => 'Ind'
                           },
                    '15' => {
                              'Number' => 'der-temp15',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Der',
                              'CliName' => 'der-temp15',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Severity' => 'Ind'
                            },
                    '25' => {
                              'Number' => 'der-temp25',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Der',
                              'CliName' => 'der-temp25',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Severity' => 'Ind'
                            },
                    '13' => {
                              'Class' => 'Der',
                              'CliName' => 'der-temp13',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Severity' => 'Ind',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp13',
                              'ServiceAffecting' => 'N'
                            },
                    '29' => {
                              'CliName' => 'der-temp29',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp29',
                              'ServiceAffecting' => 'N'
                            },
                    '22' => {
                              'CliName' => 'der-temp22',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Number' => 'der-temp22',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'ServiceAffecting' => 'N'
                            },
                    '31' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-temp31',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-temp31'
                            },
                    '24' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-temp24',
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-temp24',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '27' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-temp27',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp27'
                            },
                    '26' => {
                              'Class' => 'Der',
                              'CliName' => 'der-temp26',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Severity' => 'Ind',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp26',
                              'ServiceAffecting' => 'N'
                            },
                    '11' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp11',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-temp11'
                            },
                    '16' => {
                              'Class' => 'Der',
                              'CliName' => 'der-temp16',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Severity' => 'Ind',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp16',
                              'ServiceAffecting' => 'N'
                            },
                    '9' => {
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Severity' => 'Ind',
                             'Class' => 'Der',
                             'CliName' => 'der-temp9',
                             'ServiceAffecting' => 'N',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Number' => 'der-temp9'
                           },
                    '18' => {
                              'CliName' => 'der-temp18',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp18',
                              'ServiceAffecting' => 'N'
                            }
                  },
          '67' => {
                    '5' => {
                             'Class' => 'Comm',
                             'CliName' => 'ont-svc-voip-icnf-subs',
                             'Repair' => 'The provisioned voice client cannot establish iConfig subscription. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check iConfig configuration. 5. Deprovision service if no longer required.',
                             'Type' => 'ONT Services VoIP',
                             'Severity' => 'Maj',
                             'Number' => 'ont-svc-voip-icnf-subs',
                             'Description' => 'A condition meaning that the VOIP Client iConfig Subscription request failed.',
                             'ServiceAffecting' => 'Y'
                           },
                    '14' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-subs-tls',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, TLS session must be established successfully. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Severity' => 'Maj',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TLS session could not be established.',
                              'Number' => 'ont-svc-voip-subs-tls',
                              'ServiceAffecting' => 'Y'
                            },
                    '17' => {
                              'Number' => 'ont-svc-voip-subs-err',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-subs-err',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, Subscription must be successful. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Severity' => 'Maj'
                            },
                    '8' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Unable to obtain address from DHCP Server because all attempted retransmissions timed out. This is declared when supporting IPoE.',
                             'Number' => 'ont-svc-voip-dhcp-to',
                             'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.',
                             'Type' => 'ONT Services VoIP',
                             'Severity' => 'Maj',
                             'Class' => 'Comm',
                             'CliName' => 'ont-svc-voip-dhcp-to'
                           },
                    '6' => {
                             'CliName' => 'ont-svc-voip-icnf-ntfy',
                             'Class' => 'Comm',
                             'Severity' => 'Maj',
                             'Repair' => 'The provisioned voice client NOTIFY request failed. This request is sent after the subscription SUBSCRIBE request. 1. Check network connectivity and configuration. 2. Check iConfig configuration. 3. Deprovision service if no longer required.',
                             'Type' => 'ONT Services VoIP',
                             'Description' => 'A condition meaning that the VOIP Client iConfig NOTIFY request failed.',
                             'Number' => 'ont-svc-voip-icnf-ntfy',
                             'ServiceAffecting' => 'Y'
                           },
                    '4' => {
                             'Class' => 'Comm',
                             'CliName' => 'ont-svc-voip-dhcp-fail',
                             'Repair' => 'The Voice DHCP Server can not be reached by the ONT Voice Client Software, or there is a problem with the Server. Check network connectivity and server configuration. Note: for FGU4.2, this alarm shall also include DHCP Option 90 Failure to authenticate.',
                             'Type' => 'ONT Services VoIP',
                             'Severity' => 'Maj',
                             'Number' => 'ont-svc-voip-dhcp-fail',
                             'Description' => 'A condition meaning a PPPoE Session/PPP/IPCP failure occurred when configured for PPPoE mode. As a result, the Voice Client failed to obtain its required IP addresses from the server.',
                             'ServiceAffecting' => 'Y'
                           },
                    '7' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-svc-voip-icnf-http',
                             'Description' => 'A condition meaning that the VOIP Client iConfig HTTP redirect request failed.',
                             'Severity' => 'Maj',
                             'Repair' => 'The provisioned voice client HTTP redirect failed. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check HTTP server configuration. 5. Verify configuration document data is correct. 6. Deprovision service if no longer required.',
                             'Type' => 'ONT Services VoIP',
                             'CliName' => 'ont-svc-voip-icnf-http',
                             'Class' => 'Comm'
                           },
                    '3' => {
                             'Description' => 'A condition meaning the voice gateway is unreachable for this Voice Client. For FGU4.2, this alarm shall also include HTTP Digest Failure.',
                             'Number' => 'ont-svc-voip-gw-comm',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Comm',
                             'CliName' => 'ont-svc-voip-gw-comm',
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'The Voice Gateway can not be reached by the ONT Voice Client Software or there is a registration problem. Check network connectivity and configuration. Note: for FGU4.2, this alarm shall also include HTTP Digest Failure.',
                             'Severity' => 'Maj'
                           },
                    '21' => {
                              'Number' => 'ont-svc-voip-not-rej',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the subscription request was rejected by the configuration server.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-not-rej',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a valid Notify must be received. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Severity' => 'Maj'
                            },
                    '28' => {
                              'Repair' => 'To clear, a subsequent document retrieval attempt must be successful. Check Voice Client configuration document.',
                              'Type' => 'ONT Services VoIP',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-http-mal',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-voip-http-mal',
                              'Description' => 'VOIP client cannot use configuration document for VOIP profile because the configuration document is malformed.'
                            },
                    '10' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-dhcp-noad',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-voip-dhcp-noad',
                              'Description' => 'Unable to obtain address from DHCP Server because the DHCP server failed to issue the required parameters to support IP connectivity. This alarm will occur for the following failures: - DHCP server returned an error response, - addresses received conflict with ONT reserved addresses, - an expected address needed for Voice is not received. This includes voice gateway softswitch address (when expected), Default Gateway and IP Subnet mask. Missing FT server and DNS server addresses are not alarmed here.'
                            },
                    '30' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-not-refr',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a valid Notify response for receive must be received for subscription. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Severity' => 'Warn',
                              'Description' => 'iConfig Notify response for refresh subscribe failed for VOIP profile because of one of the following conditions: iConfig Notify response for refresh subscribe failed for VOIP profile because the Notify was malformed or refresh subscription request was rejected by the configuration server.',
                              'Number' => 'ont-svc-voip-not-refr',
                              'ServiceAffecting' => 'N'
                            },
                    '20' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the Notify was malformed.',
                              'Number' => 'ont-svc-voip-not-mal',
                              'Severity' => 'Maj',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a valid Notify must be received. Check network connectivity and configuration. Check Voice Client configuration.',
                              'CliName' => 'ont-svc-voip-not-mal',
                              'Class' => 'Comm'
                            },
                    '27' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because there was a failure response from the configuration server.',
                              'Number' => 'ont-svc-voip-http-err',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-http-err'
                            },
                    '24' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-http-tls',
                              'Repair' => 'To clear, a TLS session must be established on a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Severity' => 'Maj',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TLS session could not be established.',
                              'Number' => 'ont-svc-voip-http-tls',
                              'ServiceAffecting' => 'Y'
                            },
                    '31' => {
                              'Description' => 'iConfig VOIP service can not be provided because there was a configuration error that does not map to any specific iConfig VOIP service alarms.',
                              'Number' => 'ont-svc-voip-icfg-err',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-svc-voip-icfg-err',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'To clear, an iConfig configuration must complete successfully. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP'
                            },
                    '29' => {
                              'Description' => 'iConfig subscription could not refreshed because of one of the following conditions: refresh subscribe could not be sent to the configuration server for VOIP profile because domain name could not be resolved; refresh subscribe could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration server; refresh subscribe could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed out; refresh subscribe could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server.',
                              'Number' => 'ont-svc-voip-subs-refr',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ont-svc-voip-subs-refr',
                              'Class' => 'Comm',
                              'Severity' => 'Warn',
                              'Repair' => 'To clear, any refresh must be received for subscription. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP'
                            },
                    '22' => {
                              'Number' => 'ont-svc-voip-http-dns',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because the domain name could not be resolved.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-svc-voip-http-dns',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, domain name must be resolved or not used in a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.'
                            },
                    '13' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, TCP socket must open successfully. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-subs-tcp',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TCP socket could not be opened.',
                              'Number' => 'ont-svc-voip-subs-tcp'
                            },
                    '9' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Unable to obtain address from DHCP Server because DHCP response was malformed.',
                             'Number' => 'ont-svc-voip-dhcp-mal',
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.',
                             'Severity' => 'Maj',
                             'Class' => 'Comm',
                             'CliName' => 'ont-svc-voip-dhcp-mal'
                           },
                    '18' => {
                              'Repair' => 'To clear, any Notify must be received for Subscription. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-not-to',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-voip-not-to',
                              'Description' => 'iConfig Notify response for a new subscription failed for VOIP profile because it was not received prior to timeout.'
                            },
                    '16' => {
                              'Severity' => 'Maj',
                              'Repair' => 'To clear, Subscription responses must be received. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'CliName' => 'ont-svc-voip-subs-to',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-voip-subs-to',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed out.'
                            },
                    '11' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-dhcp-leas',
                              'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Severity' => 'Min',
                              'Number' => 'ont-svc-voip-dhcp-leas',
                              'Description' => 'Unable to renew lease with DHCP Server because the server did not respond. (Note: Service is not lost when this occurs).',
                              'ServiceAffecting' => 'N'
                            },
                    '26' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because all attempted retransmissions timed out.',
                              'Number' => 'ont-svc-voip-http-to',
                              'Repair' => 'To clear, a subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-http-to'
                            },
                    '1' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'A condition meaning, voice configuration file error.',
                             'Number' => 'ont-svc-voip-cnf-file',
                             'Severity' => 'Maj',
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'The Voice provisioning file failed to be downloaded to the ONT. 1. Check connection to FTP server. 2. Check format of file. 3. Check (verify) the specified filename.',
                             'CliName' => 'ont-svc-voip-cnf-file',
                             'Class' => 'Comm'
                           },
                    '23' => {
                              'CliName' => 'ont-svc-voip-http-tcp',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a TCP socket must be opened on a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Number' => 'ont-svc-voip-http-tcp',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TCP socket could be opened.',
                              'ServiceAffecting' => 'Y'
                            },
                    '12' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-subs-dns',
                              'Repair' => '1. Domain name is resolved, or SIPPING address reconfigured to not use a Domain name.',
                              'Type' => 'ONT Services VoIP',
                              'Severity' => 'Maj',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because the domain name could not be resolved.',
                              'Number' => 'ont-svc-voip-subs-dns',
                              'ServiceAffecting' => 'Y'
                            },
                    '2' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-svc-voip-svc-mis',
                             'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned Voice Client service.',
                             'Severity' => 'Min',
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'A condition meaning that either the ONT or LT did not accept the configuration requests for the provisioned Voice Client service. Possible reasons are: 1. the service is not supported by the ONT or 2. LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the Voice Client service since not supported.',
                             'CliName' => 'ont-svc-voip-svc-mis',
                             'Class' => 'Equ'
                           },
                    '19' => {
                              'Severity' => 'Warn',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, any Notify must be received for Subscription. Check network connectivity and configuration. Check Voice Client configuration.',
                              'CliName' => 'ont-svc-voip-notref-to',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Description' => 'iConfig Notify response failed for a subscription refresh for VOIP profile because it was not received prior to timeout.',
                              'Number' => 'ont-svc-voip-notref-to'
                            },
                    '25' => {
                              'Repair' => 'To clear, an authentication must be successful on a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-http-auth',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'Number' => 'ont-svc-voip-http-auth'
                            },
                    '15' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-voip-subs-auth',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, Subscription must be successful or a non-401/407 error response is received. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Severity' => 'Maj',
                              'Number' => 'ont-svc-voip-subs-auth',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'ServiceAffecting' => 'Y'
                            }
                  },
          '239' => {
                     '1' => {
                              'Number' => 'ont-prot-not-available',
                              'Description' => 'ONT protection is currently not available.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ont-prot-not-available',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Check availability of the preferred or protecting channel pair for this ONT.',
                              'Type' => 'ONT protection'
                            }
                   },
          '175' => {
                     '1' => {
                              'Number' => 'vlanport-svc-mismatch',
                              'Description' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned VLAN port.  For GPON and XG-PON1 a Additional  Info contain bridgeportIfIndex,VlanId   For NG-PON2 a Additional info instead contains AID of ONT UNI and VlanId in decimal format (Channel Group, SubChannel Group, ONT#, ONT Slot #, ONT Port#, VlanId) e.g. 1,1,1,1,1,VlanI  NOTE: VlanId is the decimal equivalent of a 32 bit number whose construction is detailed in Appendix A.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Equ',
                              'CliName' => 'vlanport-svc-mismatch',
                              'Repair' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned VLAN port.  Possible reasons are:         1.  The service is not supported by the ONT.         2.  Setup problem. Possible solutions are to restart ONT or to deprovision the service since not supported',
                              'Type' => 'VLANPort',
                              'Severity' => 'Min'
                            }
                   },
          '1' => {
                   '6' => {
                            'Repair' => 'Check peer equipment and link between the peer equipment and the ISAM for all timing references. If BITS is used as external source for network timing reference, check that the signals at the BITS inputs to the system are within specification and that there is no Alarm Indication Signal (AIS) on these inputs.',
                            'Type' => 'Equip',
                            'Severity' => 'Crit',
                            'Class' => 'Comm',
                            'CliName' => 'timing-reference',
                            'ServiceAffecting' => 'Y',
                            'Number' => 'timing-reference',
                            'Description' => 'System has been configured to work in autonomous mode and is either in holdover mode or in free-run mode since all timing references for all preferred timing modes are in failure. In Enhanced Clock mgmt, this alarm applies to the state of the external clock sources (see alarm type Sync [134]) independently of the manual clock selection configuration (FORCE). Index 2 = not used.'
                          },
                   '8' => {
                            'Severity' => 'Crit',
                            'Type' => 'Equip',
                            'Repair' => 'The SHUB or IHUB has reset. Wait until it has restarted.',
                            'CliName' => 'shub-loc',
                            'Class' => 'Equ',
                            'ServiceAffecting' => 'Y',
                            'Number' => 'shub-loc',
                            'Description' => 'Loss of Contact with SHUB or IHUB. NT cannot communicate with SHUB or IHUB. Index 2 = not used.'
                          },
                   '5' => {
                            'Number' => 'preferred-mode',
                            'Description' => 'System has been configured to work in autonomous mode with both timing modes allowed and is not using the preferred timing mode since all timing references corresponding to the preferred timing mode are in failure. This alarm is only applicable for Basic Clock Management.  Index 2 = not used.',
                            'ServiceAffecting' => 'Y',
                            'CliName' => 'preferred-mode',
                            'Class' => 'Comm',
                            'Severity' => 'Maj',
                            'Type' => 'Equip',
                            'Repair' => 'Check the peer equipment and link between peer equipment and the ISAM for all the timing references that correspond to the preferred timing mode. If the BITS mode is E1 or DS1, check that there is no Alarm Indication Signal (AIS) on the BITS inputs to the system.'
                          },
                   '4' => {
                            'Description' => 'The NT disk has reached a 95% filling level. Index 2 = partition (0 is ISAM SW, 1 is ONT SW)',
                            'Number' => 'nt-disk-95%full',
                            'ServiceAffecting' => 'N',
                            'CliName' => 'nt-disk-95%full',
                            'Class' => 'Equ',
                            'Severity' => 'Maj',
                            'Type' => 'Equip',
                            'Repair' => 'Clean up disk space.'
                          },
                   '25' => {
                             'Severity' => 'Maj',
                             'Type' => 'Equip',
                             'Repair' => 'System will startup with default Back Panel type (NEP). Check Back Panel type configuration when system is running.',
                             'CliName' => 'back-pnl-inv',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'N',
                             'Number' => 'back-pnl-inv',
                             'Description' => 'The Back Panel type read from the SMAS is of an unknown type (only NEP). Index 2 = not used.'
                           },
                   '2' => {
                            'ServiceAffecting' => 'N',
                            'Description' => 'The SNTP server does not respond to the requested messages. Index 2 = not used.',
                            'Number' => 'sntp-comm-lost',
                            'Severity' => 'Maj',
                            'Type' => 'Equip',
                            'Repair' => 'Check SNTP server.',
                            'CliName' => 'sntp-comm-lost',
                            'Class' => 'Equ'
                          },
                   '1' => {
                            'Severity' => 'Crit',
                            'Repair' => 'Reconfigure ISAM.',
                            'Type' => 'Equip',
                            'CliName' => 'persist-data-loss',
                            'Class' => 'Equ',
                            'ServiceAffecting' => 'Y',
                            'Number' => 'persist-data-loss',
                            'Description' => 'ISAM has lost all persistent data after RESTART. System is not configured. Index 2 = not used.'
                          },
                   '10' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'cf-error',
                             'Description' => 'An error occurred while accessing the Compact Flash card. Index 2 = eqptSlotId of the NT that has the compact flash access error.',
                             'Severity' => 'Crit',
                             'Repair' => 'Replace the Compact Flash card of the concerned NT (index2 of the alarm).',
                             'Type' => 'Equip',
                             'CliName' => 'cf-error',
                             'Class' => 'Equ'
                           },
                   '28' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Notification alarm raised by the NT in order to inform the operator that the SHUB/IHUB configuration saved on NT differs from the actual SHUB/IHUB configuration, the last changes onto SHUB/IHUB database in between two configuration save actions are lost due to NT and/or SHUB/IHUB reset. Index 2 = not used.',
                             'Number' => 'shub-conf-loss',
                             'Type' => 'Equip',
                             'Repair' => 'Check SHUB/IHUB configuration with respect to database (last database changes may be lost).',
                             'Severity' => 'Crit',
                             'Class' => 'Equ',
                             'CliName' => 'shub-conf-loss'
                           }
                 },
          '247' => {
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'When the CESoPSN IWF enters or exits the packet loss state, Comcerto reports the appropriate indication messages to Host.',
                              'Number' => 'packet-loss',
                              'Repair' => '1. Determine whether problem is due to network problem or misconfiguration. 2. In case no network problem, check for misconfiguration of the pseudowire service between endpoints.',
                              'Type' => 'PseudoWire',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'packet-loss'
                            },
                     '2' => {
                              'CliName' => 'remote-packet-loss',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => '1. Determine whether problem is due to network problem or misconfiguration. 2. In case no network problem, check for misconfiguration of the pseudowire service between endpoints.',
                              'Type' => 'PseudoWire',
                              'Description' => 'When remote packet loss is detected (if enabled), Comcerto reports the appropriate indication message. Remote packet loss is indicated by reception of packets with their CW R bit set.',
                              'Number' => 'remote-packet-loss',
                              'ServiceAffecting' => 'Y'
                            },
                     '3' => {
                              'Type' => 'PseudoWire',
                              'Repair' => '1. Determine whether problem is due to no enough DSP resource or misconfiguration. 2. In case no enough DSP resource, check for misconfiguration of the pseudowire service between endpoints. 3. In case no enough DSP resource and no misconfiguration, operator should reduce the number of DS0 channel or delete this pseudo wire.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'no-dsp-resource',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'no-dsp-resource',
                              'Description' => 'When the system allocation DSP resource failed, report indication message to Host.'
                            }
                   },
          '106' => {
                     '4' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Downstream load to OBC overflow.',
                              'Number' => 'dwobc-overflow',
                              'Repair' => 'Check LT load to OBC in downstream.',
                              'Type' => 'TrafficOverflow',
                              'Severity' => 'Min',
                              'Class' => 'QOS',
                              'CliName' => 'dwobc-overflow'
                            },
                     '6' => {
                              'Type' => 'TrafficOverflow',
                              'Repair' => 'Check Voice and Video load.',
                              'Severity' => 'Min',
                              'Class' => 'QOS',
                              'CliName' => 'lwpri-overflow',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'lwpri-overflow',
                              'Description' => 'The number of BE and CF packets dropped exceed threshold.'
                            },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Upstream load overflow.',
                              'Number' => 'up-overflow',
                              'Severity' => 'Min',
                              'Type' => 'TrafficOverflow',
                              'Repair' => 'Check LT load in upstream.',
                              'CliName' => 'up-overflow',
                              'Class' => 'QOS'
                            },
                     '1' => {
                              'Number' => 'fanout',
                              'Description' => 'LT load overflow.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'fanout',
                              'Class' => 'QOS',
                              'Severity' => 'Min',
                              'Type' => 'TrafficOverflow',
                              'Repair' => 'Check LT Load.'
                            },
                     '5' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'dw-overflow',
                              'Description' => 'Downstream load overflow.',
                              'Repair' => 'Check LT load in downstream.',
                              'Type' => 'TrafficOverflow',
                              'Severity' => 'Min',
                              'Class' => 'QOS',
                              'CliName' => 'dw-overflow'
                            },
                     '3' => {
                              'Repair' => 'Check LT load to OBC in upstream.',
                              'Type' => 'TrafficOverflow',
                              'Severity' => 'Min',
                              'Class' => 'QOS',
                              'CliName' => 'upobc-overflow',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Upstream load to OBC overflow.',
                              'Number' => 'upobc-overflow'
                            }
                   },
          '181' => {
                     '4' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-vcd-cfg-vali-fail',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD config server validate  - Cannot validate configuration server Possible solutions are: Verify config server configuration. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Severity' => 'Maj',
                              'Description' => 'VCD config server validate  - Cannot validate configuration server',
                              'Number' => 'ont-vcd-cfg-vali-fail',
                              'ServiceAffecting' => 'Y'
                            },
                     '7' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-vcd-cfg-resp-err',
                              'Description' => 'VCD config server fail - Failure response received from configuration server',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD config server fail\\"" \\""Failure response received from configuration server Possible reasons: File not found. Possible solutions are: Verify config server configuration. Check for presence of configuration file on server. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-vcd-cfg-resp-err'
                            },
                     '8' => {
                              'CliName' => 'ont-vcd-cfg-file-err',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'VCD config file error\\"" \\""Configuration file received has an error  Possible reasons are: XML file received but contains invalid data. Possible solutions are: Replace the XML file on the server. Correct contents of XML file.',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Number' => 'ont-vcd-cfg-file-err',
                              'Description' => 'VCD config file error - Configuration file received has an error',
                              'ServiceAffecting' => 'Y'
                            },
                     '17' => {
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned VCD (VoIP Config Data). Possible reasons are:         1.  The service is not supported by the ONT.         2.  Setup problem. Possible solutions are to restart ONT or to deprovision the VCD since not supported.',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'ont-vcd-mis',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned VCD (VoIP Config Data).',
                               'Number' => 'ont-vcd-mis'
                             },
                     '6' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-vcd-cfg-resp-tmout',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD config server timeout  - Timeout waiting for response from configuration server Possible solutions are: Verify config server configuration. Check network alarms. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Severity' => 'Maj',
                              'Description' => 'VCD config server timeout  - Timeout waiting for response from configuration server',
                              'Number' => 'ont-vcd-cfg-resp-tmout',
                              'ServiceAffecting' => 'Y'
                            },
                     '5' => {
                              'CliName' => 'ont-vcd-cfg-auth-fail',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'VCD config server auth\\"" \\""Cannot authenticate configuration session (eg missing credentials) Possible reasons are: Invalid user login and password. Possible solutions are: Verify config server configuration. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Number' => 'ont-vcd-cfg-auth-fail',
                              'Description' => 'VCD config server auth - Cannot authenticate configuration session (eg missing credentials)',
                              'ServiceAffecting' => 'Y'
                            },
                     '14' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'ont-vcd-sub-resp-tmout',
                               'Description' => 'VCD subscription timeout  - Timeout waiting for response from subscription server',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'VCD subscription timeout  - Timeout waiting for response from subscription server Possible solutions are: Verify subscription server configuration. Check network alarms.',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'ont-vcd-sub-resp-tmout'
                             },
                     '3' => {
                              'Number' => 'ont-vcd-cfg-conn-fail',
                              'Description' => 'VCD config server connect  - Cannot connect to configuration server (due to bad credentials or other fault after the port responded)',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-vcd-cfg-conn-fail',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'VCD config server connect  - Cannot connect to configuration server (due to bad credentials or other fault after the port responded) Possible reasons are: Invalid user login and password. Possible solutions are: Verify config server configuration. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Type' => 'ONT Services VoIP CONFIG'
                            },
                     '10' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'VCD subscription reach - Cannot reach subscription server (the port cannot be reached, ICMP errors)',
                               'Number' => 'ont-vcd-sub-rech-fail',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'VCD subscription reach\\"" \\""Cannot reach subscription server (the port cannot be reached, ICMP errors) Possible reasons are: Connectivity lost. Possible solutions are: Check network connectivity and configuration.  Check for network alarms. Perform PING to ONT.',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'ont-vcd-sub-rech-fail'
                             },
                     '13' => {
                               'Number' => 'ont-vcd-sub-auth-fail',
                               'Description' => 'VCD subscription auth  - Cannot authenticate subscription session (eg missing credentials)',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'ont-vcd-sub-auth-fail',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => 'VCD subscription auth  - Cannot authenticate subscription session (eg missing credentials) Possible reasons are: Invalid user login and password. Possible solutions are: Verify subscription server configuration.',
                               'Type' => 'ONT Services VoIP CONFIG'
                             },
                     '11' => {
                               'Repair' => 'VCD subscription connect\\"" \\""Cannot connect to subscription server (due to bad credentials or other fault after the port responded) Possible reasons are: Invalid user login and password. Possible solutions are: Verify subscription server configuration.',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'ont-vcd-sub-conn-fail',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'ont-vcd-sub-conn-fail',
                               'Description' => 'VCD subscription connect - Cannot connect to subscription server (due to bad credentials or other fault after the port responded)'
                             },
                     '16' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'ont-vcd-reb-requ',
                               'Description' => 'VCD reboot request - A non-OMCI management interface has requested a reboot of the ONU. Note This alarm is used only to indicate the request and not to indicate that a reboot has actually taken place.',
                               'Severity' => 'Maj',
                               'Repair' => 'VCD reboot request\\"" \\""A non-OMCI management interface has requested a reboot of the ONU. Note\\"" \\""This alarm is used only to indicate the request and not to indicate that a reboot has actually taken place. Possible solutions are: This alarm is for information only.',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'CliName' => 'ont-vcd-reb-requ',
                               'Class' => 'Comm'
                             },
                     '9' => {
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD subscription name\\"" \\""Failed to resolve the subscription server name.  Possible reasons are: Domain name of subscription server not resolvable. Possible solutions are: Verify subscription server name. Check DNS server IP address.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-vcd-sub-nm-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VCD subscription name - Failed to resolve the subscription server name.',
                              'Number' => 'ont-vcd-sub-nm-fail'
                            },
                     '2' => {
                              'Repair' => 'VCD config server reach\\"" \\""Cannot reach configuration server (the port cannot be reached, ICMP errors) Possible reasons are: Connectivity lost. Possible solutions are: Check network connectivity and configuration.  Check for network alarms. Perform PING to ONT. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-vcd-cfg-rech-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VCD config server reach - Cannot reach configuration server (the port cannot be reached, ICMP errors)',
                              'Number' => 'ont-vcd-cfg-rech-fail'
                            },
                     '12' => {
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'VCD subscription validate\\"" \\""Cannot validate subscription server Possible solutions are: Verify subscription server configuration.',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'ont-vcd-sub-vali-fail',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'VCD subscription validate - Cannot validate subscription server',
                               'Number' => 'ont-vcd-sub-vali-fail'
                             },
                     '1' => {
                              'Repair' => 'VCD config server name\\"" \\""Failed to resolve the configuration server name. Possible reasons are: Domain name of FTP server not resolvable. Possible solutions are: Verify config server name. Check DNS server IP address. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-vcd-cfg-nm-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VCD config server name - Failed to resolve the configuration server name.',
                              'Number' => 'ont-vcd-cfg-nm-fail'
                            },
                     '15' => {
                               'Description' => 'VCD subscription fail - Failure response received from subscription server',
                               'Number' => 'ont-vcd-sub-resp-err',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Comm',
                               'CliName' => 'ont-vcd-sub-resp-err',
                               'Repair' => 'VCD subscription fail\\"" \\""Failure response received from subscription server Possible solutions are: Verify subscription server configuration. Check network alarms.',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Severity' => 'Maj'
                             }
                   },
          '121' => {
                     '20' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'cf-75%used',
                               'Description' => 'Compact flash has exceeded 75% life expectancy.',
                               'Severity' => 'Maj',
                               'Type' => 'equipSupplemental',
                               'Repair' => 'Order new compact flash to replace the aging compact flash device.',
                               'CliName' => 'cf-75%used',
                               'Class' => 'Comm'
                             },
                     '21' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Compact flash has exceeded 90% life expectancy.',
                               'Number' => 'cf-90%used',
                               'Type' => 'equipSupplemental',
                               'Repair' => 'Backup the node and replace the compact flash device.',
                               'Severity' => 'Crit',
                               'Class' => 'Comm',
                               'CliName' => 'cf-90%used'
                             },
                     '14' => {
                               'Type' => 'equipSupplemental',
                               'Repair' => '1. This is a normal alarm indicating a download is in progess to one or more ONTs. Wait for alarm to clear. This alarm is activated when the ONT VERCTL Table has been updated requiring 1 or more ONTs to have their software downloaded. The system shall clear the alarm when no further download/activations are pending. 2. Contact Nokia customer service if alarm fails to ever clear.',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'eqptsupl-ontsw-dnload',
                               'ServiceAffecting' => 'N',
                               'Number' => 'eqptsupl-ontsw-dnload',
                               'Description' => 'Downloading of ONT software stemming from Version Control (VERCTL) table to an ONT is in progress.'
                             },
                     '7' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Upload of the NE s system log file to system log server failed.',
                              'Number' => 'eqptsupl-syslog-upload',
                              'Severity' => 'Min',
                              'Type' => 'equipSupplemental',
                              'Repair' => 'NoRepairAction',
                              'CliName' => 'eqptsupl-syslog-upload',
                              'Class' => 'Comm'
                            }
                   },
          '129' => {
                     '22' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.',
                               'Number' => 'hgu-tr069-parm-fail',
                               'Severity' => 'Min',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check HGU TR069 parameters to see why failed to be provisioned.',
                               'CliName' => 'hgu-tr069-parm-fail',
                               'Class' => 'Equ'
                             },
                     '13' => {
                               'CliName' => 'ont-gen-volt-high',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Type' => 'ONT General Supplemental',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold.',
                               'Number' => 'ont-gen-volt-high',
                               'ServiceAffecting' => 'N'
                             },
                     '24' => {
                               'CliName' => 'ont-poe-overload-yell',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => 'Check the Power of PDs under the ONT.',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-poe-overload-yell',
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.',
                               'ServiceAffecting' => 'N'
                             },
                     '11' => {
                               'Repair' => 'Check and increase ONT Tx power.',
                               'Type' => 'ONT General Supplemental',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'ont-gen-tx-pwr-low',
                               'ServiceAffecting' => 'N',
                               'Number' => 'ont-gen-tx-pwr-low',
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold.'
                             },
                     '16' => {
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (decrease the number of ONT or remove optical attenuator).',
                               'Number' => 'ont-olt-rx-pw-lo',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'ont-olt-rx-pw-lo',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module,'
                             },
                     '9' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-gen-cfgdld-fail',
                              'Description' => 'Download of voice xml file to ONT failed (for OMCI download method).',
                              'Severity' => 'Maj',
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok. 3. Retry the download again.',
                              'Type' => 'ONT General Supplemental',
                              'CliName' => 'ont-gen-cfgdld-fail',
                              'Class' => 'Comm'
                            },
                     '18' => {
                               'Class' => 'Comm',
                               'CliName' => 'ont-olt-rx-pw-warnlo',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module.',
                               'Severity' => 'Warn',
                               'Number' => 'ont-olt-rx-pw-warnlo',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'ServiceAffecting' => 'N'
                             },
                     '19' => {
                               'Severity' => 'Warn',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module.',
                               'CliName' => 'ont-olt-rx-pw-warnhig',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.',
                               'Number' => 'ont-olt-rx-pw-warnhig'
                             },
                     '12' => {
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP temperature.',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'ont-gen-temp-high',
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold.',
                               'Number' => 'ont-gen-temp-high'
                             },
                     '23' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'ont-gen-tod-mismatch',
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.',
                               'Severity' => 'Min',
                               'Repair' => 'Check whether multiple PTP Port Profiles are supported by ONT.',
                               'Type' => 'ONT General Supplemental',
                               'CliName' => 'ont-gen-tod-mismatch',
                               'Class' => 'Equ'
                             },
                     '2' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'ont-gen-fan-fail',
                              'Description' => 'Fan Failure at the ONT/ONU.',
                              'Type' => 'ONT General Supplemental',
                              'Repair' => '1. Check Fan. 2. Check Ambient Temperature.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-fan-fail'
                            },
                     '1' => {
                              'Severity' => 'Min',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT. 2. Retry the download again. 3. Reload the ONT image on the OLT. Call Nokia customer service.',
                              'Type' => 'ONT General Supplemental',
                              'CliName' => 'ont-gen-sw-dnload-file',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'ont-gen-sw-dnload-file',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.'
                            },
                     '15' => {
                               'Severity' => 'Min',
                               'Repair' => 'Check ONT capability and whether support loop detection.',
                               'Type' => 'ONT General Supplemental',
                               'CliName' => 'ont-loopdetect-mis',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT loop detection configuration mismatch.',
                               'Number' => 'ont-loopdetect-mis'
                             },
                     '25' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'ont-opti-malfunc',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.',
                               'Severity' => 'Maj',
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Type' => 'ONT General Supplemental',
                               'CliName' => 'ont-opti-malfunc',
                               'Class' => 'Equ'
                             },
                     '4' => {
                              'Type' => 'ONT General Supplemental',
                              'Repair' => '1. Check Fan. 2. Check Ambient Temperature.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-high-temp-ex',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-gen-high-temp-ex',
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.'
                            },
                     '7' => {
                              'Severity' => 'Min',
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table. Note: only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO. Possible reasons for alarm are: 1. if PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table; 2. if DLVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match. Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Type' => 'ONT General Supplemental',
                              'CliName' => 'ont-gen-sw-version',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table. Note: only valid when ENT-ONT PLANVER or DLVER is provisioned as AUTO .',
                              'Number' => 'ont-gen-sw-version'
                            },
                     '8' => {
                              'Number' => 'ont-poe-exceed-max',
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ont-poe-exceed-max',
                              'Class' => 'Equ',
                              'Severity' => 'Crit',
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output.',
                              'Type' => 'ONT General Supplemental'
                            },
                     '17' => {
                               'Number' => 'ont-olt-rx-pw-hig',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit.',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'ont-olt-rx-pw-hig',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module.'
                             },
                     '14' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold.',
                               'Number' => 'ont-gen-bias-high',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP bias current.',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'ont-gen-bias-high'
                             },
                     '5' => {
                              'Number' => 'ont-gen-emergency-call',
                              'Description' => 'Emergency Call active on ONT.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ont-gen-emergency-call',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'Indication that an emergency phone call is active. Wait for the call to terminate. Note: during an emergency call, no upgrade or modification to the system should be performed which could cause call termination.',
                              'Type' => 'ONT General Supplemental'
                            },
                     '21' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT. Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair and Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2. Note: this alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1).',
                               'Number' => 'ont-gen-tune-fail',
                               'Severity' => 'Maj',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check OLT and/or ONT to see why failed to tune.',
                               'CliName' => 'ont-gen-tune-fail',
                               'Class' => 'Comm'
                             },
                     '3' => {
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-high-temp',
                              'Type' => 'ONT General Supplemental',
                              'Repair' => '1. Check Fan. 2. Check Ambient Temperature.',
                              'Severity' => 'Maj',
                              'Number' => 'ont-gen-high-temp',
                              'Description' => 'Abnormally high temperature at the ONT/ONU.',
                              'ServiceAffecting' => 'N'
                            },
                     '10' => {
                               'CliName' => 'ont-gen-rssi-mis',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support this function or parameter.',
                               'Description' => 'ONT RSSI configuration mismatch.',
                               'Number' => 'ont-gen-rssi-mis',
                               'ServiceAffecting' => 'N'
                             },
                     '20' => {
                               'Class' => 'Equ',
                               'CliName' => 'ont-gen-tod-out-sync',
                               'Repair' => '-',
                               'Type' => 'ONT General Supplemental',
                               'Severity' => 'Maj',
                               'Number' => 'ont-gen-tod-out-sync',
                               'Description' => 'ONU lost the TOD sync from OLT.',
                               'ServiceAffecting' => 'Y'
                             }
                   },
          '91' => {
                    '2' => {
                             'Number' => 'ont-uni-up-drpd-fr-tc',
                             'Description' => 'Upstream (from physical interface toward PON) Layer 2 dropped frames. The supported interfaces currently include: - ontServicesLAN, - ontServicesVDSL,  and - ontServicesMoCA.',
                             'ServiceAffecting' => 'N',
                             'Class' => 'QOS',
                             'CliName' => 'ont-uni-up-drpd-fr-tc',
                             'Repair' => '1. Check PON signal at ONT. 2. Check UNI interface physical signal. 3. Reset ONT. 4. If PM counts persist, replace ONT.',
                             'Type' => 'ONT L2 UNI Ethernet TCA',
                             'Severity' => 'Warn'
                           },
                    '1' => {
                             'Description' => 'Downstream (from PON, out physical service interface) Layer 2 dropped frames. The supported interfaces currently include: - ontServicesLAN, - ontServicesVDSL, and - ontServicesMoCA.',
                             'Number' => 'ont-uni-ds-drpd-fr-tc',
                             'ServiceAffecting' => 'N',
                             'Class' => 'QOS',
                             'CliName' => 'ont-uni-ds-drpd-fr-tc',
                             'Repair' => '1. Check Receive PON signal at ONT. 2. Check Transmit PON signal at OLT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.',
                             'Type' => 'ONT L2 UNI Ethernet TCA',
                             'Severity' => 'Warn'
                           }
                  },
          '177' => {
                     '2' => {
                              'Repair' => 'Increase prefix limit if memory resources are available. If memory is not available, modify policies to reduce BGP route importation.',
                              'Type' => 'IHUB BGP NG',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'bgp-routes-mid-limit',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The prefix limit is the maximum number of routes BGP can learn from a peer. The alarm is raised when 90% of the maximum allowed peer routes are learned. The alarm is cleared when the number of peer routes learned drop to or below 80% of the maximum allowed or when the VPRN service is shutdown or when the BGP protocol or the BGP group or BGP peer is shutdown. The alarm is also cleared when the maximum number of routes for this BGP peer is reached and BGP with peer goes down. It applies to v4 as well as to v6. Index2 = BGP neighbor index (non zero value, unique across all alarms within this type): it identifies a BGP neighbor; the neighbor is an IPv4 or IPv6 Peer and is identified through additional info (tBgpPeerNgAddress in the tBgpPeerNgTable).  Additional Info contains: tBgpPeerNgAddress>  vRtrId,tBgpPeerNgAddressType',
                              'Number' => 'bgp-routes-mid-limit'
                            },
                     '1' => {
                              'Class' => 'Comm',
                              'CliName' => 'bgp-peer-down',
                              'Type' => 'IHUB BGP NG',
                              'Repair' => 'Check admin status of all BGP components, e.g. interfaces, group and neighbor should be \'no shutdown.\' Check operational status of any interfaces needed for peer connections. If admin and operational states are up, then BGP config commands must be reviewed for misconfiguration, e.g. verify autonomous system ids of peers are correct. Check BGP prefix limit if memory resources are available.  If memory is not available, modify policies to reduce BGP route importation.',
                              'Severity' => 'Crit',
                              'Number' => 'bgp-peer-down',
                              'Description' => 'The alarm is raised when the BGP peer has an operational state other than Up.  It is cleared when the operational state is Up or when the VPRN service is shutdown or when the BGP protocol or BGP group or BGP peer is shutdown. It applies to v4 as well as to v6. Index2 = BGP neighbor index (non zero value, unique across all alarms within this type): it identifies a BGP neighbor; the neighbor is an IPv4 or IPv6 Peer and is identified through additional info (tBgpPeerNgAddress in the tBgpPeerNgTable).  Additional Info contains: tBgpPeerNgAddress>  vRtrId,tBgpPeerNgAddressType',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '165' => {
                     '21' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Check quality of line from ONT if condition persists.  OLT received a transmission from the ONT at an unexpected place within the upstream virtual frame.',
                               'Type' => 'SOHO ONT PLOAM',
                               'CliName' => 'soho-ploam-win-drift',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Drift of Window.  (GPON only)',
                               'Number' => 'soho-ploam-win-drift'
                             },
                     '4' => {
                              'Type' => 'SOHO ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'soho-ploam-loss-cd',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'soho-ploam-loss-cd',
                              'Description' => 'Loss of GEM/ATM Channel Delineation of ONT'
                            },
                     '7' => {
                              'Repair' => 'Re-range the ONT.',
                              'Type' => 'SOHO ONT PLOAM',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'soho-ploam-startup-fai',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Startup Failure in Ranging of ONT',
                              'Number' => 'soho-ploam-startup-fai'
                            },
                     '17' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'soho-ploam-sig-fail',
                               'Description' => 'Signal Fail BER threshold exceeded from ONT',
                               'Severity' => 'Maj',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                               'CliName' => 'soho-ploam-sig-fail',
                               'Class' => 'Comm'
                             },
                     '6' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Physical Equipment Error of ONT',
                              'Number' => 'soho-ploam-phy-eqpt-er',
                              'Repair' => 'Perform loop back tests.',
                              'Type' => 'SOHO ONT PLOAM',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'soho-ploam-phy-eqpt-er'
                            },
                     '20' => {
                               'Number' => 'soho-ploam-oam',
                               'Description' => 'Loss of PLOAM for ONT.',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'soho-ploam-oam',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => '1. Check receive signal at ONT.   2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.'
                             },
                     '28' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'soho-ploam-looc',
                               'Description' => 'Loss of OMCI Channel due to persistent MIC failure',
                               'Severity' => 'Maj',
                               'Repair' => '1. Power Cycle the ONT unit 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit 3. If problem persists after registration ID re-programming, replace the ONT unit.',
                               'Type' => 'SOHO ONT PLOAM',
                               'CliName' => 'soho-ploam-looc',
                               'Class' => 'Comm'
                             },
                     '26' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn t affect the entire PON.',
                               'Number' => 'soho-ploam-rog-disa',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                               'Type' => 'SOHO ONT PLOAM',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'soho-ploam-rog-disa'
                             },
                     '18' => {
                               'Severity' => 'Min',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT',
                               'CliName' => 'soho-ploam-dying-gasp',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Received Dying Gasp indication from ONT.',
                               'Number' => 'soho-ploam-dying-gasp'
                             },
                     '9' => {
                              'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.',
                              'Type' => 'SOHO ONT PLOAM',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'soho-ploam-sig-degrade',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'soho-ploam-sig-degrade',
                              'Description' => 'Signal Degrade BER threshold exceeded from ONT.'
                            },
                     '22' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Check receive signal at ONT.  The OLT transmission was received with errors at the ONT.',
                               'Type' => 'SOHO ONT PLOAM',
                               'CliName' => 'soho-ploam-rdi',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Remote Defect Indication from ONT.',
                               'Number' => 'soho-ploam-rdi'
                             },
                     '13' => {
                               'Class' => 'Comm',
                               'CliName' => 'soho-ploam-err-msg',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                               'Severity' => 'Maj',
                               'Description' => 'Message Error Message from ONT',
                               'Number' => 'soho-ploam-err-msg',
                               'ServiceAffecting' => 'Y'
                             },
                     '24' => {
                               'Severity' => 'Maj',
                               'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT.  If condition persists, replace ONT.',
                               'Type' => 'SOHO ONT PLOAM',
                               'CliName' => 'soho-ploam-loss-ks',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'soho-ploam-loss-ks',
                               'Description' => 'Loss of Key synchronization between OLT and ONT.  This key is used for the AES encryption algorithm between OLT and ONT.'
                             },
                     '27' => {
                               'Severity' => 'Maj',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.',
                               'CliName' => 'soho-ploam-diff-reach',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT has been deactivated because its location on the PON has exceeded its  differential reach capability.',
                               'Number' => 'soho-ploam-diff-reach'
                             },
                     '15' => {
                               'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).',
                               'Number' => 'soho-ploam-inactive',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'soho-ploam-inactive',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'ONT needs to be ranged (made active).'
                             },
                     '25' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT.',
                               'Number' => 'soho-ploam-pwr-burst',
                               'Severity' => 'Min',
                               'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode',
                               'Type' => 'SOHO ONT PLOAM',
                               'CliName' => 'soho-ploam-pwr-burst',
                               'Class' => 'Comm'
                             },
                     '19' => {
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'soho-ploam-deact-fail',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'soho-ploam-deact-fail',
                               'Description' => 'Deactivate Failure of ONT.'
                             },
                     '2' => {
                              'Number' => 'soho-ploam-loss-ack',
                              'Description' => 'Loss of Acknowledge from ONT',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'soho-ploam-loss-ack',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                              'Type' => 'SOHO ONT PLOAM'
                            },
                     '12' => {
                               'CliName' => 'soho-ploam-disabled',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS.  If alarm occurs again, then ONT must likely be physically repaired or swapped.  Note: This can occur due to detection of a ROGUE ONT.',
                               'Type' => 'SOHO ONT PLOAM',
                               'Number' => 'soho-ploam-disabled',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions.  This is actually a defense alarm so that the ONT doesn t affect the entire PON.  This is also declared for ROGUE ONT detection.',
                               'ServiceAffecting' => 'Y'
                             },
                     '1' => {
                              'Class' => 'Comm',
                              'CliName' => 'soho-ploam-loss-sig',
                              'Type' => 'SOHO ONT PLOAM',
                              'Repair' => 'Check receive signal at ONT.',
                              'Severity' => 'Maj',
                              'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).',
                              'Number' => 'soho-ploam-loss-sig',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '104' => {
                     '1' => {
                              'CliName' => 'loss-env-mon',
                              'Class' => 'Equ',
                              'Severity' => 'Crit',
                              'Type' => 'Externaldev',
                              'Repair' => 'Check existence of Environment Box.',
                              'Number' => 'loss-env-mon',
                              'Description' => 'The environment box doesn\'t exist or is not alive.',
                              'ServiceAffecting' => 'N'
                            }
                   },
          '219' => {
                     '1' => {
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT.  2. Retry the download again.  3. Reload the ONT image on the OLT.  Call Nokia customer service.',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup-sw-file-error',
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-sup-sw-file-error',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.'
                            },
                     '23' => {
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.',
                               'Number' => 'sfu-sup-tod-mismatch',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup-tod-mismatch',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'check whether multiple PTP Port Profiles are supported by ONT.',
                               'Severity' => 'Min'
                             },
                     '2' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Fan Failure at the ONT/ONU',
                              'Number' => 'sfu-sup-fan-failure',
                              'Severity' => 'Maj',
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'CliName' => 'sfu-sup-fan-failure',
                              'Class' => 'Equ'
                            },
                     '12' => {
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP temperrature',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup-sfp-temp-high',
                               'ServiceAffecting' => 'N',
                               'Number' => 'sfu-sup-sfp-temp-high',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold'
                             },
                     '19' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'sfu-sup-olt-rx-hi-warn',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SFU ONT General Supplemental',
                               'Severity' => 'Warn',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-sup-olt-rx-hi-warn'
                             },
                     '25' => {
                               'Number' => 'sfu-opti-malfunc',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-opti-malfunc',
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Type' => 'SFU ONT General Supplemental',
                               'Severity' => 'Maj'
                             },
                     '15' => {
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support loop detection',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup-ld-cfg-mism',
                               'ServiceAffecting' => 'N',
                               'Number' => 'sfu-sup-ld-cfg-mism',
                               'Description' => 'ONT loop detection configuration mismatch'
                             },
                     '24' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'sfu-sup-poe-overload-yell',
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check the Power of PDs under the ONT.',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup-poe-overload-yell'
                             },
                     '13' => {
                               'Number' => 'sfu-sup-sfp-volt-high',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'sfu-sup-sfp-volt-high',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => 'Check and decrease ONT SFP voltage',
                               'Type' => 'SFU ONT General Supplemental'
                             },
                     '22' => {
                               'Class' => 'Equ',
                               'CliName' => 'sfu-tr069-parm-fail',
                               'Repair' => 'check HGU TR069 parameters to see why failed to be provisioned.',
                               'Type' => 'SFU ONT General Supplemental',
                               'Severity' => 'Min',
                               'Number' => 'sfu-tr069-parm-fail',
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.',
                               'ServiceAffecting' => 'N'
                             },
                     '18' => {
                               'Class' => 'Comm',
                               'CliName' => 'sfu-sup-olt-rx-lo-warn',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Severity' => 'Warn',
                               'Number' => 'sfu-sup-olt-rx-lo-warn',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'ServiceAffecting' => 'N'
                             },
                     '9' => {
                              'Description' => 'Download of voice xml file to ONT failed (For OMCI download method)',
                              'Number' => 'sfu-sup-cfg-dnld-fail',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'sfu-sup-cfg-dnld-fail',
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok 3. Retry the download again.',
                              'Type' => 'SFU ONT General Supplemental',
                              'Severity' => 'Maj'
                            },
                     '16' => {
                               'Repair' => '1,check optical attenuator or the line problem 2,check SFP module,',
                               'Type' => 'SFU ONT General Supplemental',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-sup-olt-rx-low',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'sfu-sup-olt-rx-low',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (Decrease the number of ONT or remove optical attenuator)'
                             },
                     '11' => {
                               'Severity' => 'Min',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check and increase ONT Tx power',
                               'CliName' => 'sfu-sup-sfp-tx-low',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold',
                               'Number' => 'sfu-sup-sfp-tx-low'
                             },
                     '10' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT RSSI configuration mismatch',
                               'Number' => 'sfu-sup-rssi-cfg-mism',
                               'Severity' => 'Min',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support this function or parameter',
                               'CliName' => 'sfu-sup-rssi-cfg-mism',
                               'Class' => 'Equ'
                             },
                     '20' => {
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => '-',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup-tod-out-sync',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'ONU lost the TOD sync from OLT',
                               'Number' => 'sfu-sup-tod-out-sync'
                             },
                     '14' => {
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold',
                               'Number' => 'sfu-sup-sfp-bias-high',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'sfu-sup-sfp-bias-high',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => 'Check and decrease ONT SFP bias current',
                               'Type' => 'SFU ONT General Supplemental'
                             },
                     '5' => {
                              'Repair' => 'Indication that an emergency phone call is active.  Wait for the call to terminate. Note: During an emergency call, no upgrade or modification to the system should be performed which could cause call termination.',
                              'Type' => 'SFU ONT General Supplemental',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'sfu-sup-emergency-call',
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-sup-emergency-call',
                              'Description' => 'Emergency Call active on ONT.'
                            },
                     '8' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-sup-poe-exceed-max',
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU',
                              'Severity' => 'Crit',
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output',
                              'CliName' => 'sfu-sup-poe-exceed-max',
                              'Class' => 'Equ'
                            },
                     '17' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit',
                               'Number' => 'sfu-sup-olt-rx-high',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SFU ONT General Supplemental',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-sup-olt-rx-high'
                             },
                     '7' => {
                              'Severity' => 'Min',
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO ,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Type' => 'SFU ONT General Supplemental',
                              'CliName' => 'sfu-sup-swverctrl-err',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'Number' => 'sfu-sup-swverctrl-err'
                            },
                     '4' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'sfu-sup-temp-shutoff',
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Type' => 'SFU ONT General Supplemental',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup-temp-shutoff'
                            },
                     '3' => {
                              'Description' => 'Abnormally high temperature at the ONT/ONU',
                              'Number' => 'sfu-sup-temp-high-warn',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'sfu-sup-temp-high-warn',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature'
                            },
                     '21' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT.  Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair  AND  Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2 . NOTE:  This alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1)',
                               'Number' => 'sfu-sup-ont-tune-fail',
                               'Repair' => 'Check OLT and/or ONT to see why failed to tune.',
                               'Type' => 'SFU ONT General Supplemental',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-sup-ont-tune-fail'
                             }
                   },
          '131' => {
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'LSM Group Switchover capability in a redundant system has been lost. Index1 = actual slotId of the LSM pair (i.e. the slotId of the preferred active LSM).',
                              'Number' => 'loss-lsmswp-cap',
                              'Repair' => 'Check link on standby LSM. Check standby boards. Wait for Quench time-out.',
                              'Type' => 'LSM Redundancy',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'loss-lsmswp-cap'
                            },
                     '2' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'inv-xvps-pair-data',
                              'Description' => 'When xVPS pair is configured in redundant operation, the data of the active board is different from the standby board. Index1 = actual slotId of the LSM pair (i.e. the slotId of the preferred active LSM).',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the xVPS pair Data',
                              'Type' => 'LSM Redundancy',
                              'CliName' => 'inv-xvps-pair-data',
                              'Class' => 'Equ'
                            }
                   },
          '202' => {
                     '5' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Check MAID configuration. Check service configuration',
                              'Type' => 'CFM-IACM',
                              'CliName' => 'cfm-defxconccm',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'cfm-defxconccm',
                              'Description' => 'This MA is receiving CCMs that could be from some other MA. Mismerge condition.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The last CCM received in this MA from some remote MEP contained the RDI bit.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndext,,dot1agCfmMepIfIndex',
                              'Number' => 'cfm-defrdiccm',
                              'Type' => 'CFM-IACM',
                              'Repair' => 'Check for MEPS in MA with the CCIEnabled flag.  Check operational status of links needed for the CCM transmission towards peer',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'cfm-defrdiccm'
                            },
                     '2' => {
                              'Description' => 'The last CCM received in this MA from some remote MEP indicated that the transmitting MEP s associated MAC is reporting an error status via the Port Status TLV or Interface Status TLV.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex.',
                              'Number' => 'cfm-defmacstatus',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'cfm-defmacstatus',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'CFM-IACM',
                              'Repair' => 'Check for failed bridge or aggregated ports in the remote MEPs in the MA'
                            },
                     '6' => {
                              'Class' => 'Comm',
                              'CliName' => 'cfm-defais',
                              'Type' => 'CFM-IACM',
                              'Repair' => 'Remote MEP found in dot1agCfmMepDbTable, check device failures or physical links on that MEP.',
                              'Severity' => 'Min',
                              'Number' => 'cfm-defais',
                              'Description' => 'This MA is receiving AIS. Additional Info contains : dot1agCfmMdIndex, dot1agCfmMaIndex,,dot1agCfmMepIfIndex.',
                              'ServiceAffecting' => 'Y'
                            },
                     '4' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'cfm-deferrorccm',
                              'Description' => 'This MA is receiving invalid CCMs.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex',
                              'Repair' => 'Check MA configuration: peer MEP list, MEPIDs, CCM transmission periods',
                              'Type' => 'CFM-IACM',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'cfm-deferrorccm'
                            },
                     '3' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'cfm-defremoteccm',
                              'Description' => 'This MA is not receiving CCMs from some remote MEP in its configured list. Loss of continuity (LOC).  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex',
                              'Type' => 'CFM-IACM',
                              'Repair' => 'Check CCM misconfigurations (peer MEP list), device failures, link failures',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'cfm-defremoteccm'
                            }
                   },
          '225' => {
                     '13' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'pon-t-txucdropfrmhi',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded High TCA setting.',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn',
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-txucdropfrmhi'
                             },
                     '22' => {
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'pon-t-rxtotdropfrmhi',
                               'ServiceAffecting' => 'N',
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-rxtotdropfrmhi',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs',
                               'Severity' => 'Warn'
                             },
                     '24' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'pon-t-rxtotdropfrmlo',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn',
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-rxtotdropfrmlo'
                             },
                     '11' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'DBA Congestion Period has exceeded Medium TCA setting.',
                               'Number' => 'pon-t-dbacongperiodmd',
                               'Severity' => 'Warn',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'CliName' => 'pon-t-dbacongperiodmd',
                               'Class' => 'QOS'
                             },
                     '16' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'pon-t-txmcdropfrmhi',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded High TCA setting.',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn',
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-txmcdropfrmhi'
                             },
                     '9' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Upstream Total Utilization has exceeded Low TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'pon-t-rxtotutillo',
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Class' => 'QOS',
                              'CliName' => 'pon-t-rxtotutillo'
                            },
                     '18' => {
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-txmcdropfrmlo',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs',
                               'Severity' => 'Warn',
                               'Number' => 'pon-t-txmcdropfrmlo',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Low TCA setting.',
                               'ServiceAffecting' => 'N'
                             },
                     '19' => {
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-txbcdropfrmhi',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs',
                               'Severity' => 'Warn',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'pon-t-txbcdropfrmhi',
                               'ServiceAffecting' => 'N'
                             },
                     '23' => {
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'pon-t-rxtotdropfrmmd',
                               'ServiceAffecting' => 'N',
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-rxtotdropfrmmd',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn'
                             },
                     '2' => {
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Class' => 'QOS',
                              'CliName' => 'pon-t-txmcutilmd',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Downstream Multicast Utilization has exceeded Medium TCA setting.',
                              'Number' => 'pon-t-txmcutilmd'
                            },
                     '12' => {
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Severity' => 'Warn',
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-dbacongperiodlo',
                               'ServiceAffecting' => 'N',
                               'Number' => 'pon-t-dbacongperiodlo',
                               'Description' => 'DBA Congestion Period has exceeded Low TCA setting.'
                             },
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'pon-t-txmcutilhi',
                              'Description' => 'Downstream Multicast Utilization has exceeded High TCA setting.',
                              'Severity' => 'Warn',
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'CliName' => 'pon-t-txmcutilhi',
                              'Class' => 'QOS'
                            },
                     '15' => {
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-txucdropfrmlo',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'pon-t-txucdropfrmlo',
                               'ServiceAffecting' => 'N'
                             },
                     '7' => {
                              'Severity' => 'Warn',
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'CliName' => 'pon-t-rxtotutilhi',
                              'Class' => 'QOS',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Upstream Total Utilization has exceeded High TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'pon-t-rxtotutilhi'
                            },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'pon-t-txtotutilhi',
                              'Description' => 'Downstream Total Utilization has exceeded High TCA setting a Index2 = 1 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding  utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Severity' => 'Warn',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'CliName' => 'pon-t-txtotutilhi',
                              'Class' => 'QOS'
                            },
                     '17' => {
                               'Number' => 'pon-t-txmcdropfrmmd',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Medium TCA setting.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-txmcdropfrmmd',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn'
                             },
                     '8' => {
                              'CliName' => 'pon-t-rxtotutilmd',
                              'Class' => 'QOS',
                              'Severity' => 'Warn',
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Description' => 'Upstream Total Utilization has exceeded Medium TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'pon-t-rxtotutilmd',
                              'ServiceAffecting' => 'N'
                            },
                     '6' => {
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Class' => 'QOS',
                              'CliName' => 'pon-t-txtotutillo',
                              'ServiceAffecting' => 'N',
                              'Number' => 'pon-t-txtotutillo',
                              'Description' => 'Downstream Total Utilization has exceeded Low TCA setting.  a Index2 = 1 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '14' => {
                               'Class' => 'QOS',
                               'CliName' => 'pon-t-txucdropfrmmd',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn',
                               'Number' => 'pon-t-txucdropfrmmd',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Medium TCA setting.',
                               'ServiceAffecting' => 'N'
                             },
                     '5' => {
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Class' => 'QOS',
                              'CliName' => 'pon-t-txtotutilmd',
                              'ServiceAffecting' => 'N',
                              'Number' => 'pon-t-txtotutilmd',
                              'Description' => 'Downstream Total Utilization has exceeded Medium TCA setting a Index2 = 1 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '21' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'pon-t-txbcdropfrmlo',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Low TCA setting.',
                               'Severity' => 'Warn',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs',
                               'CliName' => 'pon-t-txbcdropfrmlo',
                               'Class' => 'QOS'
                             },
                     '3' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'pon-t-txmcutillo',
                              'Description' => 'Downstream Multicast Utilization has exceeded Low TCA setting.',
                              'Severity' => 'Warn',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'CliName' => 'pon-t-txmcutillo',
                              'Class' => 'QOS'
                            },
                     '10' => {
                               'CliName' => 'pon-t-dbacongperiodhi',
                               'Class' => 'QOS',
                               'Severity' => 'Warn',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Description' => 'DBA Congestion Period has exceeded High TCA setting.',
                               'Number' => 'pon-t-dbacongperiodhi',
                               'ServiceAffecting' => 'N'
                             },
                     '20' => {
                               'CliName' => 'pon-t-txbcdropfrmmd',
                               'Class' => 'QOS',
                               'Severity' => 'Warn',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'pon-t-txbcdropfrmmd',
                               'ServiceAffecting' => 'N'
                             }
                   },
          '55' => {
                    '9' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'This alarm is raised when client\'s username or password is invalid, or current username has established a session already. Cleared when a new authentication process on this port start or the old session is cleared.',
                             'Number' => 'user-pwd-fault',
                             'Severity' => 'Maj',
                             'Repair' => 'Check configuration of RADIUS server.',
                             'Type' => 'authentication',
                             'CliName' => 'user-pwd-fault',
                             'Class' => 'Proc'
                           },
                    '8' => {
                             'Severity' => 'Maj',
                             'Type' => 'authentication',
                             'Repair' => 'No repair necessary, indication that more than one device use same mac to authenticate.',
                             'CliName' => 'auth-mac-conflict',
                             'Class' => 'Proc',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'auth-mac-conflict',
                             'Description' => 'This alarm is raised when current MAC address has established a session already or when the authentication process failed for client\'s MAC address since it conflicted with configured static MAC address, cleared when a new authentication process on this port start or the old session is cleared.'
                           },
                    '2' => {
                             'Description' => 'Failure to assign a VLAN for a user session: unknown VLAN: VLAN returned by RADIUS server is not locally configured in the system; or no VLAN: RADIUS server did not return a VLAN while no default VLAN is locally configured for the domain.',
                             'Number' => 'vlan-assign-fail',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Proc',
                             'CliName' => 'vlan-assign-fail',
                             'Repair' => 'Check configuration of system. Check configuration of RADIUS server.',
                             'Type' => 'authentication',
                             'Severity' => 'Maj'
                           },
                    '7' => {
                             'Number' => 'vsa-info-invalid',
                             'Description' => 'This alarm is raised when server distribute vlanID or QoS profile ID mismatch before and after re-authenticaton, or distribute un-preconfigured vlanID or QoS profile ID, or distributed dynamic vlan has been attached static mac @ on by VSA, tunnel or other ways. Cleared when new authentication process on this port start.',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Proc',
                             'CliName' => 'vsa-info-invalid',
                             'Repair' => 'Check configuration of RADIUS server.',
                             'Type' => 'authentication',
                             'Severity' => 'Maj'
                           }
                  },
          '226' => {
                     '3' => {
                              'Severity' => 'Min',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'No repair necessary\\"" \\""indication to operator that further provisioning should commence -\\"" \\""(Index 2 = 1 to 64)',
                              'CliName' => 'chpr-unprov-ont',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'New ONT Detected. An unprovisioned ONT has been discovered on the Channel Pair (Index 2 = 1 to 128) .  This Index 2 points to a SNMP table entry (bponPonDiscovOntTable) that contains the Serial Number, SLID, LOID and UsRate of the discovered ONT. Additional Info contains the values for Serial Number, SLID, LOID and UsRate of the discovered ONT e.g. SERNUM = ALCL00000001, SLID = SLIDabcd0001, LOID = admin1, USRATE = 10g.',
                              'Number' => 'chpr-unprov-ont'
                            },
                     '7' => {
                              'Number' => 'chpr-loid-conflict',
                              'Description' => 'An ONT has been discovered on the Channel Pair (Index 2 = 1 to 128). But its LOID is already in use.This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number,SLID and LOID of the discovered ONT.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'chpr-loid-conflict',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Repair' => 'No repair necessary.',
                              'Type' => 'Channel Pair Miscellaneous'
                            },
                     '4' => {
                              'Number' => 'chpr-prov-mismatch',
                              'Description' => 'Channel Pair failed to be provisioned.  Mismatch between Channel Pair Equipment and Channel Pair provisioning attributes;  Index2 not used',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'chpr-prov-mismatch',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'Provisioned attributes failed to be provisioned for Channel Pair.  Reprovision the Channel Pair.'
                            },
                     '8' => {
                              'Class' => 'Equ',
                              'CliName' => 'chpr-loid-pwd-err',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'No repair necessary.',
                              'Severity' => 'Min',
                              'Description' => 'An ONT has been discovered on the Channel Pair (Index 2 = 1 to 128). But its LOID Password is not correct.This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number,SLID and LOID of the discovered ONT.',
                              'Number' => 'chpr-loid-pwd-err',
                              'ServiceAffecting' => 'N'
                            },
                     '6' => {
                              'Severity' => 'Maj',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => undef,
                              'CliName' => 'chpr-diagnostic',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'A diagnostics is currently active on the Channel Pair looking for misbehaviing ONTs',
                              'Number' => 'chpr-diagnostic'
                            },
                     '14' => {
                               'Severity' => 'Crit',
                               'Repair' => 'Check the reason that the ONUs under the channel pair are deactivated.',
                               'Type' => 'Channel Pair Miscellaneous',
                               'CliName' => 'chpr-deact-hightca',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'chpr-deact-hightca',
                               'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the high threshold. Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number, % is the percent).'
                             },
                     '5' => {
                              'Class' => 'Comm',
                              'CliName' => 'chpr-loss-sig',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'Check receive Channel Pair Fiber input at OLT.',
                              'Severity' => 'Maj',
                              'Number' => 'chpr-loss-sig',
                              'Description' => 'Channel Pair Loss of Signal.  OLT is not receiving any upstream transmissions.',
                              'ServiceAffecting' => 'Y'
                            },
                     '10' => {
                               'Number' => 'chpr-sfp-mismatch',
                               'Description' => 'This alarm indicates that their is a mismatch between the channel-pair provisioned SFP laser characteristics and actual SFP laser transceive that is plugge in. Only applicable for NG-Channel Pair2',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Equ',
                               'CliName' => 'chpr-sfp-mismatch',
                               'Repair' => 'This alarm indicates that their is a mismatch between the channel-pair provisioned SFP laser characteristics and actual SFP laser transceive that is plugged in.  Either re-provision the channel-pair to match the SFP. Or plug in a new SFP that matches the provisioning, or do both.',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Severity' => 'Maj'
                             },
                     '11' => {
                               'Severity' => 'Maj',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'Configure max ranging onts number, connect more onts than this number in the Channel Pair, under this condition, will raise this alarm. 12 hours later the alarm will be cleared. If the operator clears the alarm manually by command, the alarm will be cleared. The alarm will be raised again if condition still exist.',
                               'CliName' => 'chpr-rng-mismatch',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'chpr-rng-mismatch',
                               'Description' => 'Max ranging ONTs number configured on the Channel Pair is less than the actual number of connected ONT on Channel Pair.'
                             },
                     '16' => {
                               'Class' => 'Equ',
                               'CliName' => 'chpr-dp-integ',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'Check the reason for SIP Registration Timeout alarms on POTS lines associated with this Channel-Pair.',
                               'Severity' => 'Maj',
                               'Description' => 'This alarm is raised when the number of ONTs associated with the channelpair, provisioned with SIP lines and having SIPREGTO alarm, has crossed the data path integrity threshold.',
                               'Number' => 'chpr-dp-integ',
                               'ServiceAffecting' => 'Y'
                             },
                     '9' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'chpr-stk-laser-dis',
                              'Description' => 'This alarm indicates that due to \'rogue ONT testing\' an \'unranged ONT\' on the Channel Pair may have been DISABLED via OLT broadcast',
                              'Severity' => 'Min',
                              'Repair' => undef,
                              'Type' => 'Channel Pair Miscellaneous',
                              'CliName' => 'chpr-stk-laser-dis',
                              'Class' => 'Comm'
                            },
                     '13' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'An alien (non Channel Pair) ONT is detected on the Channel Pair. This alarm is used to notify the operator but doesn\'t affect the Channel Pair status. Index 2 not used.',
                               'Number' => 'chpr-alien-detect',
                               'Severity' => 'Maj',
                               'Repair' => 'This alarm indicates that there is at least one alien (non Channel Pair) ONU detected on the Channel Pair. Alien ONTs interrupt the ranging and re-ranging of other ONTs. Investigate the operating environment as soon as possible and disconnect these alien ONTs. The alarm clears when the alien ONT is disconnected and a next alien test does not detect an alien ONT anymore.',
                               'Type' => 'Channel Pair Miscellaneous',
                               'CliName' => 'chpr-alien-detect',
                               'Class' => 'Equ'
                             },
                     '15' => {
                               'Class' => 'Equ',
                               'CliName' => 'chpr-deact-lowtca',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'Check the reason that the ONUs under the channel pair are deactivated.',
                               'Severity' => 'Warn',
                               'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the low threshold. Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number, % is the percent).',
                               'Number' => 'chpr-deact-lowtca',
                               'ServiceAffecting' => 'N'
                             },
                     '2' => {
                              'Number' => 'chpr-tx-fail',
                              'Description' => 'Transmitter Failure on OLT Port',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Equ',
                              'CliName' => 'chpr-tx-fail',
                              'Repair' => 'Check OLT laser',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Severity' => 'Crit'
                            },
                     '12' => {
                               'Class' => 'Equ',
                               'CliName' => 'chpr-alien-test',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'An alien (non Channel Pair) ONT discovery test is currently active. Wait for the test to complete or abort/stop the test. Once the test ends, check for CPALIENDETECTED alarm.',
                               'Severity' => 'Maj',
                               'Number' => 'chpr-alien-test',
                               'Description' => 'A diagnostic test is currently active on the Channel Pair to discover alien (non Channel Pair) ONTs. Index 2 not used.',
                               'ServiceAffecting' => 'N'
                             },
                     '1' => {
                              'Severity' => 'Crit',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'Restart the Channel Pair',
                              'CliName' => 'chpr-com-fail',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'chpr-com-fail',
                              'Description' => 'Channel Pair Communication Failure on OLT Port'
                            }
                   },
          '206' => {
                     '10' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'The temperature is lower than the configured alarm low threshold.',
                               'Number' => 'temp-low-alarm',
                               'Repair' => 'Check temperature and increase temperature',
                               'Type' => 'RSSI TCA',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'temp-low-alarm'
                             },
                     '20' => {
                               'Class' => 'Equ',
                               'CliName' => 'temp-low-warn',
                               'Repair' => 'Check temperature and increase temperature',
                               'Type' => 'RSSI TCA',
                               'Severity' => 'Warn',
                               'Number' => 'temp-low-warn',
                               'Description' => 'The temperature is lower than the configured warning low threshold.',
                               'ServiceAffecting' => 'N'
                             },
                     '14' => {
                               'Number' => 'rx-power-low-warn',
                               'Description' => 'The Rx optical power is lower than the configured warning low threshold.This alarm is used for NT/NTIO ports only.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Comm',
                               'CliName' => 'rx-power-low-warn',
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check Rx Optical signal power and increase signal level.',
                               'Severity' => 'Warn'
                             },
                     '5' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'tx-biascur-high-alarm',
                              'Description' => 'The Tx bias Current is higher than the configured alarm high threshold.',
                              'Severity' => 'Maj',
                              'Type' => 'RSSI TCA',
                              'Repair' => 'Check Tx bias and decrease Bias',
                              'CliName' => 'tx-biascur-high-alarm',
                              'Class' => 'Equ'
                            },
                     '17' => {
                               'CliName' => 'volt-high-warn',
                               'Class' => 'Equ',
                               'Severity' => 'Warn',
                               'Repair' => 'Check voltage and decrease voltage',
                               'Type' => 'RSSI TCA',
                               'Number' => 'volt-high-warn',
                               'Description' => 'The voltage is higher than the configured warning high threshold.',
                               'ServiceAffecting' => 'N'
                             },
                     '8' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'volt-low-alarm',
                              'Description' => 'The voltage is lower than the configured alarm low threshold.',
                              'Severity' => 'Maj',
                              'Type' => 'RSSI TCA',
                              'Repair' => 'Check voltage and increase voltage',
                              'CliName' => 'volt-low-alarm',
                              'Class' => 'Equ'
                            },
                     '6' => {
                              'Description' => 'The Tx bias Current is lower than the configured alarm low threshold.',
                              'Number' => 'tx-biascur-low-alarm',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'tx-biascur-low-alarm',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Check Tx bias and increase Bias',
                              'Type' => 'RSSI TCA'
                            },
                     '4' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Check Rx Optical signal power and increase signal level.',
                              'Type' => 'RSSI TCA',
                              'CliName' => 'rx-power-low-alarm',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The Rx optical power is lower than the configured alarm low threshold This alarm is used for NT/NTIO ports only.',
                              'Number' => 'rx-power-low-alarm'
                            },
                     '7' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Check voltage and decrease voltage',
                              'Type' => 'RSSI TCA',
                              'CliName' => 'volt-high-alarm',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The voltage is higher than the configured alarm high threshold.',
                              'Number' => 'volt-high-alarm'
                            },
                     '3' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The Rx optical power is higher than the configured alarm high threshold.  This alarm is used for NT/NTIO ports only.',
                              'Number' => 'rx-power-high-alarm',
                              'Severity' => 'Maj',
                              'Repair' => 'Check Rx Optical signal power and decrease signal level.',
                              'Type' => 'RSSI TCA',
                              'CliName' => 'rx-power-high-alarm',
                              'Class' => 'Comm'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'tx-power-high-alarm',
                              'Description' => 'The Tx optical power is higher than the configured alarm high threshold.',
                              'Repair' => 'Check Tx power and decrease singal level',
                              'Type' => 'RSSI TCA',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'tx-power-high-alarm'
                            },
                     '12' => {
                               'Number' => 'tx-power-low-warn',
                               'Description' => 'The Tx optical power is lower than the configured warning low threshold.',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'tx-power-low-warn',
                               'Class' => 'Comm',
                               'Severity' => 'Warn',
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check Tx power and increase signal level'
                             },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'tx-power-low-alarm',
                              'Description' => 'The Tx optical power is lower than the configured alarm low threshold.',
                              'Type' => 'RSSI TCA',
                              'Repair' => 'Check Tx power and increase signal level',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'tx-power-low-alarm'
                            },
                     '19' => {
                               'CliName' => 'temp-high-warn',
                               'Class' => 'Equ',
                               'Severity' => 'Warn',
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check temperature and decrease temperature',
                               'Number' => 'temp-high-warn',
                               'Description' => 'The temperature is higher than the configured warning high threshold.',
                               'ServiceAffecting' => 'N'
                             },
                     '15' => {
                               'Description' => 'The Tx bias Current is higher than the configured warning high threshold.',
                               'Number' => 'tx-biascur-high-warn',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'tx-biascur-high-warn',
                               'Class' => 'Equ',
                               'Severity' => 'Warn',
                               'Repair' => 'Check Tx bias and decrease Bias',
                               'Type' => 'RSSI TCA'
                             },
                     '13' => {
                               'Severity' => 'Warn',
                               'Repair' => 'Check Rx Optical signal power and decrease signal level.',
                               'Type' => 'RSSI TCA',
                               'CliName' => 'rx-power-high-warn',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'The Rx optical power is higher than the configured warning high threshold.This alarm is used for NT/NTIO  ports only.',
                               'Number' => 'rx-power-high-warn'
                             },
                     '9' => {
                              'CliName' => 'temp-high-alarm',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Check temperature and decrease temperature',
                              'Type' => 'RSSI TCA',
                              'Number' => 'temp-high-alarm',
                              'Description' => 'The temperature is higher than the configured alarm high threshold.',
                              'ServiceAffecting' => 'Y'
                            },
                     '18' => {
                               'CliName' => 'volt-low-warn',
                               'Class' => 'Equ',
                               'Severity' => 'Warn',
                               'Repair' => 'Check voltage and increase voltage',
                               'Type' => 'RSSI TCA',
                               'Number' => 'volt-low-warn',
                               'Description' => 'The voltage is lower than the configured warning low threshold.',
                               'ServiceAffecting' => 'N'
                             },
                     '16' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'tx-biascur-low-warn',
                               'Description' => 'The Tx bias Current is lower than the configured warning low threshold.',
                               'Repair' => 'Check Tx bias and increase Bias',
                               'Type' => 'RSSI TCA',
                               'Severity' => 'Warn',
                               'Class' => 'Equ',
                               'CliName' => 'tx-biascur-low-warn'
                             },
                     '11' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'tx-power-high-warn',
                               'Description' => 'The Tx optical power is higher than the configured warning high threshold.',
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check Tx power and decrease singal level',
                               'Severity' => 'Warn',
                               'Class' => 'Comm',
                               'CliName' => 'tx-power-high-warn'
                             }
                   },
          '84' => {
                    '20' => {
                              'Severity' => 'Maj',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Check the firmware version in the alarm. Restart the first LT plugged in the expansion shelf.',
                              'CliName' => 'ctrl-dnld-failure',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The downloading of the software image to the controller card failed. Additional Info contains: current running Firmware Version of the Controller Card.',
                              'Number' => 'ctrl-dnld-failure'
                            },
                    '30' => {
                              'Severity' => 'Maj',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'No special repair action required. It is an indication that melt board has gone for reset, the alarm will be cleared when it completes its intialisation.',
                              'CliName' => 'melt-board-reset',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'melt-board-reset',
                              'Description' => 'MELT board reset alarm will be triggered when a MELT board goes for a reset and the alarm is cleared as soon as the MELT board got initialized successfully.'
                            },
                    '3' => {
                             'Description' => 'Applicable to REM only (note that this alarm is not applicable to the XD-REM): REM DC B voltage low Alarm. No impact on functionality; DC A takes over.',
                             'Number' => 'plugin-dc-b',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'plugin-dc-b',
                             'Class' => 'Equ',
                             'Severity' => 'Maj',
                             'Repair' => 'Check cabling, fuse.',
                             'Type' => 'PlugInUnit2'
                           },
                    '21' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'board-hw-issue',
                              'Description' => 'MELT Self Diagnostic test fails, one or more SLIC is not-operational. MELT SLIC test service is impacted due to a MELT HW issue even though the board can startup and other services could be provided successful. See repair actions.',
                              'Severity' => 'Maj',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'There is a hardware issue with the board. Check the ltHwStatusTable. If this table indicates there is a problem with one of the SLIC components used for the MELT functionality, then one knows that this MELT functionality is affected for the set of lines served by this SLIC component. Other services for these lines are not affected. The repair action is to replace the board. If this data does not reveal errors then there is another hardware issue and the service impact is not defined. Then the repair action is to replace the board.',
                              'CliName' => 'board-hw-issue',
                              'Class' => 'Equ'
                            },
                    '6' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'LT report NTR loss event when the NTR signal is not available. NTR-A loss will be reported even if NT A are not inserted on system.',
                             'Number' => 'ntr-a-loss',
                             'Repair' => 'Check NTA NTR status.',
                             'Type' => 'PlugInUnit2',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'ntr-a-loss'
                           },
                    '17' => {
                              'Number' => 'fibre-conn-mismatch',
                              'Description' => 'The detected FD-REM CTRL card serial number doesn\'t match the configured value. Note: alarm is only supported for certain customers (based on the operator id).',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'fibre-conn-mismatch',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the physical connection of the FD-REM. Check the configuration of the CTRL card identification of the FD-REM.',
                              'Type' => 'PlugInUnit2'
                            },
                    '5' => {
                             'Number' => 'apsf-alarm',
                             'Description' => 'Applique power supply malfunction. If applicable, relays are no longer configurable and are switched to the hardware default position.',
                             'ServiceAffecting' => 'Y',
                             'CliName' => 'apsf-alarm',
                             'Class' => 'Equ',
                             'Severity' => 'Crit',
                             'Repair' => 'Check applique power supply.',
                             'Type' => 'PlugInUnit2'
                           },
                    '7' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ntr-b-loss',
                             'Description' => 'LT report NTR loss event when the NTR signal is not available. NTR-B loss will be reported even if NT B are not inserted on system.',
                             'Severity' => 'Maj',
                             'Type' => 'PlugInUnit2',
                             'Repair' => 'Check NTB NTR status.',
                             'CliName' => 'ntr-b-loss',
                             'Class' => 'Equ'
                           },
                    '4' => {
                             'Repair' => 'Check cabling, fuse, convertor, temperature, on/off-switch at REM or cabinet level.',
                             'Type' => 'PlugInUnit2',
                             'Severity' => 'Crit',
                             'Class' => 'Equ',
                             'CliName' => 'plugin-dg',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Applicable to REM only (note that this alarm is not applicable to the XD-REM): Dying Gasp, going out of service because of power shutdown (reason can be power failure, mains switch-off, excessive overtemperature).',
                             'Number' => 'plugin-dg'
                           },
                    '25' => {
                              'Severity' => 'Crit',
                              'Repair' => 'Replace the failing fan units.',
                              'Type' => 'PlugInUnit2',
                              'CliName' => 'multi-fan-fail',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when multiple fan units in the fan tray are failing. The alarm is cleared as soon as the fan tray is replaced with working fan units.',
                              'Number' => 'multi-fan-fail'
                            },
                    '2' => {
                             'CliName' => 'plugin-dc-a',
                             'Class' => 'Equ',
                             'Severity' => 'Maj',
                             'Type' => 'PlugInUnit2',
                             'Repair' => 'Check cabling, fuse.',
                             'Description' => 'Applicable to REM only (note that this alarm is not applicable to the XD-REM): REM DC A voltage low Alarm. No impact on functionality; DC B takes over.',
                             'Number' => 'plugin-dc-a',
                             'ServiceAffecting' => 'N'
                           },
                    '12' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'There is no free MAC entry in the MAC table on the LT board.',
                              'Number' => 'mac-entry-nofree',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'No special repair action. Only notification of no more free MAC entry in MAC table on LT board.',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'mac-entry-nofree'
                            },
                    '1' => {
                             'Severity' => 'Maj',
                             'Type' => 'PlugInUnit2',
                             'Repair' => 'Check REM fan.',
                             'CliName' => 'pluginfan',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'N',
                             'Number' => 'pluginfan',
                             'Description' => 'Applicable to REM only : REM Fan Power Alarm.'
                           },
                    '19' => {
                              'Number' => 'eqpt-cap-mismatch',
                              'Description' => 'HighCap key is enabled. NT and LT are both HighCap capable but at least one piece of equipment between NT and LT is not HighCap capable. The equipment between NT and LT may include NTIO, host SFP, remote SFP and CTRL board (on FD-REM). Index1 = eqptSlotId of the LT.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'eqpt-cap-mismatch',
                              'Repair' => 'Check the speed capability of NTIO, host SFP, remote SFP and CTRL board (on FD-REM).',
                              'Type' => 'PlugInUnit2',
                              'Severity' => 'Min'
                            },
                    '18' => {
                              'Description' => 'The actual link speed is not in line with the end-to-end link capability between NT and remote LT. The end-to-end link capability takes into account the speed capability of equipment between (and including) NT and LT (i.e. speed capability of NT, NTIO, host SFP, remote SFP, CTRL board, Hi-Cap License and LT). Index1 = eqptSlotId of the LT.',
                              'Number' => 'link-cap-mismatch',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'link-cap-mismatch',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Check for faulty fiber link, NTIO, host SFP, remote SFP and CTRL board (on FD-REM).'
                            },
                    '26' => {
                              'CliName' => 'fan-tray-missing',
                              'Class' => 'Equ',
                              'Severity' => 'Crit',
                              'Repair' => 'Reinsert the fan tray.',
                              'Type' => 'PlugInUnit2',
                              'Description' => 'The alarm is raised when the fan tray is plugged out. The alarm is cleared as soon as the fan tray is reinserted.',
                              'Number' => 'fan-tray-missing',
                              'ServiceAffecting' => 'Y'
                            },
                    '11' => {
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Check xVPS configuration with respect to database (last database changes may be lost).',
                              'Severity' => 'Crit',
                              'Class' => 'Equ',
                              'CliName' => 'xvps-conf-loss',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Notification alarm raised by the NT in order to inform the operator that the xVPS configuration saved on NT differs from the actual xVPS configuration, t.i. the last changes onto xVPS database in between two configuration save actions are lost due to NT and/or xVPS reset. Index1 = lowest equipSlotId of the xVPS pair.',
                              'Number' => 'xvps-conf-loss'
                            },
                    '24' => {
                              'Severity' => 'Maj',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Replace the failing fan unit.',
                              'CliName' => 'single-fan-fail',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'single-fan-fail',
                              'Description' => 'The alarm is raised when one of the fan unit fails in the fan tray. The alarm is cleared as soon as the fan tray is replaced with working fan unit.'
                            },
                    '29' => {
                              'CliName' => 'mgnt-type-mismatch',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Unplan the LT, plan with legacy profile to roll back or retry the action and plan LT with ncy-managed-board profile.',
                              'Number' => 'mgnt-type-mismatch',
                              'Description' => 'Alarm is raised when LT Fails to come up with the NCY software after planning the board with ncy-managed-board profile. Alarm is cleared after successful activation of LT with NCY software or after unplanning the LT.',
                              'ServiceAffecting' => 'N'
                            }
                  },
          '166' => {
                     '28' => {
                               'Severity' => 'Min',
                               'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server.  A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server.  Note: If the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised.  To troubleshoot, 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.',
                               'Type' => 'SOHO ONT General',
                               'CliName' => 'soho-gen-omci-fail',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                               'Number' => 'soho-gen-omci-fail'
                             },
                     '30' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'soho-gen-opt-sig-high',
                               'Description' => 'Received Optical signal level is too LOW.',
                               'Type' => 'SOHO ONT General',
                               'Repair' => 'Check Received Optical signal and increase signal level.',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'soho-gen-opt-sig-high'
                             },
                     '5' => {
                              'Number' => 'soho-gen-bat-low',
                              'Description' => 'Battery charge is low',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'soho-gen-bat-low',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'If power is present, determine why battery wont charge, or why its low.'
                            },
                     '8' => {
                              'Description' => 'Download of software to ONT has failed',
                              'Number' => 'soho-gen-sw-dnload-f',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'soho-gen-sw-dnload-f',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Type' => 'SOHO ONT General',
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.'
                            },
                     '17' => {
                               'Type' => 'SOHO ONT General',
                               'Repair' => 'Correct the ONT configuration for the uptream rate.',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'soho-gen-us-rate-mis',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'ONT Mismatch detected between actual and planned upstream rate.',
                               'Number' => 'soho-gen-us-rate-mis'
                             },
                     '6' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Battery is provisioned and present, but cannot recharge',
                              'Number' => 'soho-gen-bat-fail',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'Customer needs to replace.',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'soho-gen-bat-fail'
                            },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'soho-gen-bat-missing',
                              'Description' => 'Battery is provisioned for ONT, but is missing',
                              'Severity' => 'Min',
                              'Repair' => 'Change provisioning or determine why battery is missing.',
                              'Type' => 'SOHO ONT General',
                              'CliName' => 'soho-gen-bat-missing',
                              'Class' => 'Equ'
                            },
                     '3' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Loss of external AC power to the ONT',
                              'Number' => 'soho-gen-ac-pwr-fail',
                              'Severity' => 'Min',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'Wait for or repair AC power to ONT.',
                              'CliName' => 'soho-gen-ac-pwr-fail',
                              'Class' => 'Env'
                            },
                     '1' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Attempt to restart the ONT.',
                              'Type' => 'SOHO ONT General',
                              'CliName' => 'soho-gen-omci-fail',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications)',
                              'Number' => 'soho-gen-omci-fail'
                            },
                     '2' => {
                              'Severity' => 'Maj',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'Command another ONT self-test.  If Pass, OK. If Fail, implement creative diagnostics.',
                              'CliName' => 'soho-gen-eqpt-selftest',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'ONT has failed a self-test (either autonomous or operator commanded)',
                              'Number' => 'soho-gen-eqpt-selftest'
                            },
                     '12' => {
                               'Class' => 'Equ',
                               'CliName' => 'soho-gen-eqpt-vers-mis',
                               'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or  2. Change the physical ONT so that the reported Version ID will match the provisioned Version ID.',
                               'Type' => 'SOHO ONT General',
                               'Severity' => 'Maj',
                               'Number' => 'soho-gen-eqpt-vers-mis',
                               'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT',
                               'ServiceAffecting' => 'Y'
                             },
                     '23' => {
                               'CliName' => 'soho-gen-tune-fail',
                               'Class' => 'Equ',
                               'Severity' => 'Maj',
                               'Repair' => 'Provisioned attributes failed to be provisioned in ONT.  Check ONTs supported features. Delete the ONT and reprovision.',
                               'Type' => 'SOHO ONT General',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes',
                               'Number' => 'soho-gen-tune-fail',
                               'ServiceAffecting' => 'Y'
                             },
                     '31' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting',
                               'Number' => 'soho-gen-opt-sig-low',
                               'Severity' => 'Min',
                               'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT.  Check supported capabilites of ONT and deprovision unsupported features.',
                               'Type' => 'SOHO ONT General',
                               'CliName' => 'soho-gen-opt-sig-low',
                               'Class' => 'Equ'
                             },
                     '29' => {
                               'Class' => 'Comm',
                               'CliName' => 'soho-gen-nw-time-err',
                               'Repair' => 'Check ReceivedOptical signal and decrease signal level.',
                               'Type' => 'SOHO ONT General',
                               'Severity' => 'Maj',
                               'Description' => 'Received Optical signal level is too HIGH.',
                               'Number' => 'soho-gen-nw-time-err',
                               'ServiceAffecting' => 'Y'
                             },
                     '9' => {
                              'CliName' => 'soho-gen-sw-act-fail',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Type' => 'SOHO ONT General',
                              'Description' => 'ONT failed to activate the passive image designated by the OLT.',
                              'Number' => 'soho-gen-sw-act-fail',
                              'ServiceAffecting' => 'Y'
                            },
                     '16' => {
                               'CliName' => 'soho-gen-sw-vers-mis',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.',
                               'Type' => 'SOHO ONT General',
                               'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                               'Number' => 'soho-gen-sw-vers-mis',
                               'ServiceAffecting' => 'N'
                             },
                     '11' => {
                               'Class' => 'Equ',
                               'CliName' => 'soho-gen-sw-dnload-p',
                               'Type' => 'SOHO ONT General',
                               'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                               'Severity' => 'Min',
                               'Number' => 'soho-gen-sw-dnload-p',
                               'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                               'ServiceAffecting' => 'N'
                             }
                   },
          '41' => {
                    '29' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-gen-opt-sig-high',
                              'Repair' => 'Check Received Optical signal and decrease signal level.',
                              'Type' => 'ONT General',
                              'Severity' => 'Maj',
                              'Number' => 'ont-gen-opt-sig-high',
                              'Description' => 'Received Optical signal level is too HIGH.',
                              'ServiceAffecting' => 'Y'
                            },
                    '24' => {
                              'Description' => 'MDU Environmental Alarm #1.',
                              'Number' => 'ont-gen-mdu-env1',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Env',
                              'CliName' => 'ont-gen-mdu-env1',
                              'Repair' => 'Check external equipment connected to MDU Alarm Input #1.',
                              'Type' => 'ONT General',
                              'Severity' => 'Ind'
                            },
                    '31' => {
                              'Description' => 'ONT failed to be provisioned. Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting.',
                              'Number' => 'ont-gen-eqpt-prov-nsa',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-eqpt-prov-nsa',
                              'Type' => 'ONT General',
                              'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT. Check supported capabilites of ONT and deprovision unsupported features.',
                              'Severity' => 'Min'
                            },
                    '11' => {
                              'Number' => 'ont-gen-sw-dnload-p',
                              'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-sw-dnload-p',
                              'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                              'Type' => 'ONT General',
                              'Severity' => 'Min'
                            },
                    '26' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'ont-gen-mdu-env3',
                              'Description' => 'MDU Environmental Alarm #3.',
                              'Severity' => 'Ind',
                              'Type' => 'ONT General',
                              'Repair' => 'Check external equipment connected to MDU Alarm Input #3.',
                              'CliName' => 'ont-gen-mdu-env3',
                              'Class' => 'Env'
                            },
                    '9' => {
                             'Class' => 'Equ',
                             'CliName' => 'ont-gen-sw-act-fail',
                             'Type' => 'ONT General',
                             'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                             'Severity' => 'Maj',
                             'Description' => 'ONT failed to activate the passive image designated by the OLT.',
                             'Number' => 'ont-gen-sw-act-fail',
                             'ServiceAffecting' => 'Y'
                           },
                    '16' => {
                              'Severity' => 'Min',
                              'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. make the Planned version equal Active version via operator update.',
                              'Type' => 'ONT General',
                              'CliName' => 'ont-gen-sw-vers-mis',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                              'Number' => 'ont-gen-sw-vers-mis'
                            },
                    '1' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications).',
                             'Number' => 'ont-gen-omci-fail',
                             'Type' => 'ONT General',
                             'Repair' => '1. Attempt to restart the ONT.',
                             'Severity' => 'Maj',
                             'Class' => 'Comm',
                             'CliName' => 'ont-gen-omci-fail'
                           },
                    '2' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-gen-eqpt-selftest',
                             'Description' => 'ONT has failed a self-test (either autonomous or operator commanded).',
                             'Severity' => 'Maj',
                             'Repair' => 'Command another ONT self-test. If Pass, OK. If Fail, implement creative diagnostics.',
                             'Type' => 'ONT General',
                             'CliName' => 'ont-gen-eqpt-selftest',
                             'Class' => 'Equ'
                           },
                    '23' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'ONT failed to be provisioned. Mismatch between ONT Equipment and ONT provisioning attributes.',
                              'Number' => 'ont-gen-eqpt-prov-sa',
                              'Repair' => 'Provisioned attributes failed to be provisioned in ONT. Check ONTs supported features. Delete the ONT and reprovision.',
                              'Type' => 'ONT General',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'ont-gen-eqpt-prov-sa'
                            },
                    '12' => {
                              'CliName' => 'ont-gen-eqpt-vers-mis',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or 2. change the physical ONT so that the reported Version ID will match the provisioned Version ID.',
                              'Type' => 'ONT General',
                              'Number' => 'ont-gen-eqpt-vers-mis',
                              'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT.',
                              'ServiceAffecting' => 'Y'
                            },
                    '25' => {
                              'Description' => 'MDU Environmental Alarm #2.',
                              'Number' => 'ont-gen-mdu-env2',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Env',
                              'CliName' => 'ont-gen-mdu-env2',
                              'Repair' => 'Check external equipment connected to MDU Alarm Input #2.',
                              'Type' => 'ONT General',
                              'Severity' => 'Ind'
                            },
                    '4' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'ont-gen-bat-missing',
                             'Description' => 'Battery is provisioned for ONT, but is missing.',
                             'Severity' => 'Min',
                             'Type' => 'ONT General',
                             'Repair' => 'Change provisioning or determine why battery is missing.',
                             'CliName' => 'ont-gen-bat-missing',
                             'Class' => 'Equ'
                           },
                    '7' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Unauthorized access to ONT(MDU). Door or box is open.',
                             'Number' => 'ont-gen-phys-intrusion',
                             'Severity' => 'Maj',
                             'Repair' => 'Investigate ONT for possible illegal physical access to ONT (MDU).',
                             'Type' => 'ONT General',
                             'CliName' => 'ont-gen-phys-intrusion',
                             'Class' => 'Comm'
                           },
                    '5' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'ont-gen-bat-low',
                             'Description' => 'Battery charge is low.',
                             'Severity' => 'Min',
                             'Type' => 'ONT General',
                             'Repair' => 'If power is present, determine why battery won\'t charge, or why its low.',
                             'CliName' => 'ont-gen-bat-low',
                             'Class' => 'Equ'
                           },
                    '8' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Download of software to ONT has failed.',
                             'Number' => 'ont-gen-sw-dnload-f',
                             'Type' => 'ONT General',
                             'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                             'Severity' => 'Min',
                             'Class' => 'Equ',
                             'CliName' => 'ont-gen-sw-dnload-f'
                           },
                    '17' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-gen-us-rate-mis',
                              'Description' => 'ONT Mismatch detected between actual and planned upstream rate.',
                              'Severity' => 'Maj',
                              'Repair' => 'Correct the ONT configuration for the uptream rate.',
                              'Type' => 'ONT General',
                              'CliName' => 'ont-gen-us-rate-mis',
                              'Class' => 'Equ'
                            },
                    '6' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'ont-gen-bat-fail',
                             'Description' => 'Battery is provisioned and present, but cannot recharge.',
                             'Severity' => 'Min',
                             'Type' => 'ONT General',
                             'Repair' => 'Customer needs to replace.',
                             'CliName' => 'ont-gen-bat-fail',
                             'Class' => 'Equ'
                           },
                    '3' => {
                             'CliName' => 'ont-gen-ac-pwr-fail',
                             'Class' => 'Env',
                             'Severity' => 'Min',
                             'Type' => 'ONT General',
                             'Repair' => 'Wait for or repair AC power to ONT.',
                             'Description' => 'Loss of external AC power to the ONT.',
                             'Number' => 'ont-gen-ac-pwr-fail',
                             'ServiceAffecting' => 'N'
                           },
                    '28' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                              'Number' => 'ont-gen-nw-time-err',
                              'Severity' => 'Min',
                              'Type' => 'ONT General',
                              'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server. A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server. Note: if the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised. To troubleshoot. 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.',
                              'CliName' => 'ont-gen-nw-time-err',
                              'Class' => 'Comm'
                            },
                    '30' => {
                              'Severity' => 'Maj',
                              'Type' => 'ONT General',
                              'Repair' => 'Check Received Optical signal and increase signal level.',
                              'CliName' => 'ont-gen-opt-sig-low',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Received Optical signal level is too LOW.',
                              'Number' => 'ont-gen-opt-sig-low'
                            }
                  },
          '94' => {
                    '3' => {
                             'Description' => 'The alarm is raised when downstream traffic rate exceed the configured threshold in one interval. The alarm is cleared when the downstream traffic rate go below the configured threshold in another interval.',
                             'Number' => 'olt-pon-down-bw-tca',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Comm',
                             'CliName' => 'olt-pon-down-bw-tca',
                             'Type' => 'OLT PON TC TCA',
                             'Repair' => '1. Check ONT downstream bandwidth configurations. 2. Reassign some subscribers to other PON ports.',
                             'Severity' => 'Maj'
                           },
                    '2' => {
                             'Class' => 'Comm',
                             'CliName' => 'olt-pon-up-bw-tca',
                             'Repair' => '1 Check ONT upstream bandwidth configurations. 2 Reassign some subscribers to other PON ports.',
                             'Type' => 'OLT PON TC TCA',
                             'Severity' => 'Maj',
                             'Number' => 'olt-pon-up-bw-tca',
                             'Description' => 'The alarm is raised when upstream traffic rate exceed the configured threshold in one interval. The alarm is cleared when the upstream traffic rate go below the configured threshold in another interval.',
                             'ServiceAffecting' => 'Y'
                           },
                    '1' => {
                             'Severity' => 'Warn',
                             'Type' => 'OLT PON TC TCA',
                             'Repair' => '1. Check Receive PON signal at OLT. 2. Check Transmit PON signal at ONT. 3. Check ONT for ONT TC ERRFRAGS and isolate at ONT level if ONT counts exist. 4. Reset LT. 5. Replace associated LT at OLT if PM counts persist.',
                             'CliName' => 'olt-pon-tc-err-frag-tc',
                             'Class' => 'QOS',
                             'ServiceAffecting' => 'N',
                             'Description' => 'OLT Near End (receive at OLT) number of a PON\'s unforwarded GEM Fragments due to Header Errors or Unavailable Resources Threshold Crossing Alert.',
                             'Number' => 'olt-pon-tc-err-frag-tc'
                           }
                  },
          '248' => {
                     '3' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Check whether standy slot is busy or blocked.',
                              'Type' => 'LAG',
                              'CliName' => 'la-switch-fail',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'la-switch-fail',
                              'Description' => 'There is a problem in switching over. Standby slot did not respond the switchover request from active slot.'
                            },
                     '2' => {
                              'Severity' => 'Maj',
                              'Type' => 'LAG',
                              'Repair' => 'Check link of eth ports on standby slot.',
                              'CliName' => 'la-standby-na',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The number of operational link is lower than or equal to the threshold of cross-lt LAG.',
                              'Number' => 'la-standby-na'
                            },
                     '1' => {
                              'CliName' => 'la-down',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'LAG',
                              'Repair' => 'Check LAG configuration or link of eth ports in the LAG.',
                              'Number' => 'la-down',
                              'Description' => 'The LAG is operationally down.',
                              'ServiceAffecting' => 'Y'
                            },
                     '4' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'la-degrade',
                              'Description' => 'The number of active ports is less than the MIN(number of configured member ports on the active LT, maximum active port number). There is more than one port in the LAG and at least one port is admin up.',
                              'Type' => 'LAG',
                              'Repair' => 'Check the LAG configuration or the number of active ports in the LAG.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'la-degrade'
                            }
                   },
          '60' => {
                    '3' => {
                             'Class' => 'Equ',
                             'CliName' => 'ont-sbscr-lim-removal',
                             'Repair' => '1. Install Missing ONT card. 2. Or deprovision ONT card and services if no longer supported.',
                             'Type' => 'ONT Subscriber Card',
                             'Severity' => 'Maj',
                             'Description' => 'ONT Card removed without being deprovisioned. (Improper Removal). (Non-integrated).',
                             'Number' => 'ont-sbscr-lim-removal',
                             'ServiceAffecting' => 'Y'
                           },
                    '2' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-sbscr-lim-type-mis',
                             'Description' => 'Plug-In ONT Card is wrong type. (Non-integrated and integrated).',
                             'Type' => 'ONT Subscriber Card',
                             'Repair' => 'Install correct type ONT card.',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'ont-sbscr-lim-type-mis'
                           },
                    '6' => {
                             'Repair' => 'The provisioned card was rejected by the ONT during OMCI configuration requests. Restart ONT to see if problem persists or delete unsupported card.',
                             'Type' => 'ONT Subscriber Card',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'ont-sbscr-lim-svc-mis',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the provisioned ONU card.',
                             'Number' => 'ont-sbscr-lim-svc-mis'
                           },
                    '1' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Provisioned ONT Card Missing. (Non-integrated).',
                             'Number' => 'ont-sbscr-lim-missing',
                             'Repair' => '1. Install Missing ONT card. 2. Or deprovision ONT card and services if no longer supported.',
                             'Type' => 'ONT Subscriber Card',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'ont-sbscr-lim-missing'
                           },
                    '4' => {
                             'CliName' => 'ont-sbscr-lim-fail',
                             'Class' => 'Equ',
                             'Severity' => 'Maj',
                             'Repair' => 'Replace Failed ONT card.',
                             'Type' => 'ONT Subscriber Card',
                             'Description' => 'ONT Card failure detected or failed self test. (Non-integrated).',
                             'Number' => 'ont-sbscr-lim-fail',
                             'ServiceAffecting' => 'Y'
                           },
                    '7' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'The actual number of ports of a plug-in ONT Card is different then the planned number of ports. (Non-integrated and integrated).',
                             'Number' => 'ont-sbscr-lim-port-mis',
                             'Type' => 'ONT Subscriber Card',
                             'Repair' => '1. Install ONT card with correct number of ports. 2. Reprovision the ONT card with the correct number of ports.',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'ont-sbscr-lim-port-mis'
                           }
                  },
          '130' => {
                     '10' => {
                               'CliName' => 'bat-b-fail',
                               'Class' => 'Equ',
                               'Severity' => 'Maj',
                               'Repair' => '-',
                               'Type' => 'EquipHolder_2',
                               'Description' => 'Applicable to FX only : power source BAT-B not available alarm. No impact on functionality, BAT-A takes over.',
                               'Number' => 'bat-b-fail',
                               'ServiceAffecting' => 'N'
                             },
                     '20' => {
                               'CliName' => 'water-seepage-in-box',
                               'Class' => 'Equ',
                               'Severity' => 'Crit',
                               'Repair' => 'Check the environmental conditions of the box, if water has entered the box, consider replacing the box.',
                               'Type' => 'EquipHolder_2',
                               'Description' => 'Detecting water seepage i.e. water seeping/ingressing into the box.',
                               'Number' => 'water-seepage-in-box',
                               'ServiceAffecting' => 'N'
                             },
                     '8' => {
                              'Class' => 'Equ',
                              'CliName' => 'bat-low',
                              'Type' => 'EquipHolder_2',
                              'Repair' => 'Charge the battery unit.',
                              'Severity' => 'Maj',
                              'Number' => 'bat-low',
                              'Description' => 'Applicable for AC module of 7362 ISAM DF/SF. Battery charge is low.',
                              'ServiceAffecting' => 'Y'
                            },
                     '17' => {
                               'Class' => 'Equ',
                               'CliName' => 'dc-a-fail',
                               'Repair' => 'Check that the DC A power source, is sourcing power.',
                               'Type' => 'EquipHolder_2',
                               'Severity' => 'Maj',
                               'Description' => 'Applicable to 7360 ISAM SX-48V ANSI / 7363 ISAM MX. Local DC A power failure. 7363 ISAM MX : no impact on functionality, local DC B takes over (if installed). If 7363-MX is intentionally powered from a single DC power feed, then this alarm will be raised when DC A is missing. 7360 ISAM SX-48V ANSI : no impact on functionality, AC or NetworkPower takes over (if installed).',
                               'Number' => 'dc-a-fail',
                               'ServiceAffecting' => 'N'
                             },
                     '6' => {
                              'CliName' => 'bat-missing',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Connect battery unit.',
                              'Type' => 'EquipHolder_2',
                              'Number' => 'bat-missing',
                              'Description' => 'Applicable for AC module of 7362 ISAM DF/SF. Battery is provisioned for AC module, but is missing.',
                              'ServiceAffecting' => 'Y'
                            },
                     '7' => {
                              'Number' => 'bat-fail',
                              'Description' => 'Applicable for AC module of 7362 ISAM DF/SF. Battery is provisioned and present, but cannot recharge.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'bat-fail',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Replace the battery unit.',
                              'Type' => 'EquipHolder_2'
                            },
                     '3' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Replace the failed unit.',
                              'Type' => 'EquipHolder_2',
                              'CliName' => 'hw-fault',
                              'Class' => 'Env',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Monitoring circuits have detected a hardware fault internal to the unit. The fault cannot be repaired in the field (non-FRU section of unit).',
                              'Number' => 'hw-fault'
                            },
                     '21' => {
                               'Class' => 'Equ',
                               'CliName' => 'sealed-box-open',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Close the box asap, as to avoid permanent damage because of weather influence.',
                               'Severity' => 'Maj',
                               'Number' => 'sealed-box-open',
                               'Description' => 'The sealed box is open.',
                               'ServiceAffecting' => 'N'
                             },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'network-power-loss',
                              'Description' => 'Applicable for network-powered variant of the 7330 ISAM FTTN ANSI (+-190VDC RFT-V). One or both of the +- 190VDC power feeds is missing. The 7330 ISAM FTTN ANSI variant has a hold-up module that allows at least 2 seconds operation without power. Applied as EquipHolder, so Alarm is not cleared when unit resets. Also applicable for a few other boards.',
                              'Repair' => 'Check that both RFT-V power sources are sourcing power.',
                              'Type' => 'EquipHolder_2',
                              'Severity' => 'Maj',
                              'Class' => 'Env',
                              'CliName' => 'network-power-loss'
                            },
                     '23' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Applicable for DC module of 7362 ISAM DF/SF. When DC B power input voltage is lower than default low threshold or input voltage is higher than default high threshold, alarm is raised.',
                               'Number' => 'dc-b-vol-outrange',
                               'Severity' => 'Maj',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the input voltage of the concerned power unit.',
                               'CliName' => 'dc-b-vol-outrange',
                               'Class' => 'Equ'
                             },
                     '12' => {
                               'Description' => 'AC over-voltage or under-voltage.',
                               'Number' => 'ac-vol-out-range',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'ac-vol-out-range',
                               'Class' => 'Equ',
                               'Severity' => 'Maj',
                               'Repair' => 'Check AC supply.',
                               'Type' => 'EquipHolder_2'
                             },
                     '19' => {
                               'Description' => 'Inform the operator if the detected power mode is different from the planned power mode.',
                               'Number' => 'plan-power-mismatch',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'plan-power-mismatch',
                               'Repair' => 'Adapt the planned powerMode, or replace the power supply.',
                               'Type' => 'EquipHolder_2',
                               'Severity' => 'Min'
                             },
                     '25' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'inlet-temp-critical',
                               'Description' => 'This alarm will be raised, when the ambient inlet temperature exceeds 70C. Applicable for 7363 ISAM MX equipment.',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the FAN and check the dust filter of the FAN if any.',
                               'Severity' => 'Crit',
                               'Class' => 'Equ',
                               'CliName' => 'inlet-temp-critical'
                             },
                     '15' => {
                               'Number' => 'sem-ac-power-fail',
                               'Description' => 'Applicable to 7360 ISAM SX-48V ANSI / 7363 ISAM MX : AC variants of SEMS. For 7360 ISAM SX-48V ANSI / 7363 ISAM MX the AC power input has failed and the 7360 ISAM SX-48V ANSI / 7363 ISAM MX is running on hold-up power or local -48V power or Battery.',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Equ',
                               'CliName' => 'sem-ac-power-fail',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check that the AC power source is sourcing power.',
                               'Severity' => 'Crit'
                             },
                     '24' => {
                               'Class' => 'Equ',
                               'CliName' => 'inlet-temp-major',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the FAN and check the dust filter of the FAN if any.',
                               'Severity' => 'Maj',
                               'Number' => 'inlet-temp-major',
                               'Description' => 'This alarm will be raised, when the ambient inlet temperature exceeds 65C. Applicable for 7363 ISAM MX equipment.',
                               'ServiceAffecting' => 'N'
                             },
                     '22' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'dc-a-vol-outrange',
                               'Description' => 'Applicable for DC module of 7362 ISAM DF/SF. When DC A power input voltage is lower than default low threshold or input voltage is higher than default high threshold, alarm is raised.',
                               'Severity' => 'Maj',
                               'Repair' => 'Check the input voltage of the concerned power unit.',
                               'Type' => 'EquipHolder_2',
                               'CliName' => 'dc-a-vol-outrange',
                               'Class' => 'Equ'
                             },
                     '13' => {
                               'Description' => 'Applicable for network-powered variant of the 7330 ISAM FTTN ANSI / 7360 ISAM SX-48V ANSI (190VDC RFT-V). One of the 190VDC power feeds is missing or failing (power feed B). The 7330 ISAM FTTN ANSI / 7360 ISAM SX-48V ANSI variant has a hold-up module that allows at least 2 seconds operation without power. Applied as EquipHolder, so Alarm is not cleared when unit resets.',
                               'Number' => 'network-power-loss-b',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Env',
                               'CliName' => 'network-power-loss-b',
                               'Repair' => 'Check that both RFT-V power sources are sourcing power (chain B).',
                               'Type' => 'EquipHolder_2',
                               'Severity' => 'Maj'
                             },
                     '16' => {
                               'Repair' => 'Check that the RFT-V power source has correct voltage.',
                               'Type' => 'EquipHolder_2',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'sem-ups-fail',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'sem-ups-fail',
                               'Description' => 'Applicable to 7360 ISAM SX-48V ANSI/ 7363 ISAM MX. External power supply (190VDC RFT-V) voltage has fallen to a dangerously low level.'
                             },
                     '18' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Applicable to 7363 ISAM MX. Local DC B power failure. 7363 ISAM MX : no impact on functionality, local DC A takes over (if installed). If 7363-MX is intentionally powered from a single DC power feed, then this alarm will be raised when DC B is missing.',
                               'Number' => 'dc-b-fail',
                               'Repair' => 'Check that the DC B power source, is sourcing power.',
                               'Type' => 'EquipHolder_2',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'dc-b-fail'
                             },
                     '9' => {
                              'Severity' => 'Maj',
                              'Type' => 'EquipHolder_2',
                              'Repair' => '-',
                              'CliName' => 'bat-a-fail',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'bat-a-fail',
                              'Description' => 'Applicable to FX only : power source BAT-A not available Alarm. No impact on functionality, BAT-B takes over.'
                            },
                     '26' => {
                               'Description' => 'Alarm notifying all LTs are powered down/powered up due to swithover of power supply from main power to backup battery and vice-versa. Alarm raised when all LTs are powered down due to swithover of power supply from main power to backup battery. Alarm gets cleared, when all LTs are powered up after switchover of power supply from backup battery to main power. Applicable for 7363 MX equipment.',
                               'Number' => 'low-pwr-all-lt-down',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'low-pwr-all-lt-down',
                               'Class' => 'Equ',
                               'Severity' => 'Crit',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the power supply.'
                             }
                   },
          '188' => {
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-ip-host-mismatch',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned ONT IP host.',
                              'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned ONT IP host. Possible reasons are:         1.  The interface is not supported by the ONT.         2.  LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the IP HOST since not supported.',
                              'Type' => 'ONT IP HOST',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-ip-host-mismatch'
                            },
                     '2' => {
                              'Description' => 'The voice service profile attempted to access a network specific extensions file that is not available.',
                              'Number' => 'ont-ip-host-file',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-ip-host-file',
                              'Repair' => 'Check that network specific extensions file is available.',
                              'Type' => 'ONT IP HOST',
                              'Severity' => 'Min'
                            }
                   },
          '76' => {
                    '2' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Host downlink SFP Tx failure.',
                             'Number' => 'host-sfp-tx-fail',
                             'Severity' => 'Crit',
                             'Repair' => 'Check Host-side SFP module.',
                             'Type' => 'SFP',
                             'CliName' => 'host-sfp-tx-fail',
                             'Class' => 'Comm'
                           },
                    '12' => {
                              'Description' => 'Expansion shelf SFP Tx failure.',
                              'Number' => 'exp-sfp-tx-fail',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'exp-sfp-tx-fail',
                              'Repair' => 'Check the expansion-side SFP module.',
                              'Type' => 'SFP',
                              'Severity' => 'Crit'
                            },
                    '1' => {
                             'Description' => 'Host downlink SFP Loss Of Signal.',
                             'Number' => 'host-sfp-los',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Comm',
                             'CliName' => 'host-sfp-los',
                             'Repair' => 'Check physical line.',
                             'Type' => 'SFP',
                             'Severity' => 'Crit'
                           },
                    '15' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Expansion shelf SFP control failure.',
                              'Number' => 'exp-sfp-ctrl-fail',
                              'Severity' => 'Crit',
                              'Repair' => 'Check expansion-side module or I2C bus.',
                              'Type' => 'SFP',
                              'CliName' => 'exp-sfp-ctrl-fail',
                              'Class' => 'Comm'
                            },
                    '4' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Host downlink SFP does not have valid Nokia ID.',
                             'Number' => 'host-sfp-inv-id',
                             'Severity' => 'Crit',
                             'Type' => 'SFP',
                             'Repair' => 'Check Host-side SFP module ID.',
                             'CliName' => 'host-sfp-inv-id',
                             'Class' => 'Comm'
                           },
                    '7' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'The detected slot ID of the remote LT that is cabled to the Host-side SFP module does not match the assigned remote LT slot ID that is configured for the Host-side SFP module.',
                             'Number' => 'host-sfp-mismatch',
                             'Type' => 'SFP',
                             'Repair' => 'Check for cabling error or Host-side SFP assignment configuration error.',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'host-sfp-mismatch'
                           },
                    '13' => {
                              'Class' => 'Comm',
                              'CliName' => 'exp-sfp-not-prst',
                              'Repair' => 'Check expansion-side SFP presence.',
                              'Type' => 'SFP',
                              'Severity' => 'Crit',
                              'Number' => 'exp-sfp-not-prst',
                              'Description' => 'Expansion shelf SFP is not detected.',
                              'ServiceAffecting' => 'Y'
                            },
                    '17' => {
                              'Description' => 'Expansion shelf SFP2 Loss Of Signal (for FD REM).',
                              'Number' => 'exp-sfp-2-los',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'exp-sfp-2-los',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => 'Check physical line (is optical link from host to remote unit too highly attenuated, is SFP still OK in the host/remote, is optical cable properly connected).',
                              'Type' => 'SFP'
                            },
                    '8' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'The actual shelf type of the remote LT that is cabled to the Host-side SFP module does not match the planned shelf type of the assigned remote LT configured for the Host-side SFP module.',
                             'Number' => 'host-sfp-incompt',
                             'Severity' => 'Min',
                             'Repair' => 'Check for cabling error, shelf type planning error or assignment configuration error.',
                             'Type' => 'SFP',
                             'CliName' => 'host-sfp-incompt',
                             'Class' => 'Equ'
                           },
                    '6' => {
                             'CliName' => 'host-sfp-rmtlt',
                             'Class' => 'Equ',
                             'Severity' => 'Min',
                             'Repair' => 'Check for missing Host-side SFP assignment configuration or whether the remote LT is cabled to the wrong Host-side SFP module.',
                             'Type' => 'SFP',
                             'Description' => 'The Host-side SFP module is not assigned with any remote LT but a remote LT is detected to be cabled to it.',
                             'Number' => 'host-sfp-rmtlt',
                             'ServiceAffecting' => 'N'
                           },
                    '14' => {
                              'Number' => 'exp-sfp-inv-id',
                              'Description' => 'Expansion shelf SFP does not have valid Nokia ID.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'exp-sfp-inv-id',
                              'Type' => 'SFP',
                              'Repair' => 'Check expansion-side SFP module ID.',
                              'Severity' => 'Crit'
                            },
                    '5' => {
                             'Number' => 'host-sfp-ctrl-fail',
                             'Description' => 'Host downlink SFP control failure.',
                             'ServiceAffecting' => 'Y',
                             'CliName' => 'host-sfp-ctrl-fail',
                             'Class' => 'Comm',
                             'Severity' => 'Crit',
                             'Repair' => 'Check Host-side SFP module or I2C bus. If control of all host-side SFPs fails, check the GENC board.',
                             'Type' => 'SFP'
                           },
                    '11' => {
                              'Repair' => 'Check physical line.',
                              'Type' => 'SFP',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'exp-sfp-los',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'exp-sfp-los',
                              'Description' => 'Expansion shelf SFP Loss Of Signal.'
                            },
                    '16' => {
                              'Severity' => 'Crit',
                              'Type' => 'SFP',
                              'Repair' => 'Check physical line (is optical link from host to remote unit too highly attenuated, is SFP still OK in the host/remote, is optical cable properly connected).',
                              'CliName' => 'exp-sfp-1-los',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'exp-sfp-1-los',
                              'Description' => 'Expansion shelf SFP1 Loss Of Signal (for FD REM and FD SEM).'
                            },
                    '3' => {
                             'Class' => 'Comm',
                             'CliName' => 'host-sfp-not-prst',
                             'Repair' => 'Check Host-side SFP presence.',
                             'Type' => 'SFP',
                             'Severity' => 'Crit',
                             'Description' => 'Host downlink SFP is not detected.',
                             'Number' => 'host-sfp-not-prst',
                             'ServiceAffecting' => 'Y'
                           }
                  },
          '178' => {
                     '3' => {
                              'CliName' => 'ihub-ipv6-dup-pd-route',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB IPv6 ADDRESS',
                              'Repair' => 'In case the duplicate IPv6 address alarm occurs for - If same PD is allocated to two clients by DHCP server: check DHCP server since the PD allocation configured in DHCP server is wrong. - If a ONU is moved from one ISAM to another ISAM and the same PD is redistributed to first ISAM: ONU offline notification is not received in first ISAM. Manually clear the duplicate PD from CLI.',
                              'Number' => 'ihub-ipv6-dup-pd-route',
                              'Description' => 'The alarm is raised when a duplicate IPv6 prefix delegation route is detected for one of the System\'s interfaces. This may happen when a same PD is allocated to two clients by DHCP server or a ONU is moved from one ISAM to another ISAM and the same PD is redistributed to first ISAM.  The alarm is cleared when: - IGP route already Present. Now ONU offline notification received. - DHCP PD Lease timer expired. - Operator clears DHCP PD using CLI. Index 2 for this alarm: duplicate alarm index which is unique value across all alarms in the Alarm Type.  Additional Info contains: Prefix.',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'Severity' => 'Maj',
                              'Repair' => 'In case the duplicate IPv6 address alarm occurs for the LL@: shutdown the interface in order to trigger the System to initiate the DAD procedure once more [and hope for successful outcome] a configured IPv6@: operator can choose a different IPv6@ for the interface',
                              'Type' => 'IHUB IPv6 ADDRESS',
                              'CliName' => 'ihub-ipv6-dad-own',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when either: o a duplicate IPv6 address is detected for a Link Local assigned to one of the System\'s interfaces. The System has exhausted all attempts to generate a unique IPv6 link local address for the interface, all attempts were denied by the neighbor (user or node). This case will hardly ever occur. The IP interface will stay Operational Down. o a duplicate IPv6 address is detected for an operator configured IPv6@ At the point where the IPv6 address is determined to be duplicate, the operational state of that address is set to duplicate.  The alarm is cleared when the operator:  o requests to clear the alarm (manual clearing), o removes the configured IPv6@, o performs an IP interface shutdown,  o disabling Ipv6 on the interface,  o shuts down the vprn service. Index 2 for this alarm: IPv6 Address Index, unique value across all alarms in the Alarm Type Additional Info contains: vRtrIfName, duplicateIP@, MAC@  vRtrId, vRtrIfIndex Or vRtrIfName, duplicateIP@,vRtrId, vRtrIfIndex',
                              'Number' => 'ihub-ipv6-dad-own'
                            },
                     '2' => {
                              'Severity' => 'Min',
                              'Type' => 'IHUB IPv6 ADDRESS',
                              'Repair' => 'In case the duplicate IPv6 address alarm occurs for If duplicate @ is a link local address and also a duplicate MAC alarm is raised: same MAC is used at 2 ends If duplicate @ is a global address assigned via DHCP address: verify the configuration at the DHCP Server If duplicate @ is an address configured by operator and announced to the user via router advertisement: verify the configuration of the addresses for node and user If duplicate @ is an address that is already allocated to another user (case of local proxy ND): operator should verify the configuration of the addresses for the users',
                              'CliName' => 'ihub-ipv6-dad',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The alarm is raised when either: a. a neighbor (user or node) has initiated DAD and the tentative address is already in use by the System, for one of the System\'s interfaces; b. a user has initiated DAD for a global IP@ and ISAM detects that the tentative address is already in use by another user; this case can occur when local proxy ND is enabled for the IP interface. The alarm is cleared when the operator:  o requests to clear the alarm (manual clearing). Index 2 for this alarm: IPv6 Address Index, unique value across all alarms in the Alarm Type Additional Info contains: vRtrIfName, duplicateIP@, MAC@   vRtrId, vRtrIfIndex Or vRtrIfName, duplicateIP@,   vRtrId, vRtrIfIndex',
                              'Number' => 'ihub-ipv6-dad'
                            }
                   },
          '160' => {
                     '2' => {
                              'Number' => 'none',
                              'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit. Index2 = ifType',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'none',
                              'Repair' => 'Check why Rx power  from ONT at OLT side  is hign',
                              'Type' => 'OLT ONT TCA',
                              'Severity' => 'Maj'
                            },
                     '1' => {
                              'Number' => 'none',
                              'Description' => 'Receive power from ONTat OLT side is high than the sensor sensitivity upper limit. Index2 = ifType',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'none',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Check why Rx power  from ONT at OLT side  is low',
                              'Type' => 'OLT ONT TCA'
                            },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'recieve power from ONU at OLT sidel is too high. than warning thresholdIt happens when receive power is higher than the configured warning threshold for this ONT.',
                              'Number' => 'none',
                              'Severity' => 'Warn',
                              'Repair' => 'Check the Rx power  from ONT at OLT side',
                              'Type' => 'OLT ONT TCA',
                              'CliName' => 'none',
                              'Class' => 'Comm'
                            }
                   },
          '179' => {
                     '3' => {
                              'Class' => 'Comm',
                              'CliName' => 'li-out-of-res',
                              'Repair' => 'Lower the number of targets to be intercepted Decrement the number of used resources by -removing/simplifying filters attached to a target -making the target key more specific ( e.g use circuit-id , specify VRF) so less DHCP sessions ( I.e IP addresses ) to be intercepted',
                              'Type' => 'IHUB LI',
                              'Severity' => 'Maj',
                              'Description' => 'The alarm is raised from the moment the hardware is out of resources, i.e to intercept a user filter entries need to be installed for all DHCP session (attached to a given circuit-id or given remote-id)  or per configured static IP. The alarm is cleared when all targets under intercept and their associated flow filters can be installed in HW.  Next actions cause resources to be freed: By operator: 1. disabling lawful intercept session access 2. disabling the mediation device 3. disabling all sessions 4. removing a specific target 5. disabling a specific target 6. modifying a target key ( i.e add vlan ) 7. modifying a filter attached to a target.( i.e less specific) 8. removing a filter attached to a target. By system: 1. DHCP lease timeout 2. Target refersh timer timeout By target: Sending DHCP release',
                              'Number' => 'li-out-of-res',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'Class' => 'Comm',
                              'CliName' => 'li-traffic-disabled',
                              'Repair' => 'Enable traffic interception.',
                              'Type' => 'IHUB LI',
                              'Severity' => 'Min',
                              'Description' => 'The alarm is raised when interception of traffic is disabled. Operator does this to change online some system settings (e.g  to modify ports used for LI, NTIO planning ,...)  The alarm is cleared when: Disabling intercept session access  Enabling interception of traffic',
                              'Number' => 'li-traffic-disabled',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'Type' => 'IHUB LI',
                              'Repair' => 'Lower the number of targets to be intercepted Decrement the number of sessions, traffic to be intercepted by -Attaching a filter to the target. -specifying a more specific target key ( e.g use circuit-id iso remote-id , specify VRF,..)',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'li-bandwidth-limit',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when the sum of all intercepted traffic flows is above 95 % of the maximum. The maximum is 2,5 Gb/s  for NANT-D and 10Gb/s for NANT-E.   The alarm is cleared when the traffic flows go below 90% of the maximum. Next actions causes traffic to diminish or stop: By operator: disabling intercept session access disabling interception of traffic disabling the mediation device disabling all sessions removing a specific target disabling a specific target modifying a target key ( i.e add vlan ) modifying a filter attached to a target ( i.e more specific) removing a filter attached to a target. By system: DHCP lease timeout Target refersh timer timeout By target: Sending/receiving less data Sending DHCP release',
                              'Number' => 'li-bandwidth-limit'
                            }
                   },
          '221' => {
                     '20' => {
                               'Description' => 'ONU lost the TOD sync from OLT',
                               'Number' => 'mdu-sup-tod-out-sync',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup-tod-out-sync',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => '-',
                               'Severity' => 'Maj'
                             },
                     '10' => {
                               'Description' => 'ONT RSSI configuration mismatch',
                               'Number' => 'mdu-sup-rssi-cfg-mism',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup-rssi-cfg-mism',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support this function or parameter',
                               'Severity' => 'Min'
                             },
                     '3' => {
                              'Description' => 'Abnormally high temperature at the ONT/ONU',
                              'Number' => 'mdu-sup-temp-high-warn',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'mdu-sup-temp-high-warn',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'MDU ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature'
                            },
                     '21' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT.  Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair  AND  Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2  NOTE:  This alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1)',
                               'Number' => 'mdu-sup-ont-tune-fail',
                               'Severity' => 'Maj',
                               'Repair' => 'Check OLT and/or ONT to see why failed to tune.',
                               'Type' => 'MDU ONT General Supplemental',
                               'CliName' => 'mdu-sup-ont-tune-fail',
                               'Class' => 'Comm'
                             },
                     '14' => {
                               'Severity' => 'Min',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP bias current',
                               'CliName' => 'mdu-sup-sfp-bias-high',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold',
                               'Number' => 'mdu-sup-sfp-bias-high'
                             },
                     '5' => {
                              'Type' => 'MDU ONT General Supplemental',
                              'Repair' => 'Indication that an emergency phone call is active.  Wait for the call to terminate. Note: During an emergency call, no upgrade or modification to the system should be performed which could cause call termination.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'mdu-sup-emergency-call',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Emergency Call active on ONT.',
                              'Number' => 'mdu-sup-emergency-call'
                            },
                     '8' => {
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output',
                              'Type' => 'MDU ONT General Supplemental',
                              'Severity' => 'Crit',
                              'Class' => 'Equ',
                              'CliName' => 'mdu-sup-poe-exceed-max',
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-sup-poe-exceed-max',
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU'
                            },
                     '17' => {
                               'Severity' => 'Maj',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'MDU ONT General Supplemental',
                               'CliName' => 'mdu-sup-olt-rx-high',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit',
                               'Number' => 'mdu-sup-olt-rx-high'
                             },
                     '7' => {
                              'Class' => 'Equ',
                              'CliName' => 'mdu-sup-swverctrl-err',
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO ,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Type' => 'MDU ONT General Supplemental',
                              'Severity' => 'Min',
                              'Number' => 'mdu-sup-swverctrl-err',
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'ServiceAffecting' => 'N'
                            },
                     '4' => {
                              'Number' => 'mdu-sup-temp-shutoff',
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'mdu-sup-temp-shutoff',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Type' => 'MDU ONT General Supplemental'
                            },
                     '25' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Type' => 'MDU ONT General Supplemental',
                               'CliName' => 'mdu-opti-malfunc',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'mdu-opti-malfunc',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.'
                             },
                     '15' => {
                               'Severity' => 'Min',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support loop detection',
                               'CliName' => 'mdu-sup-ld-cfg-mism',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT loop detection configuration mismatch',
                               'Number' => 'mdu-sup-ld-cfg-mism'
                             },
                     '1' => {
                              'Number' => 'mdu-sup-sw-file-error',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'mdu-sup-sw-file-error',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Type' => 'MDU ONT General Supplemental',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT.  2. Retry the download again.  3. Reload the ONT image on the OLT.  Call Nokia customer service.'
                            },
                     '23' => {
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.',
                               'Number' => 'mdu-sup-tod-mismatch',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup-tod-mismatch',
                               'Repair' => 'Check whether multiple PTP Port Profiles are supported by ONT.',
                               'Type' => 'MDU ONT General Supplemental',
                               'Severity' => 'Min'
                             },
                     '12' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'mdu-sup-sfp-temp-high',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP temperrature',
                               'Severity' => 'Min',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup-sfp-temp-high'
                             },
                     '2' => {
                              'Severity' => 'Maj',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Type' => 'MDU ONT General Supplemental',
                              'CliName' => 'mdu-sup-fan-failure',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-sup-fan-failure',
                              'Description' => 'Fan Failure at the ONT/ONU'
                            },
                     '19' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'mdu-sup-olt-rx-hi-warn',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.',
                               'Severity' => 'Warn',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'CliName' => 'mdu-sup-olt-rx-hi-warn',
                               'Class' => 'Comm'
                             },
                     '18' => {
                               'Severity' => 'Warn',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'MDU ONT General Supplemental',
                               'CliName' => 'mdu-sup-olt-rx-lo-warn',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'Number' => 'mdu-sup-olt-rx-lo-warn'
                             },
                     '9' => {
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok 3. Retry the download again.',
                              'Type' => 'MDU ONT General Supplemental',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'mdu-sup-cfg-dnld-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Download of voice xml file to ONT failed (For OMCI download method)',
                              'Number' => 'mdu-sup-cfg-dnld-fail'
                            },
                     '16' => {
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'MDU ONT General Supplemental',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'mdu-sup-olt-rx-low',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (Decrease the number of ONT or remove optical attenuator)',
                               'Number' => 'mdu-sup-olt-rx-low'
                             },
                     '11' => {
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold',
                               'Number' => 'mdu-sup-sfp-tx-low',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'mdu-sup-sfp-tx-low',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check and increase ONT Tx power'
                             },
                     '24' => {
                               'Number' => 'mdu-sup-poe-overload-yell',
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-sup-poe-overload-yell',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check the Power of PDs under the ONT.',
                               'Severity' => 'Min'
                             },
                     '22' => {
                               'Severity' => 'Min',
                               'Repair' => 'Check HGU TR069 parameters to see why failed to be provisioned.',
                               'Type' => 'MDU ONT General Supplemental',
                               'CliName' => 'mdu-tr069-parm-fail',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'mdu-tr069-parm-fail',
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.'
                             },
                     '13' => {
                               'Severity' => 'Min',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP voltage',
                               'CliName' => 'mdu-sup-sfp-volt-high',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'mdu-sup-sfp-volt-high',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold'
                             }
                   },
          '227' => {
                     '19' => {
                               'CliName' => 'chpr-t-txbcdropfrmhi',
                               'Class' => 'QOS',
                               'Severity' => 'Warn',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Number' => 'chpr-t-txbcdropfrmhi',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded High TCA setting.',
                               'ServiceAffecting' => 'N'
                             },
                     '1' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Severity' => 'Warn',
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-txmcutilhi',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Downstream Multicast Utilization has exceeded High TCA setting.',
                              'Number' => 'chpr-t-txmcutilhi'
                            },
                     '12' => {
                               'CliName' => 'chpr-t-dbacongperiodlo',
                               'Class' => 'QOS',
                               'Severity' => 'Warn',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Description' => 'DBA Congestion Period has exceeded Low TCA setting.',
                               'Number' => 'chpr-t-dbacongperiodlo',
                               'ServiceAffecting' => 'N'
                             },
                     '23' => {
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'chpr-t-rxtotdropfrmmd',
                               'ServiceAffecting' => 'N',
                               'Class' => 'QOS',
                               'CliName' => 'chpr-t-rxtotdropfrmmd',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn'
                             },
                     '2' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'chpr-t-txmcutilmd',
                              'Description' => 'Downstream Multicast Utilization has exceeded Medium TCA setting.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-txmcutilmd'
                            },
                     '15' => {
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'chpr-t-txucdropfrmlo',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'chpr-t-txucdropfrmlo',
                               'Class' => 'QOS',
                               'Severity' => 'Warn',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs'
                             },
                     '22' => {
                               'Class' => 'QOS',
                               'CliName' => 'chpr-t-rxtotdropfrmhi',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Severity' => 'Warn',
                               'Number' => 'chpr-t-rxtotdropfrmhi',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded High TCA setting.',
                               'ServiceAffecting' => 'N'
                             },
                     '13' => {
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Severity' => 'Warn',
                               'Class' => 'QOS',
                               'CliName' => 'chpr-t-txucdropfrmhi',
                               'ServiceAffecting' => 'N',
                               'Number' => 'chpr-t-txucdropfrmhi',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded High TCA setting.'
                             },
                     '24' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'chpr-t-rxtotdropfrmlo',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Low TCA setting.',
                               'Severity' => 'Warn',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'CliName' => 'chpr-t-rxtotdropfrmlo',
                               'Class' => 'QOS'
                             },
                     '11' => {
                               'Severity' => 'Warn',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'CliName' => 'chpr-t-dbacongperiodmd',
                               'Class' => 'QOS',
                               'ServiceAffecting' => 'N',
                               'Description' => 'DBA Congestion Period has exceeded Medium TCA setting.',
                               'Number' => 'chpr-t-dbacongperiodmd'
                             },
                     '9' => {
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-rxtotutillo',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Description' => 'Upstream Total Utilization has exceeded Low TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'chpr-t-rxtotutillo',
                              'ServiceAffecting' => 'N'
                            },
                     '18' => {
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn',
                               'Class' => 'QOS',
                               'CliName' => 'chpr-t-txmcdropfrmlo',
                               'ServiceAffecting' => 'N',
                               'Number' => 'chpr-t-txmcdropfrmlo',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Low TCA setting.'
                             },
                     '16' => {
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'chpr-t-txmcdropfrmhi',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'chpr-t-txmcdropfrmhi',
                               'Class' => 'QOS',
                               'Severity' => 'Warn',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs'
                             },
                     '10' => {
                               'CliName' => 'chpr-t-dbacongperiodhi',
                               'Class' => 'QOS',
                               'Severity' => 'Warn',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Number' => 'chpr-t-dbacongperiodhi',
                               'Description' => 'DBA Congestion Period has exceeded High TCA setting.',
                               'ServiceAffecting' => 'N'
                             },
                     '20' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'chpr-t-txbcdropfrmmd',
                               'Severity' => 'Warn',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'CliName' => 'chpr-t-txbcdropfrmmd',
                               'Class' => 'QOS'
                             },
                     '7' => {
                              'Description' => 'Upstream Total Utilization has exceeded High TCA setting.  a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'chpr-t-rxtotutilhi',
                              'ServiceAffecting' => 'N',
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-rxtotutilhi',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Severity' => 'Warn'
                            },
                     '4' => {
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-txtotutilhi',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Description' => 'Downstream Total Utilization has exceeded High TCA setting.  a Index2 = 2 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'chpr-t-txtotutilhi',
                              'ServiceAffecting' => 'N'
                            },
                     '14' => {
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Severity' => 'Warn',
                               'Class' => 'QOS',
                               'CliName' => 'chpr-t-txucdropfrmmd',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'chpr-t-txucdropfrmmd'
                             },
                     '5' => {
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-txtotutilmd',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Severity' => 'Warn',
                              'Number' => 'chpr-t-txtotutilmd',
                              'Description' => 'Downstream Total Utilization has exceeded Medium TCA setting a Index2 = 2 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'ServiceAffecting' => 'N'
                            },
                     '17' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'chpr-t-txmcdropfrmmd',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Medium TCA setting.',
                               'Severity' => 'Warn',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'CliName' => 'chpr-t-txmcdropfrmmd',
                               'Class' => 'QOS'
                             },
                     '8' => {
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-rxtotutilmd',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Severity' => 'Warn',
                              'Number' => 'chpr-t-rxtotutilmd',
                              'Description' => 'Upstream Total Utilization has exceeded Medium TCA setting.  a Index2 = 2 (i.e. Receive a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'ServiceAffecting' => 'N'
                            },
                     '6' => {
                              'Class' => 'QOS',
                              'CliName' => 'chpr-t-txtotutillo',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Severity' => 'Warn',
                              'Number' => 'chpr-t-txtotutillo',
                              'Description' => 'Downstream Total Utilization has exceeded Low TCA setting a Index2 = 2 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'ServiceAffecting' => 'N'
                            },
                     '21' => {
                               'Severity' => 'Warn',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'CliName' => 'chpr-t-txbcdropfrmlo',
                               'Class' => 'QOS',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'chpr-t-txbcdropfrmlo'
                             },
                     '3' => {
                              'Severity' => 'Warn',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'CliName' => 'chpr-t-txmcutillo',
                              'Class' => 'QOS',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Downstream Multicast Utilization has exceeded Low TCA setting.',
                              'Number' => 'chpr-t-txmcutillo'
                            }
                   },
          '203' => {
                     '2' => {
                              'Severity' => 'Min',
                              'Repair' => 'CPE is failing: CPE should be restarted or replaced.',
                              'Type' => 'EFM-IACM',
                              'CliName' => 'efm-oam-cpedyinggasp',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Number' => 'efm-oam-cpedyinggasp',
                              'Description' => 'An unrecoverable failure condition has occurred at the CPE connected to the port with Index 1.'
                            },
                     '1' => {
                              'Number' => 'efm-oam-cpelinkfault',
                              'Description' => 'The PHY of the CPE connected to the port with Index 1, has detected a receive fault.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'efm-oam-cpelinkfault',
                              'Repair' => 'Check the operational state of the port identified by Index 1.',
                              'Type' => 'EFM-IACM',
                              'Severity' => 'Min'
                            },
                     '3' => {
                              'Description' => 'An unspecified critical event has occurred at the CPE connected to the port with Index 1.',
                              'Number' => 'efm-oam-cpecrevt',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'efm-oam-cpecrevt',
                              'Repair' => 'Check the operational state of the port identified by Index 1; restart CPE.',
                              'Type' => 'EFM-IACM',
                              'Severity' => 'Min'
                            }
                   },
          '163' => {
                     '6' => {
                              'Description' => 'Physical Equipment Error of ONT',
                              'Number' => 'sfu-ploam-phy-eqpt-err',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'sfu-ploam-phy-eqpt-err',
                              'Repair' => 'Perform loop back tests.',
                              'Type' => 'SFU ONT PLOAM',
                              'Severity' => 'Maj'
                            },
                     '17' => {
                               'CliName' => 'sfu-ploam-sig-fail',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                               'Description' => 'Signal Fail BER threshold exceeded from ONT',
                               'Number' => 'sfu-ploam-sig-fail',
                               'ServiceAffecting' => 'Y'
                             },
                     '4' => {
                              'Repair' => 'Check quality of line from ONT.',
                              'Type' => 'SFU ONT PLOAM',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'sfu-ploam-loss-cd',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Loss of GEM/ATM Channel Delineation of ONT',
                              'Number' => 'sfu-ploam-loss-cd'
                            },
                     '7' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Re-range the ONT.',
                              'Type' => 'SFU ONT PLOAM',
                              'CliName' => 'sfu-ploam-startup-fail',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Startup Failure in Ranging of ONT',
                              'Number' => 'sfu-ploam-startup-fail'
                            },
                     '21' => {
                               'Repair' => 'Check quality of line from ONT if condition persists.  OLT received a transmission from the ONT at an unexpected place within the upstream virtual frame.',
                               'Type' => 'SFU ONT PLOAM',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-ploam-win-drift',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Drift of Window.  (GPON only)',
                               'Number' => 'sfu-ploam-win-drift'
                             },
                     '28' => {
                               'CliName' => 'sfu-ploam-looc',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => '1. Power Cycle the ONT unit 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit 3. If problem persists after registration ID re-programming, replace the ONT unit.',
                               'Number' => 'sfu-ploam-looc',
                               'Description' => 'Loss of OMCI Channel due to persistent MIC failure',
                               'ServiceAffecting' => 'Y'
                             },
                     '20' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'sfu-ploam-oam',
                               'Description' => 'Loss of PLOAM for ONT.',
                               'Severity' => 'Maj',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => '1. Check receive signal at ONT.  2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.',
                               'CliName' => 'sfu-ploam-oam',
                               'Class' => 'Comm'
                             },
                     '24' => {
                               'Class' => 'Comm',
                               'CliName' => 'sfu-ploam-loss-ks',
                               'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT.  If condition persists, replace ONT.',
                               'Type' => 'SFU ONT PLOAM',
                               'Severity' => 'Maj',
                               'Description' => 'Loss of Key synchronization between OLT and ONT.  This key is used for the AES encryption algorithm between OLT and ONT.',
                               'Number' => 'sfu-ploam-loss-ks',
                               'ServiceAffecting' => 'Y'
                             },
                     '27' => {
                               'Number' => 'sfu-ploam-diff-reach',
                               'Description' => 'ONT has been deactivated because its location on the PON has exceeded its  differential reach capability.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-ploam-diff-reach',
                               'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.',
                               'Type' => 'SFU ONT PLOAM',
                               'Severity' => 'Maj'
                             },
                     '13' => {
                               'Severity' => 'Maj',
                               'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                               'Type' => 'SFU ONT PLOAM',
                               'CliName' => 'sfu-ploam-err-msg',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Message Error Message from ONT',
                               'Number' => 'sfu-ploam-err-msg'
                             },
                     '22' => {
                               'Description' => 'Remote Defect Indication from ONT.',
                               'Number' => 'sfu-ploam-rdi',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'sfu-ploam-rdi',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'Check receive signal at ONT.  The OLT transmission was received with errors at the ONT.'
                             },
                     '9' => {
                              'Number' => 'sfu-ploam-sig-degrade',
                              'Description' => 'Signal Degrade BER threshold exceeded from ONT.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'sfu-ploam-sig-degrade',
                              'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.',
                              'Type' => 'SFU ONT PLOAM',
                              'Severity' => 'Maj'
                            },
                     '18' => {
                               'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT',
                               'Type' => 'SFU ONT PLOAM',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-ploam-dying-gasp',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'sfu-ploam-dying-gasp',
                               'Description' => 'Received Dying Gasp indication from ONT.'
                             },
                     '26' => {
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn t affect the entire PON.',
                               'Number' => 'sfu-ploam-rog-disa',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-ploam-rog-disa',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                               'Type' => 'SFU ONT PLOAM',
                               'Severity' => 'Maj'
                             },
                     '2' => {
                              'Description' => 'Loss of Acknowledge from ONT',
                              'Number' => 'sfu-ploam-loss-ack',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'sfu-ploam-loss-ack',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'SFU ONT PLOAM',
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).'
                            },
                     '12' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS.  If alarm occurs again, then ONT must likely be physically repaired or swapped.  Note: This can occur due to detection of a ROGUE ONT.',
                               'Type' => 'SFU ONT PLOAM',
                               'CliName' => 'sfu-ploam-disabled',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'sfu-ploam-disabled',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions.  This is actually a defense alarm so that the ONT doesn t affect the entire PON.  This is also declared for ROGUE ONT detection.'
                             },
                     '1' => {
                              'Repair' => 'Check receive signal at ONT.',
                              'Type' => 'SFU ONT PLOAM',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'sfu-ploam-loss-sig',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).',
                              'Number' => 'sfu-ploam-loss-sig'
                            },
                     '19' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Deactivate Failure of ONT.',
                               'Number' => 'sfu-ploam-deact-fail',
                               'Severity' => 'Maj',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.',
                               'CliName' => 'sfu-ploam-deact-fail',
                               'Class' => 'Comm'
                             },
                     '25' => {
                               'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT.',
                               'Number' => 'sfu-ploam-pwr-burst',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'sfu-ploam-pwr-burst',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode'
                             },
                     '15' => {
                               'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).',
                               'Number' => 'sfu-ploam-inactive',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Comm',
                               'CliName' => 'sfu-ploam-inactive',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'ONT needs to be ranged (made active).',
                               'Severity' => 'Maj'
                             }
                   },
          '173' => {
                     '1' => {
                              'CliName' => 'epipe-instance-down',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => 'Verify the status of the attached SAP and the SDPbinding. Verify that the remote peer has been correctly configured or is still up.',
                              'Type' => 'IHUB EPIPE',
                              'Description' => 'The alarm is raised when the operational state of an EPIPE service is down. The alarm is cleared when the service is shutdown. The alarm is cleared when the service becomes operational up.',
                              'Number' => 'epipe-instance-down',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '205' => {
                     '1' => {
                              'Description' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned ONT SNMP agent.',
                              'Number' => 'ont-snmp-mis',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-snmp-mis',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'ONT SNMP',
                              'Repair' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned ONT SNMP agent. Possible reasons are:         1. It is not supported by the ONT.         2. Some parameters are not proper Possible solutions are to restart ONT, restart LT, or to deprovision the ONT SNMP agent since not supported.'
                            }
                   },
          '171' => {
                     '3' => {
                              'Class' => 'Comm',
                              'CliName' => 'mpls-lsp-path-down',
                              'Type' => 'IHUB MPLS',
                              'Repair' => 'Check if the corresponding LSP is up           If yes, check how the path is associated to the lsp. i.e primary path /secondary path in standby/secondary path in non-standby.  (It is expected that the path configured as secondary in non-standby mode to have oper down (while lsp is up), until lsp switches to that secondary path).                      Check if the HOPs in the path are reachable (via ping).',
                              'Severity' => 'Min',
                              'Description' => 'The alarm is raised when the LSP Path is down operationally, The alarm is cleared when  LSP path is up LSP path is shutdown  mpls-path is shutdown  LSP is shutdown  MPLS instance is shutdown  Index2= lsp-path-Index   (non zero value formed using the combination of tunnel-index lsp-index and also this index2 can not overlap between alarms of same category).   Additional Info contains:   lsp-index, tunnel-index, path-name   tunnel-instance, tunnel-ingress-lsr-id   Note: In the MPLS alarm table(s), the alarms  LSPDown    LSP Path Down  are represented in mutually exclusive entries. The entry with  lsp-path-down  yes  does not convey the status of the other alarm lap down though the corresponding lsp is also down.  Also the value of index-2 is specific  to the alarm. For LspDown alarm, the value of index-2 (lsp-id) 65536,For Lsp Path Down alarm, the value of index2 (lsp-path-index) = 65536',
                              'Number' => 'mpls-lsp-path-down',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'Class' => 'Comm',
                              'CliName' => 'mpls-instance-down',
                              'Repair' => 'Verify MPLS status for base router, restart',
                              'Type' => 'IHUB MPLS',
                              'Severity' => 'Crit',
                              'Description' => 'The alarm is raised when MPLS is down. The alarm is cleared when the MPLS instance is restarted or when the MPLS configuration is deleted. Index2=0 Additional Info contains',
                              'Number' => 'mpls-instance-down',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when the LSP is down. The alarm is cleared when the LSP is shutdown. The alarm is cleared when the MPLS instance is stopped or when the MPLS configuration is deleted. Index2= LspIndex   ( type: TmnxVRtrMplsLspID: Unsigned32 (0..65535])  Additional Info contains: LSPName Note: This alarm is reported for static LSP s as well dynamic LSP s ( i.e rsvp based)',
                              'Number' => 'mpls-lsp-down',
                              'Type' => 'IHUB MPLS',
                              'Repair' => 'Verify nextHop IP-address,  ping it',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'mpls-lsp-down'
                            }
                   },
          '86' => {
                    '3' => {
                             'Class' => 'Comm',
                             'CliName' => 'ont-svc-v-ani-lv-high',
                             'Type' => 'ONT Services Video Ani',
                             'Repair' => 'Check RF video signal (1550nm) and decrease signal level.',
                             'Severity' => 'Maj',
                             'Number' => 'ont-svc-v-ani-lv-high',
                             'Description' => '1550nm Video Optical signal level is too HIGH.',
                             'ServiceAffecting' => 'Y'
                           },
                    '4' => {
                             'Number' => 'ont-svc-v-ani-lv-low',
                             'Description' => '1550nm Video Optical signal level is too LOW.',
                             'ServiceAffecting' => 'Y',
                             'CliName' => 'ont-svc-v-ani-lv-low',
                             'Class' => 'Comm',
                             'Severity' => 'Maj',
                             'Repair' => 'Check RF video signal (1550nm) and increase signal level.',
                             'Type' => 'ONT Services Video Ani'
                           },
                    '2' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-svc-v-ani-loss-sig',
                             'Description' => 'Loss of signal on the RF Video overlay port interface. This is actually the OMCI Video loss of signal alarm on the PPTP Video ANI Managed Entity.',
                             'Severity' => 'Maj',
                             'Repair' => '1. Determine why ONT has lost RF video input signal. 2. Check video signal.',
                             'Type' => 'ONT Services Video Ani',
                             'CliName' => 'ont-svc-v-ani-loss-sig',
                             'Class' => 'Comm'
                           },
                    '1' => {
                             'CliName' => 'ont-svc-v-ani-conf-mis',
                             'Class' => 'Equ',
                             'Severity' => 'Min',
                             'Repair' => 'The provisioned VIDEO ANI Service was rejected by the ONT during OMCI configuration requests. Verify RF Video Overlay service capability of ONT. Restart ONT to see if problem persists, or delete unsupported Video port.',
                             'Type' => 'ONT Services Video Ani',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the Video ANI service.',
                             'Number' => 'ont-svc-v-ani-conf-mis',
                             'ServiceAffecting' => 'Y'
                           }
                  },
          '196' => {
                     '1' => {
                              'Number' => 'transport-mismatch',
                              'Description' => 'Mismatch between the transport protocol(s) actually supported  by ISAM-V and the transport protocol(s) to be used to access a SIP first hop.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'transport-mismatch',
                              'Repair' => 'Check configuration of the transport mode of ISAM-V and those allowed to SIP servers ISAM-V should connected.',
                              'Type' => 'SIP Server',
                              'Severity' => 'Crit'
                            },
                     '2' => {
                              'CliName' => 'dns-lookup-failure',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => 'Check the configuration of DNS servers in ISAM-V',
                              'Type' => 'SIP Server',
                              'Number' => 'dns-lookup-failure',
                              'Description' => 'DNS lookup failure',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '40' => {
                    '20' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-ploam-oam',
                              'Type' => 'ONT PLOAM',
                              'Repair' => '1. Check receive signal at ONT. 2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.',
                              'Severity' => 'Maj',
                              'Number' => 'ont-ploam-oam',
                              'Description' => 'Loss of PLOAM for ONT.',
                              'ServiceAffecting' => 'Y'
                            },
                    '28' => {
                              'Number' => 'ont-ploam-looc',
                              'Description' => 'Loss of OMCI Channel due to persistent MIC failure.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-ploam-looc',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'ONT PLOAM',
                              'Repair' => '1. Power Cycle the ONT unit. 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit. 3. If problem persists after registration ID re-programming, replace the ONT unit.'
                            },
                    '21' => {
                              'Severity' => 'Maj',
                              'Repair' => 'None. While the condition indicates a deviation in the ONU\'s upstream transmission, it is still within the acceptable tolerance and it remains correctable by the OLT via EqD update. Alarm will be cleared when the OLT receives the ONU\'s upstream transmission in the correct position. If the deviation continues and worsens beyond the OLT\'s acceptable tolerance, the OLT will automatically deactivate the offending ONU to protect other ONUs on the PON.',
                              'Type' => 'ONT PLOAM',
                              'CliName' => 'ont-ploam-win-drift',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Drift of Window. Indicates that the OLT received shifted upstream bursts from that ONU.',
                              'Number' => 'ont-ploam-win-drift'
                            },
                    '4' => {
                             'Description' => 'Loss of GEM/ATM Channel Delineation of ONT. Only supported for GPON.',
                             'Number' => 'ont-ploam-loss-cd',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Comm',
                             'CliName' => 'ont-ploam-loss-cd',
                             'Type' => 'ONT PLOAM',
                             'Repair' => 'Check quality of line from ONT.',
                             'Severity' => 'Maj'
                           },
                    '7' => {
                             'Description' => 'Startup Failure in Ranging of ONT.',
                             'Number' => 'ont-ploam-startup-fail',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Comm',
                             'CliName' => 'ont-ploam-startup-fail',
                             'Repair' => 'Re-range the ONT.',
                             'Type' => 'ONT PLOAM',
                             'Severity' => 'Maj'
                           },
                    '6' => {
                             'Type' => 'ONT PLOAM',
                             'Repair' => 'Perform loop back tests.',
                             'Severity' => 'Maj',
                             'Class' => 'Comm',
                             'CliName' => 'ont-ploam-phy-eqpt-err',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-ploam-phy-eqpt-err',
                             'Description' => 'Physical Equipment Error of ONT. Only supported for GPON.'
                           },
                    '17' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Signal Fail BER threshold exceeded from ONT.',
                              'Number' => 'ont-ploam-sig-fail',
                              'Type' => 'ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-ploam-sig-fail'
                            },
                    '15' => {
                              'Number' => 'ont-ploam-inactive',
                              'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-ploam-inactive',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'ONT needs to be ranged (made active).',
                              'Type' => 'ONT PLOAM'
                            },
                    '25' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-ploam-pwr-burst',
                              'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue persists, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode.',
                              'Type' => 'ONT PLOAM',
                              'Severity' => 'Min',
                              'Number' => 'ont-ploam-pwr-burst',
                              'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT. Only supported for GPON.',
                              'ServiceAffecting' => 'N'
                            },
                    '19' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-ploam-deact-fail',
                              'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.',
                              'Type' => 'ONT PLOAM',
                              'Severity' => 'Maj',
                              'Description' => 'Deactivate Failure of ONT.',
                              'Number' => 'ont-ploam-deact-fail',
                              'ServiceAffecting' => 'Y'
                            },
                    '12' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions. This is actually a defense alarm so that the ONT doesn\'t affect the entire PON. This is also declared for ROGUE ONT detection.',
                              'Number' => 'ont-ploam-disabled',
                              'Type' => 'ONT PLOAM',
                              'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped. Note: this can occur due to detection of a ROGUE ONT.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-ploam-disabled'
                            },
                    '2' => {
                             'Class' => 'Comm',
                             'CliName' => 'ont-ploam-loss-ack',
                             'Type' => 'ONT PLOAM',
                             'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                             'Severity' => 'Maj',
                             'Number' => 'ont-ploam-loss-ack',
                             'Description' => 'Loss of Acknowledge from ONT.',
                             'ServiceAffecting' => 'Y'
                           },
                    '1' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-ploam-loss-sig',
                             'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).',
                             'Severity' => 'Maj',
                             'Repair' => 'Check receive signal at ONT.',
                             'Type' => 'ONT PLOAM',
                             'CliName' => 'ont-ploam-loss-sig',
                             'Class' => 'Comm'
                           },
                    '26' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-ploam-rog-disa',
                              'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn\'t affect the entire PON.',
                              'Severity' => 'Maj',
                              'Repair' => '1. Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                              'Type' => 'ONT PLOAM',
                              'CliName' => 'ont-ploam-rog-disa',
                              'Class' => 'Comm'
                            },
                    '9' => {
                             'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.',
                             'Type' => 'ONT PLOAM',
                             'Severity' => 'Maj',
                             'Class' => 'Comm',
                             'CliName' => 'ont-ploam-sig-degrade',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Signal Degrade BER threshold exceeded from ONT.',
                             'Number' => 'ont-ploam-sig-degrade'
                           },
                    '18' => {
                              'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT.',
                              'Type' => 'ONT PLOAM',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-ploam-dying-gasp',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-ploam-dying-gasp',
                              'Description' => 'Received Dying Gasp indication from ONT.'
                            },
                    '13' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-ploam-err-msg',
                              'Description' => 'Message Error Message from ONT. Only supported for GPON.',
                              'Severity' => 'Maj',
                              'Type' => 'ONT PLOAM',
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                              'CliName' => 'ont-ploam-err-msg',
                              'Class' => 'Comm'
                            },
                    '22' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Remote Defect Indication from ONT. Only supported for GPON.',
                              'Number' => 'ont-ploam-rdi',
                              'Severity' => 'Maj',
                              'Type' => 'ONT PLOAM',
                              'Repair' => 'Check receive signal at ONT. The OLT transmission was received with errors at the ONT.',
                              'CliName' => 'ont-ploam-rdi',
                              'Class' => 'Comm'
                            },
                    '24' => {
                              'Number' => 'ont-ploam-loss-ks',
                              'Description' => 'Loss of Key synchronization between OLT and ONT. This key is used for the AES encryption algorithm between OLT and ONT. Only supported for GPON.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-ploam-loss-ks',
                              'Type' => 'ONT PLOAM',
                              'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT. If condition persists, replace ONT.',
                              'Severity' => 'Maj'
                            },
                    '27' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'ont-ploam-diff-reach',
                              'Description' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.',
                              'Severity' => 'Maj',
                              'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.',
                              'Type' => 'ONT PLOAM',
                              'CliName' => 'ont-ploam-diff-reach',
                              'Class' => 'Comm'
                            }
                  },
          '93' => {
                    '1' => {
                             'Number' => 'none',
                             'Description' => 'The number of near end MoCA Physical interface received Errored Frames threshold has been crossed.',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'none',
                             'Class' => 'QOS',
                             'Severity' => 'Warn',
                             'Repair' => '1. Check MoCA UNI Physical interface receive signal. 2. Check MoCA CPE equipment and CPE signal for problems.',
                             'Type' => 'ONT Services MoCA TCA'
                           }
                  },
          '194' => {
                     '6' => {
                              'Description' => 'ISAM-V found that no register servers are actually give reply to SIP register even though there are register servers configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Number' => 'reg-srv-unreach',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'reg-srv-unreach',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Repair' => 'Check configuration of the register servers of ISAM-V and those allowed to SIP servers ISAM-V should connected',
                              'Severity' => 'Crit'
                            },
                     '5' => {
                              'CliName' => 'no-srv',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => 'Check the configuration of SIP servers in ISAM-V',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Number' => 'no-srv',
                              'Description' => 'No SIP first hops are configured when send SIP request      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'ServiceAffecting' => 'Y'
                            },
                     '14' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Primary server has broken down, please check. This alarm is cleared when the last termination fail back to normal SIP server.',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'CliName' => 'lsa-fo-trigger',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP voice service degraded - fail over to LSA server. Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3.',
                               'Number' => 'lsa-fo-trigger'
                             },
                     '4' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'none-srv',
                              'Description' => 'ISAM-V found that no SIP first hops are actually give reply to SIP request even though there are servers configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Repair' => 'Check the configuration of SIP servers in ISAM-V',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'none-srv'
                            },
                     '7' => {
                              'Class' => 'Comm',
                              'CliName' => 'proxy-srv-unreach',
                              'Repair' => 'Check configuration of the proxy servers of ISAM-V and those allowed to SIP servers ISAM-V should connected',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Severity' => 'Crit',
                              'Description' => 'ISAM-V found that no proxy servers are actually give reply to SIP request even though there are proxy servers configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Number' => 'proxy-srv-unreach',
                              'ServiceAffecting' => 'Y'
                            },
                     '13' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'dns-pool-exceed',
                               'Description' => 'The number of different SG associated DNS pools is exceeding max 5.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                               'Repair' => 'The number of different SG associated DNS pools is exceeding max 5. How to repair: - To unify the DNS pools across all Service Gateways - To remove the configured DNS pool that caused the alarm and replace by manual IP configuration.',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Severity' => 'Crit',
                               'Class' => 'Proc',
                               'CliName' => 'dns-pool-exceed'
                             },
                     '3' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'no-dns-srv',
                              'Description' => 'No DNS servers are configured when send a SIP request which need DNS server      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Repair' => 'Check the configuration of DNS servers in ISAM-V',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'no-dns-srv'
                            },
                     '9' => {
                              'Class' => 'Comm',
                              'CliName' => 'fo-trigger',
                              'Repair' => 'The alarm inform the operator Fail-Over behavior happened. If FO finished, the alarm will be reset automatically.',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Severity' => 'Warn',
                              'Number' => 'fo-trigger',
                              'Description' => 'ISAM-V/7363 found that Fail Over (SIP server level) happened.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'ServiceAffecting' => 'Y'
                            },
                     '11' => {
                               'Description' => 'ISAM-V/7363 found that Deliberate Update (SIP server level) happened.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                               'Number' => 'du-trigger',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'QOS',
                               'CliName' => 'du-trigger',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Repair' => 'The alarm inform the operator Deliberate Update behavior happened. If DU finished, the alarm will be reset automatically.',
                               'Severity' => 'Warn'
                             },
                     '12' => {
                               'Number' => 'ssp-missing',
                               'Description' => 'The SIP Service profile in the configured SSP to Service Gateway association is not found in the activated CDE file.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Proc',
                               'CliName' => 'ssp-missing',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Repair' => 'The alarm shall be cleared upon the occurrence of one of the following cases: - the configured SSP to SG association is removed (the system autonomously assigns the SSP with lowest SSP ID to the SG)  - a new CDE file is downloaded an activated that includes the configured SSP - the SSP to SG association is modified as to contain an SSP that is present in the activated CDE file.',
                               'Severity' => 'Crit'
                             },
                     '2' => {
                              'CliName' => 'none-dns-srv',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Repair' => 'Check the configuration or connection of DNS servers in ISAM-V',
                              'Description' => 'No dns server give reply though there is dns server configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Number' => 'none-dns-srv',
                              'ServiceAffecting' => 'Y'
                            },
                     '10' => {
                               'Number' => 'fb-trigger',
                               'Description' => 'ISAM-V/7363 found that Fail Back (SIP server level) happened.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'QOS',
                               'CliName' => 'fb-trigger',
                               'Repair' => 'The alarm inform the operator Fial-Back behavior happened. If FB finished, the alarm will be reset automatically.',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Severity' => 'Warn'
                             }
                   },
          '2' => {
                   '15' => {
                             'CliName' => 'door',
                             'Class' => 'Env',
                             'Severity' => 'Min',
                             'Type' => 'EquipHolder',
                             'Repair' => 'Close the door.',
                             'Number' => 'door',
                             'Description' => 'Open cabinet door on NEP. Supported on ARAM-D prior to R3.0 (see HECustomizableAlarm 6). Also used for opening AUX on CDES-C of 7367 SX VP (ANSI).',
                             'ServiceAffecting' => 'N'
                           },
                   '20' => {
                             'Class' => 'Env',
                             'CliName' => 'ac-power-fail',
                             'Repair' => 'Check power installation.',
                             'Type' => 'EquipHolder',
                             'Severity' => 'Crit',
                             'Number' => 'ac-power-fail',
                             'Description' => 'Externally provided power alarm. As a result, the shelf that raises the alarm will shut down in 15 minutes.',
                             'ServiceAffecting' => 'Y'
                           },
                   '1' => {
                            'Number' => 'rack-power',
                            'Description' => 'Power fuse broken.',
                            'ServiceAffecting' => 'N',
                            'Class' => 'Equ',
                            'CliName' => 'rack-power',
                            'Type' => 'EquipHolder',
                            'Repair' => 'Check power supplies.',
                            'Severity' => 'Min'
                          },
                   '2' => {
                            'ServiceAffecting' => 'N',
                            'Description' => 'Fan Unit 1 in rack failing. This alarm is raised when one or more fans in the fan tray failed or the fan tray is removed.',
                            'Number' => 'rack-fan-unit1',
                            'Severity' => 'Maj',
                            'Repair' => 'Check fan.',
                            'Type' => 'EquipHolder',
                            'CliName' => 'rack-fan-unit1',
                            'Class' => 'Equ'
                          },
                   '10' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Shelf is planned, no shelf is detected, and no shelf has been detected since it is planned.',
                             'Number' => 'shelf-install-missing',
                             'Severity' => 'Min',
                             'Type' => 'EquipHolder',
                             'Repair' => 'Check presence of extension board. Check cabling of the extension chain.',
                             'CliName' => 'shelf-install-missing',
                             'Class' => 'Equ'
                           },
                   '3' => {
                            'Class' => 'Equ',
                            'CliName' => 'rack-fan-unit2',
                            'Type' => 'EquipHolder',
                            'Repair' => 'Check fan.',
                            'Severity' => 'Maj',
                            'Number' => 'rack-fan-unit2',
                            'Description' => 'Fan Unit 2 in rack failing. This alarm is raised when one or more fans in the fan tray failed or the fan tray is removed.',
                            'ServiceAffecting' => 'N'
                          },
                   '9' => {
                            'ServiceAffecting' => 'Y',
                            'Number' => 'shelf-missing',
                            'Description' => 'Shelf is planned, no shelf is detected, but a shelf has been detected at least once since it is planned.',
                            'Severity' => 'Maj',
                            'Repair' => 'In case of extension via the IQ bus: check presence of extension board. Check cabling of the extension chain. In case of extension/expansion via optical fibre and SFP: check presence of shelf-expander unit on Host shelf. Check cabling to expansion shelf. Check presence of slave expander card on expansion shelf. Check presence of lineboard on expansion shelf. Check presence of general facilities card on expansion shelf. Check fan on expansion shelf. Check power cable on expansion shelf.',
                            'Type' => 'EquipHolder',
                            'CliName' => 'shelf-missing',
                            'Class' => 'Equ'
                          },
                   '7' => {
                            'Repair' => 'Check equipment. Check configuration.',
                            'Type' => 'EquipHolder',
                            'Severity' => 'Min',
                            'Class' => 'Equ',
                            'CliName' => 'shelf-mismatch',
                            'ServiceAffecting' => 'N',
                            'Description' => 'Shelf detected, but its actual shelf-type is either unknown or it differs from the planned shelf-type.',
                            'Number' => 'shelf-mismatch'
                          }
                 },
          '107' => {
                     '3' => {
                              'Type' => 'EthTca',
                              'Repair' => 'Check physical line. Check modem equipment.',
                              'Severity' => 'Min',
                              'Class' => 'QOS',
                              'CliName' => 'etca-day-los',
                              'ServiceAffecting' => 'N',
                              'Number' => 'etca-day-los',
                              'Description' => 'The number of Loss Of Signal errors encountered by the Ethernet interface in the current one-day interval has reached its threshold value.'
                            },
                     '7' => {
                              'Class' => 'QOS',
                              'CliName' => 'etca-day-rx-octets',
                              'Type' => 'EthTca',
                              'Repair' => 'Add extra lines in the LAG.',
                              'Severity' => 'Min',
                              'Description' => 'The number of received octets by the Ethernet interface in the current one-day interval has reached its threshold value.',
                              'Number' => 'etca-day-rx-octets',
                              'ServiceAffecting' => 'N'
                            },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'etca-day-fcs',
                              'Description' => 'The number of Frame Check Sequence errors encountered by the Ethernet interface in the current one-day interval has reached its threshold value.',
                              'Type' => 'EthTca',
                              'Repair' => 'Check physical line. Check modem equipment.',
                              'Severity' => 'Min',
                              'Class' => 'QOS',
                              'CliName' => 'etca-day-fcs'
                            },
                     '5' => {
                              'Class' => 'QOS',
                              'CliName' => 'etca-rx-octets',
                              'Repair' => 'Add extra lines in the LAG.',
                              'Type' => 'EthTca',
                              'Severity' => 'Min',
                              'Number' => 'etca-rx-octets',
                              'Description' => 'The number of received octets by the Ethernet interface in the current 15 minutes interval has reached its threshold value.',
                              'ServiceAffecting' => 'N'
                            },
                     '8' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'The number of transmitted octets by the Ethernet interface in the current one-day interval has reached its threshold value.',
                              'Number' => 'etca-day-tx-octets',
                              'Severity' => 'Min',
                              'Repair' => 'Add extra lines in the LAG.',
                              'Type' => 'EthTca',
                              'CliName' => 'etca-day-tx-octets',
                              'Class' => 'QOS'
                            },
                     '6' => {
                              'Severity' => 'Min',
                              'Repair' => 'Add extra lines in the LAG.',
                              'Type' => 'EthTca',
                              'CliName' => 'etca-tx-octets',
                              'Class' => 'QOS',
                              'ServiceAffecting' => 'N',
                              'Number' => 'etca-tx-octets',
                              'Description' => 'The number of transmitted octets by the Ethernet interface in the current 15 minutes interval has reached its threshold value.'
                            },
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'etca-los',
                              'Description' => 'The number of Loss Of Signal errors encountered by the Ethernet interface in the current 15 minutes interval has reached its threshold value.',
                              'Severity' => 'Min',
                              'Repair' => 'Check physical line. Check modem equipment.',
                              'Type' => 'EthTca',
                              'CliName' => 'etca-los',
                              'Class' => 'QOS'
                            },
                     '2' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'The number of Frame Check Sequence errors encountered by the Ethernet interface in the current 15 minutes interval has reached its threshold value.',
                              'Number' => 'etca-fcs',
                              'Type' => 'EthTca',
                              'Repair' => 'Check physical line. Check modem equipment.',
                              'Severity' => 'Min',
                              'Class' => 'QOS',
                              'CliName' => 'etca-fcs'
                            }
                   },
          '90' => {
                    '3' => {
                             'Severity' => 'Warn',
                             'Type' => 'ONT TC TCA',
                             'Repair' => '1. Check Receive PON signal at ONT. 2. Check Transmit PON signal at OLT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.',
                             'CliName' => 'ont-tc-bad-gem-hd-tc',
                             'Class' => 'QOS',
                             'ServiceAffecting' => 'N',
                             'Description' => 'ONT Near End (receive at ONT) BAD GEM Headers Threshold Crossing Alert. Note: aggregate ONT count across all GEM ports, except OMCI and Multicast GEM ports.',
                             'Number' => 'ont-tc-bad-gem-hd-tc'
                           },
                    '1' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'ont-tc-rx-los-frag-tc',
                             'Description' => 'ONT Near End (receive at ONT) Lost GEM Fragment Threshold Crossing Alert. Note: aggregate ONT count across all GEM ports, except OMCI and Multicast GEM ports.',
                             'Severity' => 'Warn',
                             'Repair' => '1. Check Receive PON signal at ONT. 2. Check Transmit PON signal at OLT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.',
                             'Type' => 'ONT TC TCA',
                             'CliName' => 'ont-tc-rx-los-frag-tc',
                             'Class' => 'QOS'
                           },
                    '2' => {
                             'Description' => 'ONT Near End (transmit at ONT) Lost GEM Fragment Threshold Crossing Alert. Note: aggregate ONT count across all GEM ports, except OMCI and Multicast GEM ports.',
                             'Number' => 'ont-tc-tx-los-frag-tc',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'ont-tc-tx-los-frag-tc',
                             'Class' => 'QOS',
                             'Severity' => 'Warn',
                             'Repair' => '1. Check PON signal at ONT. 2. Reset ONT. 3. If PM counts persist, replace ONT.',
                             'Type' => 'ONT TC TCA'
                           }
                  },
          '141' => {
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'isis-adjacency-down',
                              'Description' => 'The alarm is raised when the ISIS state with the adjacency  (isisISAdjState) is failed or down.  It is cleared when the ISIS state with the adjacency is up or when the ISIS protocol or the ISIS interface or the ISIS interface for a level or the IP interface is shutdown or when the ISIS configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = ISIS Adjacency Index (non zero value in which the Virtual Index can not overlap between the Adjacency Down and the Adjacency Reject alarms; to be used as Index2 when manually clearing the alarm)  Additional Info contains: ifName,NeighborSystemID  isisCircIndex,isisISAdjIndex Note: May require MANUAL clearing.',
                              'Severity' => 'Min',
                              'Type' => 'IHUB ISIS',
                              'Repair' => 'Check operational status of any interfaces needed for peer connections. If operational states are up, then ISIS config commands must be reviewed for misconfiguration, e.g. verify autonomous system ids of peers are correct.',
                              'CliName' => 'isis-adjacency-down',
                              'Class' => 'Comm'
                            },
                     '2' => {
                              'Severity' => 'Min',
                              'Type' => 'IHUB ISIS',
                              'Repair' => 'Check ISIS level-capability configuration.',
                              'CliName' => 'isis-adjacency-reject',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Number' => 'isis-adjacency-reject',
                              'Description' => 'The alarm is raised when connection to peer router is rejected. The alarm is cleared when the ISIS protocol or the ISIS interface or the ISIS interface for a level or the IP interface is shutdown or when the ISIS configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = ISIS Adjacency Index (non zero value in which the Virtual Index can not overlap between the Adjacency Down and the Adjacency Reject alarms; to be used as Index2 when manually clearing the alarm) Additional Info contains:  ifName     Note: May require MANUAL clearing.'
                            },
                     '3' => {
                              'Severity' => 'Crit',
                              'Repair' => 'Check ISIS configuration.',
                              'Type' => 'IHUB ISIS',
                              'CliName' => 'isis-instance-down',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when ISIS is down. The alarm is cleared when the ISIS instance is restarted or when the ISIS configuration is deleted. Index2 = 0',
                              'Number' => 'isis-instance-down'
                            }
                   },
          '63' => {
                    '2' => {
                             'Number' => 'ont-svc-lan-loss-sig',
                             'Description' => 'Loss of signal on an Ethernet port interface (i.e no carrier). This is actually the OMCI LAN-LOS alarm on the PPTP Ethernet UNI Managed Entity.  It is directly related to the LAN Link LED on the ONT.',
                             'ServiceAffecting' => 'Y',
                             'CliName' => 'ont-svc-lan-loss-sig',
                             'Class' => 'Comm',
                             'Severity' => 'Ind',
                             'Type' => 'ONT Services LAN',
                             'Repair' => 'Determine why no Ethernet signal on Ethernet port.'
                           },
                    '1' => {
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the LAN service.',
                             'Number' => 'ont-svc-lan-mismatch',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Equ',
                             'CliName' => 'ont-svc-lan-mismatch',
                             'Repair' => 'The provisioned LAN Service was rejected by the ONT during OMCI configuration requests. Verify LAN service capability of ONT. Restart ONT to see if problem persists, or delete unsupported LAN service port.',
                             'Type' => 'ONT Services LAN',
                             'Severity' => 'Min'
                           },
                    '4' => {
                             'CliName' => 'ont-svc-enet-poos',
                             'Class' => 'Equ',
                             'Severity' => 'Min',
                             'Repair' => 'To clear, reduce the planned number of Ethernet ports.',
                             'Type' => 'ONT Services LAN',
                             'Description' => 'The UNI is out of service because the planned number of ethernet ports is more than the actual number of ethernet ports of a plug-in ONT Card.',
                             'Number' => 'ont-svc-enet-poos',
                             'ServiceAffecting' => 'Y'
                           }
                  },
          '207' => {
                     '3' => {
                              'Repair' => '-',
                              'Type' => 'Bulk Sync',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'bsf-pon',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The bulk synchronization for application PON failed',
                              'Number' => 'bsf-pon'
                            },
                     '2' => {
                              'Number' => 'bsf-dhcpv6',
                              'Description' => 'The bulk synchronization for application DHCPv6 failed',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Equ',
                              'CliName' => 'bsf-dhcpv6',
                              'Type' => 'Bulk Sync',
                              'Repair' => '-',
                              'Severity' => 'Min'
                            },
                     '6' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'bsf-igmp',
                              'Description' => 'The bulk synchronization for application IGMP failed (applicable from 4.4.01 onwards)',
                              'Type' => 'Bulk Sync',
                              'Repair' => '-',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'bsf-igmp'
                            },
                     '1' => {
                              'Class' => 'Equ',
                              'CliName' => 'bsf-dhcpv4',
                              'Type' => 'Bulk Sync',
                              'Repair' => '-',
                              'Severity' => 'Min',
                              'Number' => 'bsf-dhcpv4',
                              'Description' => 'The bulk synchronization for application DHCPv4 failed',
                              'ServiceAffecting' => 'Y'
                            },
                     '5' => {
                              'Description' => 'The bulk synchronization for application QOS failed',
                              'Number' => 'bsf-qos',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'bsf-qos',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Repair' => '-',
                              'Type' => 'Bulk Sync'
                            },
                     '7' => {
                              'Class' => 'Equ',
                              'CliName' => 'bsf-lxfwd',
                              'Type' => 'Bulk Sync',
                              'Repair' => '-',
                              'Severity' => 'Min',
                              'Description' => 'The bulk synchronization for application LXFWD failed.',
                              'Number' => 'bsf-lxfwd',
                              'ServiceAffecting' => 'Y'
                            },
                     '4' => {
                              'Severity' => 'Min',
                              'Repair' => '-',
                              'Type' => 'Bulk Sync',
                              'CliName' => 'bsf-vbridge',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'bsf-vbridge',
                              'Description' => 'The bulk synchronization for application VLAN Bridge Management failed'
                            }
                   },
          '176' => {
                     '2' => {
                              'Description' => 'The alarm is raised when: - the number of multicast routes for this virtual router has reached or exceeded the maximum configured number   The alarm is cleared when: - the number of multicast routes for this virtual router has dropped below the mid threshold - the number of multicast routes for this virtual router has dropped below the maximum ( no mid configured ) - PIM service is shutdown. Mid threshold when configured at CLI = Max Routes * Max Routes Threshold Percentage.  Mid threshold when using SNMP is set directly using vRtrMcastMidRouteThreshold.  After clearing, the alarm can only be regenerated after a time-out.  This time-out is 10 minutes (i.e. default value of vRtrRouteThresholdSoakTime). After the timeout, the alarm is raised immediately in case the condition to raise the alarm is met. Index2 = not applicable Additional Info contains: vRtrId',
                              'Number' => 'pim-max-mcroutes',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'pim-max-mcroutes',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the number of (S,G),(*,G) joins received from the network and user side. Consider creating at network side a join policy to restrict accepted joins. Consider to restrict the allowed groups from the user.  Increase the number of maximum routes, but take into account that replication resources are limited to 4K and shared with next L2 services: one per VPLS for flooding and one per (S,G)/(*,G) for VPLS/V-VPLS igmp snooping.',
                              'Type' => 'IHUB PIM'
                            },
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'pim-neighbor-down',
                              'Description' => 'The alarm is raised when: Hold timer expires Error in processing hello message   The alarm is cleared when: The PIM neighbour is re-established (correct hello message received) PIM interface is admin down PIM node is admin down Interface is removed  Manual Clearing must be foreseen.  Index2 = neighbor idx  Additional Info contains:  ItfName,NeighborIpAddress   vRtrId,vrtrIfIndex,vrtrPimNgIfNeighborAddressType,vrtrPimNgIfNeighborAddress',
                              'Repair' => 'Check status of peer nodes, if belonging to same operator domain. Then do corrective actions on peer node. Change network topology if peer nodes can not be corrected. Check PIM configurations to see if there is any mismatch',
                              'Type' => 'IHUB PIM',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'pim-neighbor-down'
                            }
                   },
          '222' => {
                     '1' => {
                              'Type' => 'IHUB ETH-RING',
                              'Repair' => 'Check the if the port or lag on which the path is configured  is operational down or if the corresponding path-mep has encountered a ccm-failure. If the port / lag is oper-up and there  is no ccm failure for the path-mep,then the Eth-Ring-Path is blocked due to normal protocol functionality,in this case no action is required.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'eth-ring-path-block',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The alarm is raised when eth-ring path forward state changes to blocking.  The alarm is cleared when: the eth-ring path forward state changes to forwarding, the eth-ring path is administratively shutdown, the eth-ring instance is administratively shutdown. Note:  Manual clearing is not supported.',
                              'Number' => 'eth-ring-path-block'
                            }
                   },
          '146' => {
                     '3' => {
                              'CliName' => 'vpls-fdb-limit',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'A condition meaning the number of MAC addresses being learned for a vVPLS service instance is nearing or has exceeded a configured table size limit.   Possible reasons: Too many subscriber MACs for the configured service. Possible Solutions: 1. Increase the v-VPLS FDB Table size, 2. Check Subscriber\'s Gateway to see if in Bridge mode when it should be in router mode, 3. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port (if feature supported) , 4. Check Aggregation Network that connects multiple Access Nodes together is operating in split horizon L2 forwarding. If not, then the Access Node may also be learning subscriber MACs from another Access Node, 5. If subtending off of a Hub Access node, make sure the Hub node\'s port connected to the subtended Access Node is configured as Residential. If not, then the subtended Access Node may also be learning subscriber MACs from the Hub Access node.',
                              'Type' => 'IHUB VPLS',
                              'Number' => 'vpls-fdb-limit',
                              'Description' => 'The alarm is raised when the number of MAC address entries in the FIB reaches or exceeds the high watermark specified for the service site (i.e. number of MAC addresses being learned for a v-VPLS service instance is nearing or has exceeded a configured table size limit). Possible reasons: Too many subscriber MACs for configured service. The alarm clears when the number of MAC addresses entries in the FIB drops below the low watermark specified for the service site or when the VPLS service is shutdown.  Index 2 = 0',
                              'ServiceAffecting' => 'Y'
                            },
                     '4' => {
                              'Number' => 'vpls-self-duplic-mac',
                              'Description' => 'The alarm is raised when on a SAP of a VPLS service a Self Duplicate MAC is detected.  The alarm is cleared when no Self Duplicate MAC is present after expiry of the 5 minutes ageing timer. Index2 = Duplicate MAC index (fadDupMacIndex: non zero value in which the index can not overlap between VPLS (Self) Dup Mac alarms) Additional Info contains:  MAC,DupPort,DupVlan,Port,Vlan, [CVlan],,    Note: Port and Vlan value is not relevant (void) and will not be provided.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'vpls-self-duplic-mac',
                              'Type' => 'IHUB VPLS',
                              'Repair' => 'Disable responsible user-side ports involved in the Duplicate MAC alarm in this network element or in the surrounding network elements.  Use IACM Forwarding Data Base of these network elements to identify responsible user-side ports. Re-enable port when alarm is cleared after a timeout. Try to identify the source of DOS attack, and remove from the network.',
                              'Severity' => 'Min'
                            },
                     '1' => {
                              'Description' => 'The alarm is raised for a VPLS service when the size of the Multicast FIB Table has reached the high watermark. This alarm is cleared when the size of the Multicast FIB Table drops below the low watermark. The alarm is also cleared when the VPLS service or igmp-snooping is shutdown. Index2 = 0',
                              'Number' => 'vpls-mfib-limit',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'vpls-mfib-limit',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'IHUB VPLS',
                              'Repair' => 'Redimensioning of the node required; In case of wholesale, administrative actions with the customer of the VPLS required.'
                            },
                     '5' => {
                              'Type' => 'IHUB VPLS',
                              'Repair' => 'Disable responsible user-side ports involved in the Duplicate MAC alarm in this network element or in the surrounding network elements.  Use IACM Forwarding Data Base of these network elements to identify responsible user-side ports. Re-enable port when alarm is cleared after a timeout. Try to identify the source of DOS attack, and remove from the network.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'vpls-sdp-self-dup-mac',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when on a SDPbinding of a VPLS service a Self Duplicate MAC is detected.  The alarm is cleared when no Self Duplicate MAC is present after expiry of the 5 minutes ageing timer. Index2 = Duplicate MAC index (fadDupMacIndex: non zero value in which the index can not overlap between VPLS (Self) Dup Mac alarms) Additional Info contains: \\""MAC,,,,,,DupSDPbindId\\""',
                              'Number' => 'vpls-sdp-self-dup-mac'
                            },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => '-  The alarm is raised when on a residential SAP of a VPLS service a MAC is detected which is already learned or statically configured on a regular SAP or SDP binding.  The alarm is cleared after expiry of the 5 minutes ageing timer  or when the VPLS service or the residential SAP or the residential port/lag where the MAC was owned is shutdown. On clearance of the alarm after the expiry of ageing timer, the alarm will be raised again, if the duplicate MAC continues to be detected. Index2 = Duplicate MAC index  (fadDupMacIndex: non zero value in which the index can not overlap between VPLS (Self) Dup Mac alarms) ) Additional Info contains:  Content when Port field is present  MAC,DupPort,DupVlan,Port,Vlan,[CVlan],,     Content when Port field is not present  MAC,DupPort,DupVlan,,,,SDPBindId,',
                              'Number' => 'vpls-duplicate-mac',
                              'Type' => 'IHUB VPLS',
                              'Repair' => 'Disable responsible user-side ports involved in the Duplicate MAC alarm in this network element or in the surrounding network elements.  Use IACM Forwarding Data Base of these network elements to identify responsible user-side ports. Re-enable port when alarm is cleared after a timeout. Try to identify the source of DOS attack, and remove from the network.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'vpls-duplicate-mac'
                            }
                   },
          '242' => {
                     '20' => {
                               'Class' => 'Comm',
                               'CliName' => 'emergency-call-sec',
                               'Repair' => 'When emergency call finish, it will be cleared',
                               'Type' => 'SIP Secondary Termination',
                               'Severity' => 'Min',
                               'Description' => 'Emergency call is ongoing. Additional info: secondary SIP termination. When emergency call finish, it will be cleared.',
                               'Number' => 'emergency-call-sec',
                               'ServiceAffecting' => 'N'
                             },
                     '15' => {
                               'Class' => 'Comm',
                               'CliName' => 'subs-srvfailresp-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check SIP server',
                               'Severity' => 'Maj',
                               'Number' => 'subs-srvfailresp-sec',
                               'Description' => 'SIP subscribe failure, because of failure response from server. Additional info: secondary SIP termination.',
                               'ServiceAffecting' => 'Y'
                             },
                     '10' => {
                               'Number' => 'reg-srvfailresp-sec',
                               'Description' => 'SIP registration failure, because of failure response from server. Additional Info: secondary SIP termination: SIP error response received from the registrar server.',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'reg-srvfailresp-sec',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check SIP server'
                             },
                     '19' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP subscribe initial failure, because of message timeout. Additional info: secondary SIP termination.',
                               'Number' => 'subs-inittimeout-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check network',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'subs-inittimeout-sec'
                             },
                     '12' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'inv-auth-sec',
                               'Description' => 'SIP invite failure, because of authenticate failure. Additional info: secondary SIP termination.',
                               'Severity' => 'Maj',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check auth element',
                               'CliName' => 'inv-auth-sec',
                               'Class' => 'Comm'
                             },
                     '11' => {
                               'Severity' => 'Maj',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check domain name',
                               'CliName' => 'inv-domainname-sec',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP invite failure, because of resolve domain name failure. Additional info: secondary SIP termination.',
                               'Number' => 'inv-domainname-sec'
                             },
                     '18' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP subscribe refresh failure, because of message timeout. Additional info: secondary SIP termination.',
                               'Number' => 'subs-refreshfail-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check network',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'subs-refreshfail-sec'
                             },
                     '9' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'SIP registration failure, because of message timeout. Additional info: secondary SIP termination.',
                              'Number' => 'reg-timeout-sec',
                              'Severity' => 'Maj',
                              'Repair' => 'Check network',
                              'Type' => 'SIP Secondary Termination',
                              'CliName' => 'reg-timeout-sec',
                              'Class' => 'Comm'
                            },
                     '16' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP subscribe failure, because of resolve domain name failure. Additional info: secondary SIP termination.',
                               'Number' => 'subs-domainname-sec',
                               'Severity' => 'Maj',
                               'Repair' => 'Check domain name',
                               'Type' => 'SIP Secondary Termination',
                               'CliName' => 'subs-domainname-sec',
                               'Class' => 'Comm'
                             },
                     '13' => {
                               'Repair' => 'Check network',
                               'Type' => 'SIP Secondary Termination',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'inv-timeout-sec',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'inv-timeout-sec',
                               'Description' => 'SIP invite failure, because of message timeout. Additional info: secondary SIP termination.'
                             },
                     '7' => {
                              'Description' => 'SIP registration failure, because of resolve domain name failure. Additional info: secondary SIP termination.',
                              'Number' => 'reg-domainname-sec',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'reg-domainname-sec',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'SIP Secondary Termination',
                              'Repair' => 'Check domain name'
                            },
                     '14' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'inv-srvfailresp-sec',
                               'Description' => 'SIP invite failure, because of failure response from server. Additional info: secondary SIP termination.',
                               'Severity' => 'Maj',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check SIP server',
                               'CliName' => 'inv-srvfailresp-sec',
                               'Class' => 'Comm'
                             },
                     '8' => {
                              'Description' => 'SIP registration failure, because of authenticate failure. Additional info: secondary SIP termination.',
                              'Number' => 'reg-auth-sec',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'reg-auth-sec',
                              'Repair' => 'Check auth element',
                              'Type' => 'SIP Secondary Termination',
                              'Severity' => 'Maj'
                            },
                     '17' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Check auth element',
                               'Type' => 'SIP Secondary Termination',
                               'CliName' => 'subs-auth-sec',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'subs-auth-sec',
                               'Description' => 'SIP subscribe failure, because of authenticate failure. Additional info: secondary SIP termination.'
                             }
                   },
          '217' => {
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Alarm is raised when the  internal alarm table has overflowed. If the alarm table is full, newly raised higher severity alarms will push out lower severity alarms from the table. To minimize the chance to be pushed out, the severity for this alarm is set to critical  The alarm  is cleared when sufficient free entries.',
                              'Number' => 'alrm-tbl-overflow',
                              'Type' => 'Alarm Table',
                              'Repair' => 'Change the alarm severity to ignore for alarms of no interest.',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'alrm-tbl-overflow'
                            }
                   },
          '201' => {
                     '3' => {
                              'Number' => 'ip-assign-fail',
                              'Description' => 'Ip pool is empty, new dhcp client can not get ip address.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Proc',
                              'CliName' => 'ip-assign-fail',
                              'Repair' => 'No specific advise.',
                              'Type' => 'AI Platform',
                              'Severity' => 'Maj'
                            }
                   },
          '142' => {
                     '2' => {
                              'Class' => 'Comm',
                              'CliName' => 'l2fw-stp-root-guard',
                              'Repair' => 'A condition whereby the system has detected a STP root-guard violation.  When root guard is enabled for the access interface, this condition can occur when a port that has STP enabled is attempting to become root (has a better STP priority vector).Possible reasons: 1, STP Peers are indicating they have higher Bridge address or priority.Possible Solutions: 1. Configure STP Peers to have a lower Bridge Priority. 2. Check for possible spoofing by untrusted equipment that is attempting to become Root via the alarmed port.',
                              'Type' => 'IHUB L2FWD',
                              'Severity' => 'Min',
                              'Description' => 'The alarm is raised when there is an STP root-guard violation. This can occur only when root guard is enabled for the access interface.  It happens when a port/lag has STP enabled and is attempting to become root (has a better STP priority vector). The alarm is cleared when the m-VPLS service or the STP or the STP SAP or the port/lag is shutdown. Otherwise it needs manual clearing by the operator. Possible reasons: 1. STP Peers are indicating they have higher Bridge address or priority  Note: May require MANUAL clearing.',
                              'Number' => 'l2fw-stp-root-guard',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'Description' => 'The alarm is raised when an STP exception condition is present. It is cleared when the STP exception condition no longer exists or when the m-VPLS service or the STP or the STP SAP or the port/lag is shutdown. A condition detected by STP on a port/lag. Possible reasons:detection of a topology loop.',
                              'Number' => 'l2fw-stp-exception',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'l2fw-stp-exception',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB L2FWD',
                              'Repair' => 'A condition detected by STP on a port. Possible reasons: detection of a topology loop. Possible solutions: Check STP Peer to see if misconfigured to flood BPDUs, and its Ethernet ports are cabled together.'
                            }
                   },
          '98' => {
                    '7' => {
                             'Type' => 'SIP User Agent',
                             'Repair' => 'Check the configuration of the DHCP server.',
                             'Severity' => 'Crit',
                             'Class' => 'Comm',
                             'CliName' => 'dhcp-inv-srv',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'The address in DHCP reply is invalid for the SIP user agent.',
                             'Number' => 'dhcp-inv-srv'
                           },
                    '6' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'dhcp-no-srv',
                             'Description' => 'The address in DHCP reply is NULL for the SIP user agent.',
                             'Severity' => 'Crit',
                             'Type' => 'SIP User Agent',
                             'Repair' => 'Check the configuration of the DHCP server.',
                             'CliName' => 'dhcp-no-srv',
                             'Class' => 'Comm'
                           },
                    '5' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'The DHCP server is unreachable on this board.',
                             'Number' => 'dhcp-unreach',
                             'Severity' => 'Crit',
                             'Repair' => 'Check the link between ISAM and the DHCP server.',
                             'Type' => 'SIP User Agent',
                             'CliName' => 'dhcp-unreach',
                             'Class' => 'Comm'
                           }
                  },
          '3' => {
                   '15' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Board is planned, no board is detected, and no board has been detected since it is planned. This alarm is applicable for all board types: NT, LSM, ACU board.',
                             'Number' => 'board-instl-missing',
                             'Repair' => 'Insert board.',
                             'Type' => 'PlugInUnit',
                             'Severity' => 'Min',
                             'Class' => 'Equ',
                             'CliName' => 'board-instl-missing'
                           },
                   '30' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'The LT board or NTIO (FNIO-D) board has reset (Alarm ON followed by an Alarm OFF) or there is a communication failure (Alarm ON).',
                             'Number' => 'board-reset-cf',
                             'Repair' => 'Check cabling if alarm is persistent. If alarm toggles frequently the board will go in Board Reset Protection mode (alarm 3,17) and will be powered down.',
                             'Type' => 'PlugInUnit',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'board-reset-cf'
                           },
                   '28' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'Applicable for SEM only. Power to the external power source failed. SEM is running battery powered. Applicable to -48V powered variants of SEMS only.',
                             'Number' => 'sem-power-fail',
                             'Type' => 'PlugInUnit',
                             'Repair' => 'Check power to the external power supply.',
                             'Severity' => 'Crit',
                             'Class' => 'Equ',
                             'CliName' => 'sem-power-fail'
                           },
                   '12' => {
                             'Class' => 'Equ',
                             'CliName' => 'temp-shutdown',
                             'Repair' => 'Check ambient temperature. Check operation of fans. Check board.',
                             'Type' => 'PlugInUnit',
                             'Severity' => 'Maj',
                             'Number' => 'temp-shutdown',
                             'Description' => 'Board has powered itself off due to too high temperature. This alarm is applicable for LSMs and NTIO (NCNC-G/F, FNIO-D).',
                             'ServiceAffecting' => 'Y'
                           },
                   '16' => {
                             'CliName' => 'board-init',
                             'Class' => 'Equ',
                             'Severity' => 'Maj',
                             'Repair' => 'Force Cold reset of the board and if this fails again, repair the board',
                             'Type' => 'PlugInUnit',
                             'Description' => 'A board initialization failure has been detected. This alarm is applicable for LSM and ITSC boards.',
                             'Number' => 'board-init',
                             'ServiceAffecting' => 'Y'
                           },
                   '3' => {
                            'Description' => 'Board detected, but its actual board-type is either unknown or it differs from the planned board-type. This alarm is applicable for all board-types: NT, NTIO, LSM, ACU board.',
                            'Number' => 'board-mismatch',
                            'ServiceAffecting' => 'N',
                            'Class' => 'Equ',
                            'CliName' => 'board-mismatch',
                            'Type' => 'PlugInUnit',
                            'Repair' => 'NoRepairAction',
                            'Severity' => 'Min'
                          },
                   '4' => {
                            'Type' => 'PlugInUnit',
                            'Repair' => 'Check configuration. Download software. Wait for the SW download from the server to be completed.',
                            'Severity' => 'Maj',
                            'Class' => 'Equ',
                            'CliName' => 'waiting-for-sw',
                            'ServiceAffecting' => 'N',
                            'Number' => 'waiting-for-sw',
                            'Description' => 'This alarm will be raised when the system is not able to download all the applicable SW files (supported by the active OSWP) towards the board. This alarm is applicable to LSM, NTIO and ITSC boards. The following situations can be distinguished. 1. The board belongs to a board type that is not supported by the active OSWP. 2. The detected board belongs to a board type that is supported by the active OSWP but one or more of the applicable SW files are not available anymore on the file disk of the NT.'
                          },
                   '29' => {
                             'Severity' => 'Crit',
                             'Type' => 'PlugInUnit',
                             'Repair' => 'Check for excessive voltage drop on RFT-V power feed.',
                             'CliName' => 'sem-ups-fail',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'sem-ups-fail',
                             'Description' => 'Applicable for SEMs only. External power supply voltage has fallen to a dangerously low level.'
                           },
                   '8' => {
                            'Type' => 'PlugInUnit',
                            'Repair' => 'Check fans and restart board.  In remote boxes, check the fan dust filter as well.',
                            'Severity' => 'Maj',
                            'Class' => 'Equ',
                            'CliName' => 'temp-exceeded',
                            'ServiceAffecting' => 'N',
                            'Description' => 'Temperature threshold on board exceeded. This alarm is applicable for NT, LSM and NTIO (NCNC-G/F, FNIO-D) boards.  In remote boxes, the cause might be a dirty fan dust filter.',
                            'Number' => 'temp-exceeded'
                          },
                   '31' => {
                             'Type' => 'PlugInUnit',
                             'Repair' => 'Check SHUB uplink cable for any removal or for any loose contacts.',
                             'Severity' => 'Crit',
                             'Class' => 'Equ',
                             'CliName' => 'shub-uplink',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'shub-uplink',
                             'Description' => 'This alarm is generated when the SHUB uplink is broken, and it will be forwarded to the NT and further to the ACU.'
                           },
                   '14' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'board-missing',
                             'Description' => 'Board is planned, no board is detected, but a board has been detected at least once since it is planned. This alarm is applicable for all board types: NT, NTIO, LSM, ACU board, EDSE, SATU.',
                             'Severity' => 'Maj',
                             'Repair' => 'Check board presence.',
                             'Type' => 'PlugInUnit',
                             'CliName' => 'board-missing',
                             'Class' => 'Equ'
                           }
                 },
          '250' => {
                     '1' => {
                              'CliName' => 'fcs-thresh-exceed',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Type' => 'LT backplane port',
                              'Repair' => 'Change to another FELT-B board. Disabling 40GKR4 for the slot will be supported from R6203 onwards.',
                              'Description' => 'LT backplane port FCS errors have occurred, and the FCS auto-recovery counter exceeds the threshold.',
                              'Number' => 'fcs-thresh-exceed',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '150' => {
                     '3' => {
                              'Class' => 'Comm',
                              'CliName' => 'link-conf-mismatch',
                              'Repair' => 'Indicates SFP or SFP+ type does not match the planned speed and/or auto-negotiation for the port. Either reconfigure the planned speed and/or the auto-negotiation to match the current speed and auto-negotiation, or reconfigure external device to match current configured speed and auto-negotiation.',
                              'Type' => 'IHUB EthPort',
                              'Severity' => 'Maj',
                              'Description' => 'The inserted SFP or SFP+ type does not match the planned speed and/or auto-negotiation for the port. The alarm is cleared when the planned speed and auto-negotiation matches the inserted SFP or SFP+ type or when the administrative state of the port is down or when the SFP or SFP+ is extracted.',
                              'Number' => 'link-conf-mismatch',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'CliName' => 'link-down',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Type' => 'IHUB EthPort',
                              'Repair' => 'Check the physical Ethernet link.',
                              'Number' => 'link-down',
                              'Description' => 'The alarm is raised when the ethernet link is down. The alarm is cleared when the ethernet link is up again. Note: Associated equipment bus link failures are integrated into Alarmtype IHUB Equipment (151). For 10G faceplate ports, additional Info may contain one of the strings given below: 1. Local Fault, 2. Remote Fault 3. Local and Remote Fault.',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Failure to add a port to the Link Aggregation group. The alarm is cleared when the port is successfully added to the Link Aggregation group or when the LAG is shutdown or when the port is unconfigured from the LAG. Additional Info contains:  Reason    Possible reason strings are: - unknown - adminkey-mismatch - sysid-mismatch - lacp-passive-both-ends - link-down',
                              'Number' => 'link-lagport-add-fail',
                              'Repair' => '1. Retrieve alarms additional info to see failure reason string and correct.  Possible reasons are: Adminkey-mismatch Sysid-mismatch Lacp-passive-both-ends  Link-down - Check links Unknown - Contact Nokia Technical Assistance.',
                              'Type' => 'IHUB EthPort',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'link-lagport-add-fail'
                            }
                   },
          '237' => {
                     '1' => {
                              'CliName' => 'cust-alm1',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Number' => 'cust-alm1',
                              'Description' => 'HGU TR069 customized alarm 1.',
                              'ServiceAffecting' => 'N'
                            },
                     '23' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'cust-alm23',
                               'Description' => 'HGU TR069 customized alarm 23.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm23'
                             },
                     '12' => {
                               'Number' => 'cust-alm12',
                               'Description' => 'HGU TR069 customized alarm 12.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm12',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Severity' => 'Min'
                             },
                     '2' => {
                              'Number' => 'cust-alm2',
                              'Description' => 'HGU TR069 customized alarm 2.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Comm',
                              'CliName' => 'cust-alm2',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Severity' => 'Min'
                            },
                     '19' => {
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm19',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Severity' => 'Min',
                               'Number' => 'cust-alm19',
                               'Description' => 'HGU TR069 customized alarm 19.',
                               'ServiceAffecting' => 'N'
                             },
                     '25' => {
                               'CliName' => 'cust-alm25',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Description' => 'HGU TR069 customized alarm 25.',
                               'Number' => 'cust-alm25',
                               'ServiceAffecting' => 'N'
                             },
                     '15' => {
                               'Number' => 'cust-alm15',
                               'Description' => 'HGU TR069 customized alarm 15.',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'cust-alm15',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '24' => {
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm24',
                               'ServiceAffecting' => 'N',
                               'Number' => 'cust-alm24',
                               'Description' => 'HGU TR069 customized alarm 24.'
                             },
                     '27' => {
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm27',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Severity' => 'Min',
                               'Number' => 'cust-alm27',
                               'Description' => 'HGU TR069 customized alarm 27.',
                               'ServiceAffecting' => 'N'
                             },
                     '31' => {
                               'Severity' => 'Min',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'CliName' => 'cust-alm31',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'HGU TR069 customized alarm 31.',
                               'Number' => 'cust-alm31'
                             },
                     '29' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'HGU TR069 customized alarm 29.',
                               'Number' => 'cust-alm29',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm29'
                             },
                     '13' => {
                               'Number' => 'cust-alm13',
                               'Description' => 'HGU TR069 customized alarm 13.',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'cust-alm13',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '22' => {
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm22',
                               'ServiceAffecting' => 'N',
                               'Number' => 'cust-alm22',
                               'Description' => 'HGU TR069 customized alarm 22.'
                             },
                     '9' => {
                              'Class' => 'Comm',
                              'CliName' => 'cust-alm9',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Severity' => 'Min',
                              'Description' => 'HGU TR069 customized alarm 9.',
                              'Number' => 'cust-alm9',
                              'ServiceAffecting' => 'N'
                            },
                     '18' => {
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm18',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Severity' => 'Min',
                               'Number' => 'cust-alm18',
                               'Description' => 'HGU TR069 customized alarm 18.',
                               'ServiceAffecting' => 'N'
                             },
                     '16' => {
                               'Severity' => 'Min',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'CliName' => 'cust-alm16',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'HGU TR069 customized alarm 16.',
                               'Number' => 'cust-alm16'
                             },
                     '11' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'cust-alm11',
                               'Description' => 'HGU TR069 customized alarm 11.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm11'
                             },
                     '26' => {
                               'Severity' => 'Min',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'CliName' => 'cust-alm26',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Number' => 'cust-alm26',
                               'Description' => 'HGU TR069 customized alarm 26.'
                             },
                     '10' => {
                               'CliName' => 'cust-alm10',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Number' => 'cust-alm10',
                               'Description' => 'HGU TR069 customized alarm 10.',
                               'ServiceAffecting' => 'N'
                             },
                     '28' => {
                               'Description' => 'HGU TR069 customized alarm 28.',
                               'Number' => 'cust-alm28',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm28',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Severity' => 'Min'
                             },
                     '30' => {
                               'Class' => 'Comm',
                               'CliName' => 'cust-alm30',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Severity' => 'Min',
                               'Description' => 'HGU TR069 customized alarm 30.',
                               'Number' => 'cust-alm30',
                               'ServiceAffecting' => 'N'
                             },
                     '20' => {
                               'Severity' => 'Min',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'CliName' => 'cust-alm20',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Number' => 'cust-alm20',
                               'Description' => 'HGU TR069 customized alarm 20.'
                             },
                     '5' => {
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'cust-alm5',
                              'ServiceAffecting' => 'N',
                              'Number' => 'cust-alm5',
                              'Description' => 'HGU TR069 customized alarm 5.'
                            },
                     '14' => {
                               'CliName' => 'cust-alm14',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Number' => 'cust-alm14',
                               'Description' => 'HGU TR069 customized alarm 14.',
                               'ServiceAffecting' => 'N'
                             },
                     '17' => {
                               'CliName' => 'cust-alm17',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Number' => 'cust-alm17',
                               'Description' => 'HGU TR069 customized alarm 17.',
                               'ServiceAffecting' => 'N'
                             },
                     '8' => {
                              'Class' => 'Comm',
                              'CliName' => 'cust-alm8',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Severity' => 'Min',
                              'Number' => 'cust-alm8',
                              'Description' => 'HGU TR069 customized alarm 8.',
                              'ServiceAffecting' => 'N'
                            },
                     '6' => {
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'cust-alm6',
                              'ServiceAffecting' => 'N',
                              'Description' => 'HGU TR069 customized alarm 6.',
                              'Number' => 'cust-alm6'
                            },
                     '7' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'cust-alm7',
                              'Description' => 'HGU TR069 customized alarm 7.',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'cust-alm7'
                            },
                     '4' => {
                              'Severity' => 'Min',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'CliName' => 'cust-alm1',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Number' => 'cust-alm1',
                              'Description' => 'HGU TR069 customized alarm 4.'
                            },
                     '3' => {
                              'Severity' => 'Min',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'CliName' => 'cust-alm3',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Description' => 'HGU TR069 customized alarm 3.',
                              'Number' => 'cust-alm3'
                            },
                     '21' => {
                               'Number' => 'cust-alm21',
                               'Description' => 'HGU TR069 customized alarm 21.',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'cust-alm21',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                             }
                   },
          '134' => {
                     '11' => {
                               'Number' => 'bits-output-exceed',
                               'Description' => 'System QL of clock system is lower than QL threshold of T4 out (QL is lower, clock quality is worse).',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Equ',
                               'CliName' => 'bits-output-exceed',
                               'Repair' => 'System QL of clock system is lower than QL threshold of T4 out.',
                               'Type' => 'Sync',
                               'Severity' => 'Maj'
                             },
                     '9' => {
                              'Class' => 'Equ',
                              'CliName' => 'signal-efd',
                              'Repair' => 'Frequency deviation of input clock signal exceed the threshold of frequency monitoring.',
                              'Type' => 'Sync',
                              'Severity' => 'Maj',
                              'Number' => 'signal-efd',
                              'Description' => 'Frequency deviation of input clock signal exceed the threshold of frequency monitoring.',
                              'ServiceAffecting' => 'Y'
                            },
                     '3' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'bits-output-shutoff',
                              'Description' => 'System QL is lower than the configuration of the QL threshold for BITS-out, resulting in the shutoff of the BITS output. This alarm is only applicable for Enhanced Clock management.',
                              'Severity' => 'Crit',
                              'Type' => 'Sync',
                              'Repair' => 'The configuration implies that the BITS output has been shutoff because the overall System QL has become worse than the configured mimimum QL for BITS output. Note that when the system clock is in free-running (i.e. has never been locked on any external clock source since the last reset), the BITS output signal is shut down and this alarm will also be raised. To get it cleared, the system must have been locked on a valid external clock source, at least once since the last system reset.',
                              'CliName' => 'bits-output-shutoff',
                              'Class' => 'Equ'
                            },
                     '7' => {
                              'Severity' => 'Maj',
                              'Type' => 'Sync',
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for PON 8K timing reference. This could be due to a Loss of Signal. Note: this alarm is used for 7363 MX / 7367 SX.',
                              'CliName' => 'pon-8k-fail',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'pon-8k-fail',
                              'Description' => 'Failure or unavailability of the PON 8K source. This alarm is only applicable for Enhanced Clock management of 7363 MX / 7367 SX.'
                            },
                     '4' => {
                              'CliName' => 'ieee1588-fail',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'Sync',
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for the corresponding IEEE1588 timing reference.',
                              'Number' => 'ieee1588-fail',
                              'Description' => 'Failure or unavailability of the IEEE1588 timing source. This alarm is only applicable for Enhanced Clock management.',
                              'ServiceAffecting' => 'Y'
                            },
                     '13' => {
                               'CliName' => 'holdover',
                               'Class' => 'Equ',
                               'Severity' => 'Maj',
                               'Type' => 'Sync',
                               'Repair' => 'DPLL is in the holdover mode.',
                               'Number' => 'holdover',
                               'Description' => 'DPLL is in the holdover mode.',
                               'ServiceAffecting' => 'Y'
                             },
                     '8' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'signal-loss',
                              'Description' => 'Loss of clock signal.',
                              'Type' => 'Sync',
                              'Repair' => 'Check whether clock signal is connected or not.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'signal-loss'
                            },
                     '6' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Failure or unavailability of the IEEE1588 hybrid mode ToD source. This alarm is only applicable for Enhanced Clock management.',
                              'Number' => 'ieee1588-hybrid-fail',
                              'Severity' => 'Maj',
                              'Type' => 'Sync',
                              'Repair' => 'Connect 1588 resource and try to sync with hybrid mode.',
                              'CliName' => 'ieee1588-hybrid-fail',
                              'Class' => 'Equ'
                            },
                     '14' => {
                               'Type' => 'Sync',
                               'Repair' => 'Loss timing information due to LOS and EFD, clock system is in the holdover mode.',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'lti',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'lti',
                               'Description' => 'Loss timing information due to LOS and EFD.'
                             },
                     '5' => {
                              'Class' => 'Equ',
                              'CliName' => 'gnss-fail',
                              'Type' => 'Sync',
                              'Repair' => 'Check the peer equipment and connection between the alarming equipment and the ISAM for the corresponding GNSS timing reference interface. If the peer equipment is right connected, then the alarm is removed.',
                              'Severity' => 'Maj',
                              'Description' => 'Failure or unavailability of the GNSS ToD source. This alarm is only applicable for Enhanced Clock management.',
                              'Number' => 'gnss-fail',
                              'ServiceAffecting' => 'Y'
                            },
                     '15' => {
                               'Class' => 'Equ',
                               'CliName' => 'tod-reference-fail',
                               'Repair' => 'Check all timing ToD references. If GNSS is nominated as external timing ToD input, check the signals at the GNSS inputs. If IEEE1588 is nominated as external timing ToD input, check the IEEE1588 ToD state.',
                               'Type' => 'Sync',
                               'Severity' => 'Crit',
                               'Number' => 'tod-reference-fail',
                               'Description' => 'System has been configured to work in autonomous mode and timing ToD is either in holdover mode or in free-run mode since all external timing ToD references are in failure.',
                               'ServiceAffecting' => 'Y'
                             },
                     '10' => {
                               'Severity' => 'Maj',
                               'Type' => 'Sync',
                               'Repair' => 'SSM of syncE timing source is lost.',
                               'CliName' => 'esmc-loss',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SSM of syncE timing source is lost.',
                               'Number' => 'esmc-loss'
                             },
                     '12' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Input timing clock QL is lower than QL threshold of input SyncE clock (when SSM enable, QL threshold is available, BITS not support).',
                               'Number' => 'ql-input-exceed',
                               'Repair' => 'Input timing clock QL is higher than QL threshold of input SyncE clock.',
                               'Type' => 'Sync',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'ql-input-exceed'
                             },
                     '2' => {
                              'Type' => 'Sync',
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for the timing reference for the specified synchronous Ethernet port. This could be due to a Loss Of Signal, or the Frequency has deviated beyond the capture range of 4.7 ppm or the received SSM-QL value is below the minimum value that has been configured by the operator for allowing this source.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'synce-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Failure or unavailability of the SyncE timing source. This alarm is only applicable for Enhanced Clock management.',
                              'Number' => 'synce-fail'
                            },
                     '1' => {
                              'CliName' => 'bits-fail',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'Sync',
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for the corresponding BITS timing reference.  Check that there is no Alarm Indication Signal (AIS) on the corresponding BITS input.',
                              'Number' => 'bits-fail',
                              'Description' => 'Failure or unavailability of the BITS timing source. This alarm is only applicable for Enhanced Clock management.',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '120' => {
                     '1' => {
                              'Severity' => 'Maj',
                              'Repair' => '1. Check receive signal at NT and connectivity to video source. 2. If alarm at LT MCSRC, verify provisioning and LT equipment operational state. 3. If Multicast Source no longer in use, deprovision MCAST service.',
                              'Type' => 'MCSRC',
                              'CliName' => 'mcsrc-stream-lost',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Multicast Video Stream lost. This alarm is generated at LT.',
                              'Number' => 'mcsrc-stream-lost'
                            }
                   },
          '95' => {
                    '1' => {
                             'Class' => 'QOS',
                             'CliName' => 'olt-ont-tc-err-frag-tc',
                             'Repair' => '1. Check Receive PON signal at OLT. 2. Check Transmit PON signal at ONT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.',
                             'Type' => 'OLT ONT TC TCA',
                             'Severity' => 'Warn',
                             'Number' => 'olt-ont-tc-err-frag-tc',
                             'Description' => 'OLT Near End (receive at OLT) number of an ONT\'s unforwarded GEM Fragments due to Header Errors or Unavailable Resources Threshold Crossing Alert.',
                             'ServiceAffecting' => 'N'
                           }
                  },
          '231' => {
                     '10' => {
                               'Number' => 'sfu-sup2-temp-lwarn',
                               'Description' => 'Temperature is lower than warn threshold.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup2-temp-lwarn',
                               'Repair' => 'Check and increase ONT SFP temperature.',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Severity' => 'Warn'
                             },
                     '1' => {
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup2-temp-low',
                              'Repair' => 'Check and increase ONT SFP temperature.',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Severity' => 'Min',
                              'Description' => 'Temperature is lower than low threshold.',
                              'Number' => 'sfu-sup2-temp-low',
                              'ServiceAffecting' => 'N'
                            },
                     '12' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Voltage is lower than warn threshold.',
                               'Number' => 'sfu-sup2-volt-lwarn',
                               'Severity' => 'Warn',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP voltage.',
                               'CliName' => 'sfu-sup2-volt-lwarn',
                               'Class' => 'Equ'
                             },
                     '2' => {
                              'Description' => 'Voltage is lower than low threshold.',
                              'Number' => 'sfu-sup2-volt-low',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'sfu-sup2-volt-low',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Repair' => 'Check and increase ONT SFP voltage.',
                              'Type' => 'SFU ONT General Supplemental 2'
                            },
                     '13' => {
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup2-bias-hwarn',
                               'Repair' => 'Check and decrease ONT SFP bias.',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Severity' => 'Warn',
                               'Number' => 'sfu-sup2-bias-hwarn',
                               'Description' => 'Bias is higher than warn threshold.',
                               'ServiceAffecting' => 'N'
                             },
                     '4' => {
                              'Repair' => 'Check and increase ONT SFP bias.',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup2-bias-low',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Bias is lower than lower threshold.',
                              'Number' => 'sfu-sup2-bias-low'
                            },
                     '7' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-sup2-tx-hwarn',
                              'Description' => 'Tx power is higher than warn threshold.',
                              'Severity' => 'Warn',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'CliName' => 'sfu-sup2-tx-hwarn',
                              'Class' => 'Equ'
                            },
                     '5' => {
                              'Repair' => 'Check and decrease ONT SFP Rx power.',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Severity' => 'Warn',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup2-rx-hwarn',
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-sup2-rx-hwarn',
                              'Description' => 'Rx power is higher than warn threshold.'
                            },
                     '14' => {
                               'Description' => 'Bias is lower than warn threshold.',
                               'Number' => 'sfu-sup2-bias-lwarn',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'sfu-sup2-bias-lwarn',
                               'Class' => 'Equ',
                               'Severity' => 'Warn',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP bias.'
                             },
                     '8' => {
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Severity' => 'Warn',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup2-tx-lwarn',
                              'ServiceAffecting' => 'N',
                              'Number' => 'sfu-sup2-tx-lwarn',
                              'Description' => 'Tx power is lower than warn threshold.'
                            },
                     '6' => {
                              'CliName' => 'sfu-sup2-rx-lwarn',
                              'Class' => 'Equ',
                              'Severity' => 'Warn',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Rx power.',
                              'Number' => 'sfu-sup2-rx-lwarn',
                              'Description' => 'Rx power is lower than warn threshold.',
                              'ServiceAffecting' => 'N'
                            },
                     '11' => {
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Severity' => 'Warn',
                               'Class' => 'Equ',
                               'CliName' => 'sfu-sup2-volt-hwarn',
                               'ServiceAffecting' => 'N',
                               'Description' => 'Voltage is higher than warn threshold.',
                               'Number' => 'sfu-sup2-volt-hwarn'
                             },
                     '3' => {
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup2-tx-high',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Tx power is higher than high threshold.',
                              'Number' => 'sfu-sup2-tx-high'
                            },
                     '9' => {
                              'Number' => 'sfu-sup2-temp-hwarn',
                              'Description' => 'Temperature is higher than warn threshold.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'sfu-sup2-temp-hwarn',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP temperature.',
                              'Severity' => 'Warn'
                            }
                   },
          '216' => {
                     '2' => {
                              'Severity' => 'Crit',
                              'Repair' => 'Check MPLS admin status Check RSVP/MPLS  configuration  Check memory usage for RSVP/MPLS',
                              'Type' => 'IHUB RSVP',
                              'CliName' => 'rsvp-neighbor-down',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'rsvp-neighbor-down',
                              'Description' => 'The alarm is raised when the RSVP protocol Instance goes down.   The alarm is cleared when  .    RSVP protocol is restarted .    RSVP instance is shutdown   Index2 = 0 Additional Info contains: empty string.'
                            },
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'The alarm is raised when the RSVP Neighbor state changes to inactive. (Ie., When the particular neighbor hello-timeout happens.)  The alarm is cleared when  .     RSVP Neighbor state changes to active  .     IP interface is shutdown .     RSVP interface is  shutdown .     RSVP instance is shutdown Otherwise it needs manual clearing by the operator.  Index2 = Neighbor Index (non zero value in which the Virtual Index can not overlap between alarms; to be used as Index2 when manually clearing the alarm)  Additional Info contains: IPInterfaceName, Neighbor-Address vRtrRsvpIfVRtrIfIndex  Note: May require MANUAL clearing.',
                              'Number' => 'rsvp-neighbor-down',
                              'Repair' => 'Check the peer configuration and operational status. Check if the peer is part of lsp path (which is active)',
                              'Type' => 'IHUB RSVP',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'rsvp-neighbor-down'
                            }
                   },
          '144' => {
                     '2' => {
                              'Class' => 'Comm',
                              'CliName' => 'ospf-lsa-mid-limit',
                              'Type' => 'IHUB OSPF',
                              'Repair' => 'Redimensioning of the network is required.',
                              'Severity' => 'Min',
                              'Description' => 'The alarm is raised when the number of received external LSAs approaches 90% of the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the number of received external LSA\'s drops below 80% or when the VPRN service or the OSPF protocol is shutdown or when the OSPF configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId',
                              'Number' => 'ospf-lsa-mid-limit',
                              'ServiceAffecting' => 'N'
                            },
                     '1' => {
                              'CliName' => 'ospf-lsa-limit',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Redimensioning of the network is required.',
                              'Type' => 'IHUB OSPF',
                              'Number' => 'ospf-lsa-limit',
                              'Description' => 'The alarm is raised when the number of received external LSAs exceeds the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the overload timer expires, this timer is configured along with the Lsdb limit for external LSA\'s. The alarm is also cleared when the VPRN service or the OSPF protocol is shutdown or when the OSPF configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId',
                              'ServiceAffecting' => 'Y'
                            },
                     '7' => {
                              'Description' => 'The alarm is raised when the OSPFv3 Neighbor state is not FULL or 2way.  It is cleared when neighbor state is 2way or FULL (up). The alarm is also cleared when the OSPFv3 protocol or the OSPFv3 interface or the IP interface is shutdown or when the OSPFv3 configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = Neighbor Index  (non zero value in which the Virtual Index can not overlap between alarms; to be used as Index2 when manually clearing the alarm) Additional Info contains:  IPInterfaceName,NeighborRouterID   vRtrId,tmnxOspfNbrIfIndex,tmnxOspfNbrIfInstId,tmnxOspfVersion     Note: May require MANUAL clearing.',
                              'Number' => 'ospf3-neighbor-down',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ospf3-neighbor-down',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'Check status of peer nodes, if belonging to same operator domain. Then do corrective actions on peer node. Change network topology if peer nodes can not be corrected. Check OSPFv3 configurations to see if there is any mismatch (e.g. area type, id, link type, timer intervals,  )',
                              'Type' => 'IHUB OSPF'
                            },
                     '4' => {
                              'Severity' => 'Crit',
                              'Type' => 'IHUB OSPF',
                              'Repair' => 'Check OSPF configuration.',
                              'CliName' => 'ospf-instance-down',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when the OSPF protocol goes down, possible reason is IHUB learns more routes than the maximum amount that it can handle or a memory allocation failure occurred for any of the OSPF objects. The alarm is cleared when the OSPF protocol is restarted or when the VPRN service is shutdown or when the OSPF configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId',
                              'Number' => 'ospf-instance-down'
                            },
                     '8' => {
                              'Description' => 'The alarm is raised when the OSPFv3 protocol goes down. The alarm is cleared when the OSPF protocol is restarted or when the OSPFv3 configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId,tmnxOspfVersion',
                              'Number' => 'ospf3-instance-down',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ospf3-instance-down',
                              'Repair' => 'Check OSPFv3 configuration.',
                              'Type' => 'IHUB OSPF',
                              'Severity' => 'Crit'
                            },
                     '6' => {
                              'CliName' => 'ospf3-lsa-mid-limit',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'IHUB OSPF',
                              'Repair' => 'Redimensioning of the network is required.',
                              'Number' => 'ospf3-lsa-mid-limit',
                              'Description' => 'The alarm is raised when the number of received external LSAs approaches 90% of the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the number of received external LSA\'s drops below 80% or when the  OSPFv3 protocol is shutdown or when the OSPFv3 configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId,tmnxOspfVersion',
                              'ServiceAffecting' => 'N'
                            },
                     '5' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ospf3-lsa-limit',
                              'Description' => 'The alarm is raised when the number of received external LSAs exceeds the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the overload timer expires, this timer is configured along with the Lsdb limit for external LSA\'s. The alarm is also cleared when the OSPFv3 protocol is shutdown or when the OSPFv3 configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId,tmnxOspfVersion',
                              'Severity' => 'Maj',
                              'Repair' => 'Redimensioning of the network is required.',
                              'Type' => 'IHUB OSPF',
                              'CliName' => 'ospf3-lsa-limit',
                              'Class' => 'Comm'
                            },
                     '3' => {
                              'Number' => 'ospf-neighbor-down',
                              'Description' => 'The alarm is raised when the OSPF Neighbor state is not FULL or 2way.  It is cleared when neighbor state is 2way or FULL (up). The alarm is also cleared when VPRN service or the OSPF protocol or the OSPF interface or the IP interface is shutdown or when the OSPF configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = Neighbor Index (non zero value in which the Virtual Index can not overlap between alarms; to be used as Index2 when manually clearing the alarm) Additional Info contains:  IPInterfaceName,NeighborRouterID   vRtrId,tmnxOspfNbrIfIndex,tmnxOspfNbrIfInstId  Note: May require MANUAL clearing.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'ospf-neighbor-down',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'Check status of peer nodes, if belonging to same operator domain. Then do corrective actions on peer node. Change network topology if peer nodes can not be corrected. Check OSPF configurations to see if there is any mismatch (e.g. area type, id, link type, timer intervals,  )',
                              'Type' => 'IHUB OSPF'
                            }
                   },
          '167' => {
                     '7' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Startup Failure in Ranging of ONT',
                              'Number' => 'mdu-ploam-startup-fail',
                              'Repair' => 'Re-range the ONT.',
                              'Type' => 'MDU ONT PLOAM',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'mdu-ploam-startup-fail'
                            },
                     '4' => {
                              'Description' => 'Loss of GEM/ATM Channel Delineation of ONT',
                              'Number' => 'mdu-ploam-loss-cd',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'mdu-ploam-loss-cd',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'MDU ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.'
                            },
                     '6' => {
                              'Description' => 'Physical Equipment Error of ONT',
                              'Number' => 'mdu-ploam-phy-eqpt-err',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'mdu-ploam-phy-eqpt-err',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Perform loop back tests.',
                              'Type' => 'MDU ONT PLOAM'
                            },
                     '17' => {
                               'CliName' => 'mdu-ploam-sig-fail',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                               'Description' => 'Signal Fail BER threshold exceeded from ONT',
                               'Number' => 'mdu-ploam-sig-fail',
                               'ServiceAffecting' => 'Y'
                             },
                     '21' => {
                               'Class' => 'Comm',
                               'CliName' => 'mdu-ploam-win-drift',
                               'Repair' => 'Check quality of line from ONT if condition persists.  OLT received a transmission from the ONT at an unexpected place within the upstream virtual frame.',
                               'Type' => 'MDU ONT PLOAM',
                               'Severity' => 'Maj',
                               'Number' => 'mdu-ploam-win-drift',
                               'Description' => 'Drift of Window.  (GPON only)',
                               'ServiceAffecting' => 'Y'
                             },
                     '28' => {
                               'Number' => 'mdu-ploam-looc',
                               'Description' => 'Loss of OMCI Channel due to persistent MIC failure',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'mdu-ploam-looc',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => '1. Power Cycle the ONT unit 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit 3. If problem persists after registration ID re-programming, replace the ONT unit.'
                             },
                     '20' => {
                               'Severity' => 'Maj',
                               'Repair' => '1. Check receive signal at ONT.   2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.',
                               'Type' => 'MDU ONT PLOAM',
                               'CliName' => 'mdu-ploam-oam',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Loss of PLOAM for ONT.',
                               'Number' => 'mdu-ploam-oam'
                             },
                     '22' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'mdu-ploam-rdi',
                               'Description' => 'Remote Defect Indication from ONT.',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => 'Check receive signal at ONT.  The OLT transmission was received with errors at the ONT.',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'mdu-ploam-rdi'
                             },
                     '13' => {
                               'CliName' => 'mdu-ploam-err-msg',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                               'Type' => 'MDU ONT PLOAM',
                               'Description' => 'Message Error Message from ONT',
                               'Number' => 'mdu-ploam-err-msg',
                               'ServiceAffecting' => 'Y'
                             },
                     '24' => {
                               'CliName' => 'mdu-ploam-loss-ks',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT.  If condition persists, replace ONT.',
                               'Number' => 'mdu-ploam-loss-ks',
                               'Description' => 'Loss of Key synchronization between OLT and ONT.  This key is used for the AES encryption algorithm between OLT and ONT.',
                               'ServiceAffecting' => 'Y'
                             },
                     '27' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONT has been deactivated because its location on the PON has exceeded its  differential reach capability.',
                               'Number' => 'mdu-ploam-diff-reach',
                               'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.',
                               'Type' => 'MDU ONT PLOAM',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'mdu-ploam-diff-reach'
                             },
                     '26' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn t affect the entire PON.',
                               'Number' => 'mdu-ploam-rog-disa',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                               'Type' => 'MDU ONT PLOAM',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'mdu-ploam-rog-disa'
                             },
                     '9' => {
                              'CliName' => 'mdu-ploam-sig-degrade',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'MDU ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.',
                              'Number' => 'mdu-ploam-sig-degrade',
                              'Description' => 'Signal Degrade BER threshold exceeded from ONT.',
                              'ServiceAffecting' => 'Y'
                            },
                     '18' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Received Dying Gasp indication from ONT.',
                               'Number' => 'mdu-ploam-dying-gasp',
                               'Severity' => 'Min',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT',
                               'CliName' => 'mdu-ploam-dying-gasp',
                               'Class' => 'Comm'
                             },
                     '19' => {
                               'Severity' => 'Maj',
                               'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.',
                               'Type' => 'MDU ONT PLOAM',
                               'CliName' => 'mdu-ploam-deact-fail',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'Deactivate Failure of ONT.',
                               'Number' => 'mdu-ploam-deact-fail'
                             },
                     '1' => {
                              'Number' => 'mdu-ploam-loss-sig',
                              'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'mdu-ploam-loss-sig',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Check receive signal at ONT.',
                              'Type' => 'MDU ONT PLOAM'
                            },
                     '12' => {
                               'ServiceAffecting' => 'Y',
                               'Number' => 'mdu-ploam-disabled',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions.  This is actually a defense alarm so that the ONT doesn t affect the entire PON.  This is also declared for ROGUE ONT detection.',
                               'Severity' => 'Maj',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS.  If alarm occurs again, then ONT must likely be physically repaired or swapped.  Note: This can occur due to detection of a ROGUE ONT.',
                               'CliName' => 'mdu-ploam-disabled',
                               'Class' => 'Comm'
                             },
                     '2' => {
                              'Severity' => 'Maj',
                              'Type' => 'MDU ONT PLOAM',
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                              'CliName' => 'mdu-ploam-loss-ack',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Loss of Acknowledge from ONT',
                              'Number' => 'mdu-ploam-loss-ack'
                            },
                     '15' => {
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => 'ONT needs to be ranged (made active).',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'mdu-ploam-inactive',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'mdu-ploam-inactive',
                               'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).'
                             },
                     '25' => {
                               'CliName' => 'mdu-ploam-pwr-burst',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode',
                               'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT.',
                               'Number' => 'mdu-ploam-pwr-burst',
                               'ServiceAffecting' => 'N'
                             }
                   },
          '161' => {
                     '13' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'iConfig subscription could not refreshed because of one of the following conditions:Refresh subscribe could not be sent to the configuration server for VOIP profile because domain name could not be resolvedRefresh subscribe could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration serverRefresh subscribe could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed outRefresh subscribe could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server',
                               'Number' => 'ont-svc-pots-subs-refr',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Repair' => 'To clear, Any refresh must be received for Subscription.  Check network connectivity and configuration.  Check POTS configuration.',
                               'Severity' => 'Warn',
                               'Class' => 'Comm',
                               'CliName' => 'ont-svc-pots-subs-refr'
                             },
                     '7' => {
                              'Severity' => 'Min',
                              'Repair' => 'The provisioned POTS service SIP INVITE failed because domain could not be resolved. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                              'Type' => 'ONT Services POTS Supplemental',
                              'CliName' => 'ont-sip-inv-dns',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'SIP Invite failed because the domain name could not be resolved.',
                              'Number' => 'ont-sip-inv-dns'
                            },
                     '4' => {
                              'Number' => 'ont-sip-reg-fail',
                              'Description' => 'SIP Registration failed because authentication failed between the ONT and the registration server.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-sip-reg-fail',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'ONT Services POTS Supplemental',
                              'Repair' => 'The provisioned POTS service SIP registration failed because authentication failed between the ONT and the registration server.  1. Verify security authentication credentials 2. Check SIP server configuration 3. Deprovision service if no longer required'
                            },
                     '14' => {
                               'Class' => 'Comm',
                               'CliName' => 'ont-svc-pots-not-refr',
                               'Repair' => 'To clear, A valid Notify response for refresh must be received for Subscription.  Check network connectivity and configuration.  Check POTS configuration.',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Severity' => 'Warn',
                               'Number' => 'ont-svc-pots-not-refr',
                               'Description' => 'iConfig Notify response for refresh subscribe failed for VOIP profile because of one of the following conditions:iConfig Notify response for refresh subscribe failed for VOIP profile because the Notify was malformedRefresh subscription request was rejected by the configuration server',
                               'ServiceAffecting' => 'N'
                             },
                     '5' => {
                              'Number' => 'ont-sip-reg-timeout',
                              'Description' => 'SIP Registration failed because all attempted retransmissions timed out.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-sip-reg-timeout',
                              'Repair' => 'The provisioned POTS service SIP registration failed because all attempted retransmissions timed out.  1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                              'Type' => 'ONT Services POTS Supplemental',
                              'Severity' => 'Min'
                            },
                     '6' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-sip-reg-err-resps',
                              'Description' => 'SIP Registration failed because there was an error response from the registration server.',
                              'Severity' => 'Min',
                              'Type' => 'ONT Services POTS Supplemental',
                              'Repair' => 'The provisioned POTS service SIP registration failed because there was an error response from the registration server. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                              'CliName' => 'ont-sip-reg-err-resps',
                              'Class' => 'Comm'
                            },
                     '11' => {
                               'Severity' => 'Min',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Repair' => 'The provisioned POTS service SIP INVITE failed because all attempted retransmissions timed out.  1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                               'CliName' => 'ont-sip-inv-timeout',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'ont-sip-inv-timeout',
                               'Description' => 'SIP Invite failed because all attempted retransmissions timed out.'
                             },
                     '10' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP Invite failed because authentication failed between the ONT and the call server.',
                               'Number' => 'ont-sip-inv-auth',
                               'Severity' => 'Min',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Repair' => 'The provisioned POTS service SIP INVITE failed because authentication failed between the ONT and the registration server.  1. Verify security authentication credentials 2. Check SIP server configuration 3. Deprovision service if no longer required',
                               'CliName' => 'ont-sip-inv-auth',
                               'Class' => 'Comm'
                             },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-sip-reg-dns',
                              'Description' => 'SIP Registration failed because the domain name could not be resolved.',
                              'Severity' => 'Min',
                              'Type' => 'ONT Services POTS Supplemental',
                              'Repair' => 'The provisioned POTS service SIP registration failed because domain could not be resolved. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                              'CliName' => 'ont-sip-reg-dns',
                              'Class' => 'Comm'
                            },
                     '12' => {
                               'Repair' => 'The provisioned POTS service SIP INVITE failed because there was an error response from the registration server. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Severity' => 'Min',
                               'Class' => 'Comm',
                               'CliName' => 'ont-sip-inv-err',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP Invite failed because there was an error response from the call server.',
                               'Number' => 'ont-sip-inv-err'
                             },
                     '15' => {
                               'CliName' => 'ont-svc-pots-icfg-err',
                               'Class' => 'Comm',
                               'Severity' => 'Min',
                               'Repair' => 'To clear, an iConfig configuration must complete successfully.  Check network connectivity and configuration.  Check POTS configuration.',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Number' => 'ont-svc-pots-icfg-err',
                               'Description' => 'iConfig VOIP service can not be provided because there was a configuration error that does not map to any specific POTS iConfig alarms.',
                               'ServiceAffecting' => 'Y'
                             }
                   },
          '234' => {
                     '2' => {
                              'Number' => 'uplink-sfp-tx-fail',
                              'Description' => 'Uplink SFP Tx failure',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'uplink-sfp-tx-fail',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Type' => 'Uplink EthSFP',
                              'Repair' => 'Check SFP module'
                            },
                     '6' => {
                              'Severity' => 'Crit',
                              'Repair' => 'Check SFP type',
                              'Type' => 'Uplink EthSFP',
                              'CliName' => 'uplink-sfp-mismatch',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Uplink SFP mismatches the configured MAU type',
                              'Number' => 'uplink-sfp-mismatch'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'uplink-sfp-los',
                              'Description' => 'Uplink SFP loss-of-signal',
                              'Severity' => 'Crit',
                              'Type' => 'Uplink EthSFP',
                              'Repair' => 'Check physical line',
                              'CliName' => 'uplink-sfp-los',
                              'Class' => 'Comm'
                            },
                     '5' => {
                              'Number' => 'nni-sfp-t-exceed',
                              'Description' => 'NNI SFP temperature exceeds the threshold which is same as the temperature to cause board in thermal major alarm.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'nni-sfp-t-exceed',
                              'Type' => 'Uplink EthSFP',
                              'Repair' => 'Chceck SFP temperature',
                              'Severity' => 'Crit'
                            },
                     '4' => {
                              'Type' => 'Uplink EthSFP',
                              'Repair' => 'Check SFP module ID',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'uplink-sfp-inv-id',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Uplink SFP does not have valid Nokia ID',
                              'Number' => 'uplink-sfp-inv-id'
                            },
                     '3' => {
                              'Severity' => 'Crit',
                              'Type' => 'Uplink EthSFP',
                              'Repair' => 'Check SPP',
                              'CliName' => 'uplink-sfp-not-prst',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Uplink SFP is not detected',
                              'Number' => 'uplink-sfp-not-prst'
                            }
                   },
          '62' => {
                    '9' => {
                             'CliName' => 'ont-svc-pots-sip-mt-tc',
                             'Class' => 'QOS',
                             'Severity' => 'Warn',
                             'Type' => 'ONT Services POTS',
                             'Repair' => 'The provisioned POTS SIP message timeout TCA crossed during a 15 minute interval. 1. Check network connectivity and configuration. 2. Check SIP server configuration. 3. Deprovision service if no longer required.',
                             'Description' => 'A condition meaning number of SIP Message timeouts threshold has crossed for the POTS line.',
                             'Number' => 'ont-svc-pots-sip-mt-tc',
                             'ServiceAffecting' => 'N'
                           },
                    '18' => {
                              'Number' => 'ont-svc-pots-not-to',
                              'Description' => 'iConfig Notify response for a new subscription failed for VOIP profile because it was not received prior to timeout.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-not-to',
                              'Repair' => 'To clear, Any Notify must be received for Subscription. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Severity' => 'Min'
                            },
                    '16' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-subs-to',
                              'Repair' => 'To clear, Subscribe responses must be received. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Severity' => 'Min',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed out.',
                              'Number' => 'ont-svc-pots-subs-to',
                              'ServiceAffecting' => 'Y'
                            },
                    '11' => {
                              'Class' => 'QOS',
                              'CliName' => 'ont-svc-pots-jitter-tc',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'The POTS service Jitter threshold crossed. 1. Check network connectivity and configuration. 2. Check connectivity with remote POTS interface.',
                              'Severity' => 'Warn',
                              'Number' => 'ont-svc-pots-jitter-tc',
                              'Description' => 'A condition meaning RTP Jitter Threshold has been crossed on a POTS line.',
                              'ServiceAffecting' => 'N'
                            },
                    '26' => {
                              'CliName' => 'ont-svc-pots-http-to',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'To clear, a Subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because all attempted retransmissions timed out.',
                              'Number' => 'ont-svc-pots-http-to',
                              'ServiceAffecting' => 'Y'
                            },
                    '24' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-http-tls',
                              'Repair' => 'To clear, a TLS session must be established on a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Severity' => 'Min',
                              'Number' => 'ont-svc-pots-http-tls',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TLS session could not be established.',
                              'ServiceAffecting' => 'Y'
                            },
                    '27' => {
                              'Number' => 'ont-svc-pots-http-err',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because there was a failure response from the configuration server.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-svc-pots-http-err',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'To clear, a Subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS'
                            },
                    '13' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-pots-subs-tcp',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TCP socket could not be opened.',
                              'Severity' => 'Min',
                              'Repair' => 'To clear, TCP socket must open successfully. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'CliName' => 'ont-svc-pots-subs-tcp',
                              'Class' => 'Comm'
                            },
                    '29' => {
                              'Severity' => 'Min',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, a Subsequent document retrieval which provides sufficient data must occur. Check POTS configuration document.',
                              'CliName' => 'ont-svc-pots-insuff',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VOIP service cannot not be provided because insufficient configuration data was received. More or more of these parameters has not been configured: registrar_uri, registrar_route, outbound_proxy, address_of_record, contact_uri_user, or digit_map.',
                              'Number' => 'ont-svc-pots-insuff'
                            },
                    '22' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-http-dns',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, Domain name must be resolved or not used in a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.',
                              'Severity' => 'Min',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because the domain name could not be resolved.',
                              'Number' => 'ont-svc-pots-http-dns',
                              'ServiceAffecting' => 'Y'
                            },
                    '25' => {
                              'CliName' => 'ont-svc-pots-http-auth',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, an Authentication must be successful on a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'Number' => 'ont-svc-pots-http-auth',
                              'ServiceAffecting' => 'Y'
                            },
                    '15' => {
                              'Number' => 'ont-svc-pots-subs-auth',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-svc-pots-subs-auth',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'To clear, Subscription must be successful or a non-401/407 error response is received. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS'
                            },
                    '1' => {
                             'Class' => 'Equ',
                             'CliName' => 'ont-svc-pots-svc-mis',
                             'Type' => 'ONT Services POTS',
                             'Repair' => 'The provisioned POTS Service was rejected by the ONT during OMCI configuration requests. Verify POTS service capability of ONT. Restart ONT to see if problem persists, or deprovision unsupported POTS service port.',
                             'Severity' => 'Min',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the provisioned POTS service. One possible reason is that the POTS service is not physically supported by the ONT (e.g. POTS provisioned for port that does not support POTS, special version of 2GONT).',
                             'Number' => 'ont-svc-pots-svc-mis',
                             'ServiceAffecting' => 'Y'
                           },
                    '12' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-pots-subs-dns',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because the domain name could not be resolved.',
                              'Severity' => 'Min',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'Domain name is resolved, or SIPPING address reconfigured to not use a Domain name.',
                              'CliName' => 'ont-svc-pots-subs-dns',
                              'Class' => 'Comm'
                            },
                    '23' => {
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, a TCP socket must be opened on a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-http-tcp',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TCP socket could be opened.',
                              'Number' => 'ont-svc-pots-http-tcp'
                            },
                    '2' => {
                             'Repair' => 'An active Voice call RTCP packets stream was lost. 1. Check connectivity with remote POTS interface (statistics and QOS data for a call). 2. Check network configuration.',
                             'Type' => 'ONT Services POTS',
                             'Severity' => 'Min',
                             'Class' => 'Comm',
                             'CliName' => 'ont-svc-pots-rtcp-lost',
                             'ServiceAffecting' => 'N',
                             'Description' => 'A condition meaning that the POTS Realtime Transport Control Protocol packet stream was lost during an active voice call The RTCP stream is used for collecting statistics and quality data on a voice call.',
                             'Number' => 'ont-svc-pots-rtcp-lost'
                           },
                    '19' => {
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-notref-to',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, Any Notify must be received for Subscription. Check network connectivity and configuration. Check POTS configuration.',
                              'Severity' => 'Warn',
                              'Number' => 'ont-svc-pots-notref-to',
                              'Description' => 'iConfig Notify response failed for a subscription refresh for VOIP profile because it was not received prior to timeout.',
                              'ServiceAffecting' => 'N'
                            },
                    '3' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-svc-pots-icnf-subs',
                             'Description' => 'A condition meaning iConfig subscription of the POTS line failed.',
                             'Severity' => 'Min',
                             'Repair' => 'The provisioned POTS service cannot establish iConfig subscription. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check iConfig configuration. 5. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS',
                             'CliName' => 'ont-svc-pots-icnf-subs',
                             'Class' => 'Comm'
                           },
                    '21' => {
                              'Number' => 'ont-svc-pots-not-rej',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the subscription request was rejected by the configuration server.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-not-rej',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, A valid Notify must be received. Check network connectivity and configuration. Check POTS configuration.',
                              'Severity' => 'Min'
                            },
                    '14' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TLS session could not be established.',
                              'Number' => 'ont-svc-pots-subs-tls',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, TLS session must be established successfully. Check network connectivity and configuration. Check POTS configuration.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-subs-tls'
                            },
                    '5' => {
                             'CliName' => 'ont-svc-pots-icnf-http',
                             'Class' => 'Comm',
                             'Severity' => 'Min',
                             'Repair' => 'The provisioned POTS service HTTP redirect failed. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials. 4. Check HTTP server configuration. 5. Verify configuration document data is correct. 6. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS',
                             'Description' => 'A condition meaning iConfig HTTP redirect failed for a POTS line.',
                             'Number' => 'ont-svc-pots-icnf-http',
                             'ServiceAffecting' => 'Y'
                           },
                    '17' => {
                              'CliName' => 'ont-svc-pots-subs-err',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Repair' => 'To clear, Subscription must be successful. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server.',
                              'Number' => 'ont-svc-pots-subs-err',
                              'ServiceAffecting' => 'Y'
                            },
                    '8' => {
                             'Description' => 'A condition meaning SIP SUBSCRIBE failed for the POTS line.',
                             'Number' => 'ont-svc-pots-sip-subsc',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'ont-svc-pots-sip-subsc',
                             'Class' => 'Comm',
                             'Severity' => 'Warn',
                             'Repair' => 'The provisioned POTS service SIP subscribe failed. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check SIP server configuration. 5. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS'
                           },
                    '6' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the provisioned POTS service. One possible reason is that the POTS service is not physically supported by the ONT (e.g. POTS provisioned for port that does not support POTS, special version of 2GONT).',
                             'Number' => 'ont-svc-pots-sip-reg',
                             'Severity' => 'Min',
                             'Repair' => 'The provisioned POTS Service was rejected by the ONT during OMCI configuration requests. Verify POTS service capability of ONT. Restart ONT to see if problem persists, or deprovision unsupported POTS service port.',
                             'Type' => 'ONT Services POTS',
                             'CliName' => 'ont-svc-pots-sip-reg',
                             'Class' => 'Comm'
                           },
                    '4' => {
                             'Severity' => 'Min',
                             'Repair' => 'The provisioned POTS service NOTIFY request failed. This request is sent after the subscription SUBSCRIBE request. 1. Check network connectivity and configuration. 2. Check iConfig configuration. 3. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS',
                             'CliName' => 'ont-svc-pots-icnf-ntfy',
                             'Class' => 'Comm',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'A condition meaning iConfig NOTIFY failed for a POTS line.',
                             'Number' => 'ont-svc-pots-icnf-ntfy'
                           },
                    '7' => {
                             'ServiceAffecting' => 'Y',
                             'Number' => 'ont-svc-pots-sip-inv',
                             'Description' => 'A condition meaning SIP INVITE request for the POTS line failed.',
                             'Severity' => 'Min',
                             'Type' => 'ONT Services POTS',
                             'Repair' => 'The provisioned POTS service SIP invite failed. 1. Check network connectivity and configuration 2. Verify domain name. 3. Verify security authentication credentials. 4. Check SIP server configuration.  (Note: 480 and 486 responses are not considered failures for this alarm.) 5. Deprovision service if no longer required.',
                             'CliName' => 'ont-svc-pots-sip-inv',
                             'Class' => 'Comm'
                           },
                    '20' => {
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, A valid Notify must be received. Check network connectivity and configuration. Check POTS configuration.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-not-mal',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the Notify was malformed.',
                              'Number' => 'ont-svc-pots-not-mal'
                            },
                    '28' => {
                              'Repair' => 'To clear, a Subsequent document retrieval attempt must be successful. Check POTS configuration document.',
                              'Type' => 'ONT Services POTS',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-svc-pots-http-mal',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-pots-http-mal',
                              'Description' => 'VOIP client cannot use configuration document for VOIP profile because the configuration document is malformed.'
                            },
                    '10' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'A condition meaning the number of RTP bearer packets loss on a POTS line has been crossed.',
                              'Number' => 'ont-svc-pots-pk-los-tc',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'The POTS service RTP Bearer packet threshold crossed. 1. Check network connectivity and configuration. 2. Check connectivity with remote POTS interface.',
                              'Severity' => 'Warn',
                              'Class' => 'QOS',
                              'CliName' => 'ont-svc-pots-pk-los-tc'
                            },
                    '30' => {
                              'Repair' => 'To clear, reduce the planned number of POTS ports.',
                              'Type' => 'ONT Services POTS',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'ont-svc-pots-poos',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-svc-pots-poos',
                              'Description' => 'The UNI is out of service because the planned number of POTS ports is more than the actual number of POTS ports of a plug-in ONT Card.'
                            }
                  },
          '145' => {
                     '1' => {
                              'Number' => 'rip-instance-down',
                              'Description' => 'The alarm is raised when RIP is down. The RIP protocol instance has been shut down by the node. The reason for this can be: - RIP interface creation failed, - RIP protocol running out of memory, or - major software failure affecting the protocol instance. The alarm is cleared when the RIP instance is restarted or when the VPRN service or the RIP protocol is shutdown.  Additional Info contains:    vRtrId',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'rip-instance-down',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => '1. Verify RIP interface configurations, 2. Check the memory consumed by the RIP protocol, 3. Check the number of routes learned via RIP, i.e. RIP RIB Note: The RIP protocol instance will attempt to restart within 30 seconds.',
                              'Type' => 'IHUB RIP'
                            }
                   },
          '35' => {
                    '3' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa3',
                             'Severity' => 'Ind',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter',
                             'CliName' => 'der-spa3',
                             'Class' => 'Der'
                           },
                    '21' => {
                              'Number' => 'der-spa21',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'der-spa21',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                            },
                    '14' => {
                              'Number' => 'der-spa14',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'der-spa14',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                            },
                    '5' => {
                             'Severity' => 'Ind',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter',
                             'CliName' => 'der-spa5',
                             'Class' => 'Der',
                             'ServiceAffecting' => 'N',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa5'
                           },
                    '8' => {
                             'Number' => 'der-spa8',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'ServiceAffecting' => 'N',
                             'CliName' => 'der-spa8',
                             'Class' => 'Der',
                             'Severity' => 'Ind',
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                           },
                    '17' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-spa17',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'CliName' => 'der-spa17',
                              'Class' => 'Der'
                            },
                    '6' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'der-spa6',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Severity' => 'Ind',
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'CliName' => 'der-spa6',
                             'Class' => 'Der'
                           },
                    '7' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa7',
                             'Severity' => 'Ind',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter',
                             'CliName' => 'der-spa7',
                             'Class' => 'Der'
                           },
                    '4' => {
                             'Severity' => 'Ind',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter',
                             'CliName' => 'der-spa4',
                             'Class' => 'Der',
                             'ServiceAffecting' => 'N',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa4'
                           },
                    '20' => {
                              'CliName' => 'der-spa20',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa20',
                              'ServiceAffecting' => 'N'
                            },
                    '28' => {
                              'CliName' => 'der-spa28',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa28',
                              'ServiceAffecting' => 'N'
                            },
                    '10' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-spa10',
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-spa10',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '30' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-spa30',
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-spa30',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '18' => {
                              'Number' => 'der-spa18',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Der',
                              'CliName' => 'der-spa18',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Severity' => 'Ind'
                            },
                    '9' => {
                             'ServiceAffecting' => 'N',
                             'Number' => 'der-spa9',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Severity' => 'Ind',
                             'Class' => 'Der',
                             'CliName' => 'der-spa9'
                           },
                    '16' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa16',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'CliName' => 'der-spa16',
                              'Class' => 'Der'
                            },
                    '11' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-spa11',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Severity' => 'Ind',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'CliName' => 'der-spa11',
                              'Class' => 'Der'
                            },
                    '26' => {
                              'Number' => 'der-spa26',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'der-spa26',
                              'Class' => 'Der',
                              'Severity' => 'Ind',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                            },
                    '24' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa24',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-spa24'
                            },
                    '27' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-spa27',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Severity' => 'Ind',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'CliName' => 'der-spa27',
                              'Class' => 'Der'
                            },
                    '31' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa31',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-spa31'
                            },
                    '13' => {
                              'Number' => 'der-spa13',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Der',
                              'CliName' => 'der-spa13',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Severity' => 'Ind'
                            },
                    '29' => {
                              'Severity' => 'Ind',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'CliName' => 'der-spa29',
                              'Class' => 'Der',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa29'
                            },
                    '22' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-spa22',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-spa22'
                            },
                    '25' => {
                              'Number' => 'der-spa25',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Der',
                              'CliName' => 'der-spa25',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Severity' => 'Ind'
                            },
                    '15' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'der-spa15',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'CliName' => 'der-spa15',
                              'Class' => 'Der'
                            },
                    '1' => {
                             'Class' => 'Der',
                             'CliName' => 'der-spa1',
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Severity' => 'Ind',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa1',
                             'ServiceAffecting' => 'N'
                           },
                    '2' => {
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Severity' => 'Ind',
                             'Class' => 'Der',
                             'CliName' => 'der-spa2',
                             'ServiceAffecting' => 'N',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa2'
                           },
                    '23' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa23',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-spa23'
                            },
                    '12' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa12',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Severity' => 'Ind',
                              'Class' => 'Der',
                              'CliName' => 'der-spa12'
                            },
                    '19' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa19',
                              'Severity' => 'Ind',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'CliName' => 'der-spa19',
                              'Class' => 'Der'
                            }
                  },
          '24' => {
                    '2' => {
                             'Description' => 'Ethernet Link Down alarm. Index2 = not used.',
                             'Number' => 'eth-link-down',
                             'ServiceAffecting' => 'Y',
                             'Class' => 'Comm',
                             'CliName' => 'eth-link-down',
                             'Type' => 'EthIf',
                             'Repair' => 'Check the Ethernet link.',
                             'Severity' => 'Crit'
                           }
                  },
          '143' => {
                     '4' => {
                              'CliName' => 'dhcpv4-lease-limit',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'The operator can reduce the filling of the lease database in either  way: trigger clearing (specific entries or all) of the lease database for this interface; disable dhcpv4 on the interface  Note: shutting down the VPRN/IES service or the IP interface does leave the lease database untouched.',
                              'Type' => 'IHUB VPRN',
                              'Number' => 'dhcpv4-lease-limit',
                              'Description' => 'The alarm is raised when the amount of DHCP4 relay lease states on an Interface has reached 95% of its upper limit.  The alarm is cleared under these conditions:    the system autonomously clear this alarm when the number of leases drops below a fixed threshold (90%) of the maximum number at the interface   the system clears the alarm when the operator: o disables dhcpv4 on the interface (this event will clear the lease database), Note: shutting down the VPRN/IES service or the IP interface will not clear the alarm, the lease database is left untouched. Index2 = vRtrIfIndex Additional Info contains:  vRtrIfName  vRtrId',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'CliName' => 'vprn-ipv6-routes-limit',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Redimensioning of the network is required. In case of wholesale, administrative actions with the customer of the VPRN is required.',
                              'Type' => 'IHUB VPRN',
                              'Description' => 'The alarm is raised when the number of dynamic ipv6 routes for this virtual router has reached or exceeded the high threshold.  The alarm is cleared when the number of dynamic ipv6 routes for this virtual router has dropped below the mid threshold or when the VPRN service is shutdown. Mid threshold when configured at CLI = Max IPv6 Routes * Max IPv6 Routes Threshold Percentage. High threshold when configured at CLI = (Max IPv6 Routes + Mid IPv6 threshold)/2.  Mid threshold when using SNMP is set directly using vRtrIPv6MidRouteThreshold. High Threshold when using SNMP is set directly using vRtrIPv6HighRouteThreshold. Index2 = 0 Additional Info contains:    vRtrId',
                              'Number' => 'vprn-ipv6-routes-limit',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'Number' => 'vprn-routes-limit',
                              'Description' => 'The alarm is raised when the number of dynamic routes for this virtual router has reached or exceeded the high threshold.  The alarm is cleared when the number of dynamic routes for this virtual router has dropped below the mid threshold or when the VPRN service is shutdown..   Mid threshold when configured at CLI = Max Routes * Max Routes Threshold Percentage. High threshold when configured at CLI = (Max Routes + Mid threshold)/2.  Mid threshold when using SNMP is set directly using vRtrMidRouteThreshold. High Threshold when using SNMP is set directly using vRtrHighRouteThreshold.  Index2 = 0Additional Info contains:    vRtrId',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'vprn-routes-limit',
                              'Repair' => 'Redimensioning of the network is required. In case of wholesale, administrative actions with the customer of the VPRN is required.',
                              'Type' => 'IHUB VPRN',
                              'Severity' => 'Maj'
                            },
                     '3' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'dhcpv6-lease-limit',
                              'Description' => 'The alarm is raised when the amount of DHCP6 relay lease states on an Interface has reached 95% of its upper limit. The alarm is cleared under these conditions:    the system autonomously clear this alarm when the number of leases drops below a fixed threshold (90%) of the maximum number at the interface   the system clears the alarm when the operator: o disables dhcpv6 on the interface (this event will clear the lease database), o disables Ipv6 on the interface (this event will clear the lease database),  o increases the max number of leases such that the filling level drops below the fixed threshold Note: shutting down the VPRN service or the IP interface will not clear the alarm, the lease database is left untouched. Index2 = vRtrIfIndex Additional Info contains:  vRtrIfName  vRtrId',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB VPRN',
                              'Repair' => 'The operator can reduce the filling of the lease database in either  way: trigger clearing (specific entries or all) of the lease database for this interface; disable dhcpv6 on the interface disable Ipv6 on the interface. Alternatively, increases the max number of leases such that the filling level drops below the fixed threshold. Note: shutting down the VPRN service or the IP interface does leave the lease database untouched.',
                              'CliName' => 'dhcpv6-lease-limit',
                              'Class' => 'Comm'
                            }
                   },
          '193' => {
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'bad-digitmap',
                              'Description' => 'The configured digitmap is unusable.',
                              'Severity' => 'Crit',
                              'Type' => 'SIP DialPlan',
                              'Repair' => 'Check the configured digitmap.',
                              'CliName' => 'bad-digitmap',
                              'Class' => 'Proc'
                            }
                   },
          '139' => {
                     '5' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'meg-dhcp-signalipclash',
                              'Description' => 'The MGI IP info retrieved by DHCP is collided with IVPS IP info.',
                              'Severity' => 'Crit',
                              'Type' => 'VoicePluginUnit',
                              'Repair' => 'Check the collision between MGI IP info retrieved by DHCP and IVPS IP info.',
                              'CliName' => 'meg-dhcp-signalipclash',
                              'Class' => 'Comm'
                            },
                     '2' => {
                              'Number' => 'meg-dhcp-unreach',
                              'Description' => 'The DHCP server is unreachable on this board',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'meg-dhcp-unreach',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => '1. Manually Configure the MGC with a static IP address. Or  2. Successfully get an IP address from DHCP server.',
                              'Type' => 'VoicePluginUnit'
                            },
                     '4' => {
                              'Description' => 'The IVPS IP info retrieved by DHCP is collided with MGI IP info.',
                              'Number' => 'meg-dhcp-rtpipclash',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'meg-dhcp-rtpipclash',
                              'Type' => 'VoicePluginUnit',
                              'Repair' => 'Check the collision between IVPS IP info retrieved by DHCP and MGI IP info.',
                              'Severity' => 'Crit'
                            },
                     '3' => {
                              'Number' => 'meg-dhcp-rtpunreach',
                              'Description' => 'The DHCP server is unreachable for RTP on this board',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'meg-dhcp-rtpunreach',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => '1. Manually Configure  the RTP  with a static IP address. Or. 2. Successfully  get an IP address from DHCP server.',
                              'Type' => 'VoicePluginUnit'
                            }
                   },
          '99' => {
                    '3' => {
                             'Severity' => 'Crit',
                             'Repair' => 'Check the link between ISAM and the DHCP server.',
                             'Type' => 'SIP PlugInUnit',
                             'CliName' => 'dhcp-unreach',
                             'Class' => 'Comm',
                             'ServiceAffecting' => 'Y',
                             'Description' => 'The DHCP server is unreachable on this board.',
                             'Number' => 'dhcp-unreach'
                           }
                  },
          '218' => {
                     '10' => {
                               'Class' => 'Comm',
                               'CliName' => 'tca-inputmediumbw',
                               'Type' => 'IHUB TCA',
                               'Repair' => 'Check the LT port\'s medium bandwidth input usage.',
                               'Severity' => 'Maj',
                               'Number' => 'tca-inputmediumbw',
                               'Description' => 'The alarm is raised when the average input bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured medium threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                               'ServiceAffecting' => 'N'
                             },
                     '2' => {
                              'Class' => 'Comm',
                              'CliName' => 'tca-inputbw',
                              'Repair' => 'Check the port\'s bandwidth usage',
                              'Type' => 'IHUB TCA',
                              'Severity' => 'Maj',
                              'Number' => 'tca-inputbw',
                              'Description' => 'The alarm is raised when the average input bandwidth on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'ServiceAffecting' => 'N'
                            },
                     '1' => {
                              'CliName' => 'tca-outputbw',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB TCA',
                              'Repair' => 'Check the port\'s bandwidth usage',
                              'Number' => 'tca-outputbw',
                              'Description' => 'The alarm is raised when the average output bandwidth on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for N 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than TCA interval (N). For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'ServiceAffecting' => 'N'
                            },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'tca-txcrcalign',
                              'Description' => 'The alarm is raised when the transmitted crc align errors on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the port\'s physical connections',
                              'Type' => 'IHUB TCA',
                              'CliName' => 'tca-txcrcalign',
                              'Class' => 'Comm'
                            },
                     '7' => {
                              'Repair' => 'Check the LT port\'s medium bandwidth output usage.',
                              'Type' => 'IHUB TCA',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'tca-outputmedbw',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The alarm is raised when the average output bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured medium threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                              'Number' => 'tca-outputmedbw'
                            },
                     '6' => {
                              'Number' => 'tca-outputhighbw',
                              'Description' => 'The alarm is raised when the average output bandwidth on a LT port since the beginning of the current 15 minute interval crosses the configured high threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'tca-outputhighbw',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the LT port\'s high bandwidth output usage.',
                              'Type' => 'IHUB TCA'
                            },
                     '8' => {
                              'Repair' => 'Check the LT port\'s low bandwidth output usage.',
                              'Type' => 'IHUB TCA',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'tca-outputlowbw',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The alarm is raised when the average output bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured low threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                              'Number' => 'tca-outputlowbw'
                            },
                     '5' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'The alarm is raised when the transmitted collision errors on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).   The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Number' => 'tca-txcollisions',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the port\'s physical connections',
                              'Type' => 'IHUB TCA',
                              'CliName' => 'tca-txcollisions',
                              'Class' => 'Comm'
                            },
                     '11' => {
                               'CliName' => 'tca-inputlowbw',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => 'Check the LT port\'s low bandwidth input usage.',
                               'Type' => 'IHUB TCA',
                               'Description' => 'The alarm is raised when the average input bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured low threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                               'Number' => 'tca-inputlowbw',
                               'ServiceAffecting' => 'N'
                             },
                     '3' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Check the port\'s physical connections',
                              'Type' => 'IHUB TCA',
                              'CliName' => 'tca-rxcrcalign',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Description' => 'The alarm is raised when the received crc align errors on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Number' => 'tca-rxcrcalign'
                            },
                     '9' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'tca-inputhighbw',
                              'Description' => 'The alarm is raised when the average input bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured high threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB TCA',
                              'Repair' => 'Check the LT port\'s high bandwidth input usage.',
                              'CliName' => 'tca-inputhighbw',
                              'Class' => 'Comm'
                            }
                   },
          '186' => {
                     '1' => {
                              'Severity' => 'Min',
                              'Type' => 'ONT VEIP',
                              'Repair' => 'A condition meaning that either the ONT or LT did not accept the configuration requests for the provisioned VEIP. Possible reasons are:         1.  The interface is not supported by the ONT.         2.  LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the VEIP since not supported.',
                              'CliName' => 'ont-veip-mismatch',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-veip-mismatch',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned VEIP (Virtual Ethernet Interface Point).'
                            }
                   },
          '108' => {
                     '3' => {
                              'CliName' => 'user-sfp-not-prst',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'EthSFP',
                              'Repair' => 'Check SFP present.',
                              'Number' => 'user-sfp-not-prst',
                              'Description' => 'User SFP is not detected.',
                              'ServiceAffecting' => 'Y'
                            },
                     '5' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'User SFP temperature exceeds the threshold which is same as the temperature to cause board in thermal major alarm.',
                              'Number' => 'user-sfp-t-exceed',
                              'Severity' => 'Crit',
                              'Repair' => 'Check SFP temperature.',
                              'Type' => 'EthSFP',
                              'CliName' => 'user-sfp-t-exceed',
                              'Class' => 'Comm'
                            },
                     '1' => {
                              'Description' => 'User SFP loss-of-signal.',
                              'Number' => 'user-sfp-los',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'user-sfp-los',
                              'Type' => 'EthSFP',
                              'Repair' => 'Check physical line.',
                              'Severity' => 'Min'
                            },
                     '6' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'User SFP mismatches the configured speed rate (100Mbps / 1Gbps).',
                              'Number' => 'user-sfp-mismatch',
                              'Repair' => 'Check SFP type.',
                              'Type' => 'EthSFP',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'user-sfp-mismatch'
                            },
                     '2' => {
                              'CliName' => 'user-sfp-tx-fail',
                              'Class' => 'Comm',
                              'Severity' => 'Min',
                              'Type' => 'EthSFP',
                              'Repair' => 'Check SFP module.',
                              'Description' => 'User SFP Tx failure.',
                              'Number' => 'user-sfp-tx-fail',
                              'ServiceAffecting' => 'Y'
                            },
                     '4' => {
                              'Description' => 'User SFP does not have valid Nokia ID.',
                              'Number' => 'user-sfp-inv-id',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'user-sfp-inv-id',
                              'Repair' => 'Check SFP module ID.',
                              'Type' => 'EthSFP',
                              'Severity' => 'Min'
                            }
                   },
          '152' => {
                     '4' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'Raise Conditions: For Static LAG and Dynamic LAG - The alarm will be raised, when all ports in the lag are used by the link-map-profile and if any of them have failure mode set to per-link-hash and there is a parent lag sap or per-link-hash-lmp sap present in the system - This would be considered as mis-configuration and might result in packet discards when failure-mode is in effect. And alarm will be raised when No free ports in parent lag and one of the link map profile\'s failure mode is configured as per-link-hash. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. If there are no free ports in that lag, the v-vpls lag sap configuration will be allowed and alarm will be raised. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. When configuring of any new link-map-profile creation in the lag will use all the free port in that lag, then the link-map-profile configuration will be allowed and an alarm will be raised. - If a lag sap is having pinning and non-pinned port configuration. If the non-pinned port is going down or removed from lag then there is no free port available in parent lag to carry the non-pinned traffic, then an alarm will be raised. Clear Conditions: For Static LAG and Dynamic LAG - The alarm will be cleared, when Failure mode is set to discard or on removing the per-link-map profile configuration and When new lag port is configured/available for non pinned traffic. - The alarm will be cleared, when new lag port is configured/available for non pinned traffic and when the mapped LAG sap is removed from that service. - The alarm will be cleared, when new lag port is configured/available for non pinned traffic and On removing the new link-map-profile creation in the lag. - The alarm will be cleared, when new lag port is configured/available for non pinned traffic and On non-pinned port is operationally up.',
                              'Number' => 'no-unpinned-free-ports',
                              'Repair' => 'For Static LAG and Dynamic LAG: - The alarm will be raised, when all ports in the lag are used by the link-map-profile and if any of them have failure mode set to per-link-hash - This would be considered as mis-configuration and might result in packet discards when failure-mode is in effect. And alarm will be raised when No free ports in parent lag and one of the link map profile\'s failure mode is configured as per-link-hash : Configuration needs to be changed by adding free port in parent lag to resume traffic. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. If there are no free ports in that lag, the v-vpls lag sap configuration will be allowed and alarm will be raised : Configuration needs to be changed by either adding free port in parent lag or remove existing link-map-profile to resume traffic. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. When configuring of any new link-map-profile creation in the lag will use all the free port in that lag, then the link-map-profile configuration will be allowed and an alarm will be raised : Configuration needs to be changed by either adding free port in parent lag or remove newly created link-map-profile. - If a lag sap is having pinning and non-pinned port configuration. If the non-pinned port is going down or removed from lag then there is no free port available in parent lag to carry the non-pinned traffic, then an alarm will be raised : Either the down port should become UP or configuration needs to be changed by adding free port in parent lag.',
                              'Type' => 'IHUB LAG',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'no-unpinned-free-ports'
                            },
                     '2' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'lagsubgrp-thresh-reach',
                              'Description' => 'Raise Conditions For Static LAG and Dynamic LAG When the number of operational ports in a subgroup falls and reaches the configured subgroup threshold  Clear Conditions For Static LAG and Dynamic LAG When Lag is made  admin down  When the operator re-configures the threshold of the subgroup to a value below the number of operational ports in that subgroup When the number of operational ports in a subgroup goes above the configured subgroup threshold   When there are no ports in a subgroup AND if the threshold for the subgroup is zero then subgroup threshold reached alarm for that subgroup should be cleared When the preference for a subgroup is set to zero Index2-Subgroup identifier',
                              'Repair' => 'Check the number of physical links that are up in the lag subgroup for which the alarm has occurred. It should be made greater than the configured threshold value for the subgroup',
                              'Type' => 'IHUB LAG',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'lagsubgrp-thresh-reach'
                            },
                     '1' => {
                              'Description' => 'The alarm is raised when the ethernet LAG is down. Declared when all the ports in a LAG are operationally down or when the number of operational ports in a LAG drops below the configured port threshold.  Cleared when one or more ports of a LAG are operationally up or when the number of operational ports in a LAG is equal or exceeds the configured port threshold. The alarm is also cleared when the LAG is shutdown.',
                              'Number' => 'lag-down',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'lag-down',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB LAG',
                              'Repair' => 'Check the physical Ethernet links associated for LAG negotiation or timeout problems.'
                            },
                     '3' => {
                              'Description' => 'Raise Conditions For Static LAG and Dynamic LAG  The alarm will be raised, when switchover cannot happen to a subgroup because there are no ports available in the candidate subgroup (not configured)   The alarm will be raised, when switchover cannot happen because there are no operational ports available in the candidate subgroup For Dynamic LAG  When switchover cannot happen because the number of operational ports in the candidate subgroup is below threshold (peer LACP sync bit FALSE)   Clear Conditions  For static LAG and Dynamic LAG  When Lag is made  admin down   When force-switchover is done to a subgroup in which the alarm is currently present.   When a subgroup becomes the active sub-group For Dynamic LAG   When the number of operational ports in the subgroup to which switchover was attempted  becomes more than its sub-group threshold and the subgroup is made as the active subgroup  Index2-Subgroup identifier',
                              'Number' => 'lagsubgrp-switch-fail',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'lagsubgrp-switch-fail',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'IHUB LAG',
                              'Repair' => 'Check the number of physical links that are up in the  lag subgroup to which switchover failed. It should be made greater than the configured threshold value for the subgroup. Once it is done, the switchover will happen and the alarm will be cleared'
                            }
                   },
          '52' => {
                    '1' => {
                             'CliName' => 'eth-link-down',
                             'Class' => 'QOS',
                             'Severity' => 'Min',
                             'Type' => 'ethLanx',
                             'Repair' => 'Check the Ethernet link.',
                             'Description' => 'Ethernet Link Down alarm. Index2 = not used.',
                             'Number' => 'eth-link-down',
                             'ServiceAffecting' => 'N'
                           },
                    '10' => {
                              'Severity' => 'Min',
                              'Type' => 'ethLanx',
                              'Repair' => 'Check the configuration mode of the port and change the administrative speed based on the port capability, SFP/XFP/RJ45 interfaces used, such that operational speed matches with the administrative speed.',
                              'CliName' => 'oper-speed-mismatch',
                              'Class' => 'QOS',
                              'ServiceAffecting' => 'N',
                              'Number' => 'oper-speed-mismatch',
                              'Description' => 'There is mismatch in administrative and operational speed. Index 1 = Logical Port Number. Index 2 = not used.'
                            },
                    '3' => {
                             'Description' => 'Duplicate MAC address from Ethernet port of LAN switch. Index2 = VLAN ID. Here index1 means the port with the later coming MAC address that causes conflict. Index2 means the VLAN domain on which the conflict happened.',
                             'Number' => 'mac-conflict',
                             'ServiceAffecting' => 'N',
                             'Class' => 'QOS',
                             'CliName' => 'mac-conflict',
                             'Type' => 'ethLanx',
                             'Repair' => 'No special repair action. The conflicted MAC address can be manually prohibited/permitted if needed.',
                             'Severity' => 'Min'
                           }
                  },
          '232' => {
                     '14' => {
                               'Severity' => 'Warn',
                               'Repair' => 'Check and increase ONT SFP bias.',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'CliName' => 'soho-sup2-bias-lwarn',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'soho-sup2-bias-lwarn',
                               'Description' => 'Bias is lower than warn threshold.'
                             },
                     '5' => {
                              'CliName' => 'soho-sup2-rx-hwarn',
                              'Class' => 'Equ',
                              'Severity' => 'Warn',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Rx power.',
                              'Number' => 'soho-sup2-rx-hwarn',
                              'Description' => 'Rx power is higher than warn threshold.',
                              'ServiceAffecting' => 'N'
                            },
                     '8' => {
                              'Severity' => 'Warn',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'CliName' => 'soho-sup2-tx-lwarn',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Tx power is lower than warn threshold.',
                              'Number' => 'soho-sup2-tx-lwarn'
                            },
                     '6' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Rx power is lower than warn threshold.',
                              'Number' => 'soho-sup2-rx-lwarn',
                              'Severity' => 'Warn',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Rx power.',
                              'CliName' => 'soho-sup2-rx-lwarn',
                              'Class' => 'Equ'
                            },
                     '13' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'soho-sup2-bias-hwarn',
                               'Description' => 'Bias is higher than warn threshold.',
                               'Severity' => 'Warn',
                               'Repair' => 'Check and decrease ONT SFP bias.',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'CliName' => 'soho-sup2-bias-hwarn',
                               'Class' => 'Equ'
                             },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Bias is lower than lower threshold.',
                              'Number' => 'soho-sup2-bias-low',
                              'Severity' => 'Min',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP bias.',
                              'CliName' => 'soho-sup2-bias-low',
                              'Class' => 'Equ'
                            },
                     '7' => {
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Severity' => 'Warn',
                              'Class' => 'Equ',
                              'CliName' => 'soho-sup2-tx-hwarn',
                              'ServiceAffecting' => 'N',
                              'Number' => 'soho-sup2-tx-hwarn',
                              'Description' => 'Tx power is higher than warn threshold.'
                            },
                     '3' => {
                              'CliName' => 'soho-sup2-tx-high',
                              'Class' => 'Equ',
                              'Severity' => 'Min',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Description' => 'Tx power is higher than high threshold.',
                              'Number' => 'soho-sup2-tx-high',
                              'ServiceAffecting' => 'N'
                            },
                     '9' => {
                              'Class' => 'Equ',
                              'CliName' => 'soho-sup2-temp-hwarn',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP temperature.',
                              'Severity' => 'Warn',
                              'Number' => 'soho-sup2-temp-hwarn',
                              'Description' => 'Temperature is higher than warn threshold.',
                              'ServiceAffecting' => 'N'
                            },
                     '11' => {
                               'Class' => 'Equ',
                               'CliName' => 'soho-sup2-volt-hwarn',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Severity' => 'Warn',
                               'Number' => 'soho-sup2-volt-hwarn',
                               'Description' => 'Voltage is higher than warn threshold.',
                               'ServiceAffecting' => 'N'
                             },
                     '1' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'soho-sup2-temp-low',
                              'Description' => 'Temperature is lower than low threshold.',
                              'Severity' => 'Min',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP temperature.',
                              'CliName' => 'soho-sup2-temp-low',
                              'Class' => 'Equ'
                            },
                     '12' => {
                               'ServiceAffecting' => 'N',
                               'Number' => 'soho-sup2-volt-lwarn',
                               'Description' => 'Voltage is lower than warn threshold.',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP voltage.',
                               'Severity' => 'Warn',
                               'Class' => 'Equ',
                               'CliName' => 'soho-sup2-volt-lwarn'
                             },
                     '2' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Voltage is lower than low threshold.',
                              'Number' => 'soho-sup2-volt-low',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP voltage.',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'soho-sup2-volt-low'
                            },
                     '10' => {
                               'Number' => 'soho-sup2-temp-lwarn',
                               'Description' => 'Temperature is lower than warn threshold.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'soho-sup2-temp-lwarn',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP temperature.',
                               'Severity' => 'Warn'
                             }
                   },
          '228' => {
                     '1' => {
                              'Description' => 'Download of Config File to ONT has failed',
                              'Number' => 'cfg-dld-fail',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'cfg-dld-fail',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm. Call Nokia customer service.',
                              'Severity' => 'Min'
                            },
                     '5' => {
                              'Description' => 'Download of Config File to ONT has failed because the file is missing or has an error.',
                              'Number' => 'cfg-file-missing',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'cfg-file-missing',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => '1. Ensure that Planned Config File version is physically present on the OLT. 2. Retry the download again. 3. Reload the config file on the OLT.  Call Nokia customer service.',
                              'Severity' => 'Min'
                            },
                     '2' => {
                              'Repair' => '1. Retry another activation . 2. If it fails again, manually clear the alarm. Call Nokia customer service.',
                              'Type' => 'ONT Configuration File Download',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'cfg-act-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'ONT failed to activate the selected Config File.',
                              'Number' => 'cfg-act-fail'
                            },
                     '6' => {
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => 'A condition meaning no Config File match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'cfg-verctrl-err',
                              'ServiceAffecting' => 'N',
                              'Description' => 'ONT Config File version control error. Occurs when no match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'Number' => 'cfg-verctrl-err'
                            },
                     '4' => {
                              'Description' => 'A condition meaning that the Planned Config File version does not equal the Active Config File version.',
                              'Number' => 'cfg-ver-mismatch',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'cfg-ver-mismatch',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.',
                              'Severity' => 'Min'
                            },
                     '7' => {
                              'Repair' => '1. Set PLNDCFGFILE and DLCFGFILE attribute to DISABLED, or change with an ONT that supports the config file download function. 2. Call ALU customer service',
                              'Type' => 'ONT Configuration File Download',
                              'Severity' => 'Min',
                              'Class' => 'Equ',
                              'CliName' => 'cfg-not-supported',
                              'ServiceAffecting' => 'N',
                              'Description' => 'ONT Does Not Support Config File Download Functionality (CFGDLNSUPP)',
                              'Number' => 'cfg-not-supported'
                            },
                     '3' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'cfg-dld-ip',
                              'Description' => 'A condition meaning that a transfer of Config File from the OLT to the ONT is pending or is actually being transmitted.',
                              'Severity' => 'Min',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                              'CliName' => 'cfg-dld-ip',
                              'Class' => 'Equ'
                            }
                   },
          '51' => {
                    '4' => {
                             'Class' => 'Comm',
                             'CliName' => 'reboot',
                             'Type' => 'LANX',
                             'Repair' => 'Check the local flash or remote file system or the availability of SW package.',
                             'Severity' => 'Min',
                             'Number' => 'reboot',
                             'Description' => 'LANX has rebooted from emergency boot package. Index 1 = not used. Index 2 = not used. Not Supported in ETSI release. Supported only for ECNT-A in ANSI.',
                             'ServiceAffecting' => 'Y'
                           },
                    '7' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Occurrence of L2 Collisions in the system. Index1 = Not Used. Index 2 = Not Used.',
                             'Number' => 'collision-count',
                             'Repair' => 'No special repair action. The collisions can be manually prohibited if needed.',
                             'Type' => 'LANX',
                             'Severity' => 'Min',
                             'Class' => 'Comm',
                             'CliName' => 'collision-count'
                           },
                    '5' => {
                             'Type' => 'LANX',
                             'Repair' => 'Check the SNTP server.',
                             'Severity' => 'Maj',
                             'Class' => 'Comm',
                             'CliName' => 'sntp-comm',
                             'ServiceAffecting' => 'Y',
                             'Number' => 'sntp-comm',
                             'Description' => 'The SNTP server does not respond to the requested messages from LANX. Index 1 = not used. Index 2 = not used.'
                           },
                    '3' => {
                             'ServiceAffecting' => 'Y',
                             'Description' => 'LANX database restore failure. Index 1 = not used. Index 2 = not used.',
                             'Number' => 'db-restore',
                             'Severity' => 'Min',
                             'Type' => 'LANX',
                             'Repair' => 'Check the local flash or remote file system or the availability of MIB database.',
                             'CliName' => 'db-restore',
                             'Class' => 'Comm'
                           }
                  },
          '170' => {
                     '1' => {
                              'Severity' => 'Crit',
                              'Type' => 'IHUB LDP',
                              'Repair' => 'Verify LDP status for base router, restart LDP',
                              'CliName' => 'ldp-instance-down',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The alarm is raised when LDP is down. The alarm is cleared when the LDP instance is restarted or when the LDP configuration is deleted. Index2=0',
                              'Number' => 'ldp-instance-down'
                            },
                     '2' => {
                              'CliName' => 'ldp-session-down',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Type' => 'IHUB LDP',
                              'Repair' => 'verify peer router up Verify correct far end IP address configured verify  LDP interfaces up verify system IP configured verify  configured authentication parameters',
                              'Description' => 'The alarm is raised when the TCP session goes down.  The alarm is cleared when the connection is re-established or when the explicit configured peer is removed. The alarm is cleared when the LDP instance is stopped or when the LDP configuration is deleted. Manual clearing is needed for not explicit configured peers. Index2= IP-address',
                              'Number' => 'ldp-session-down',
                              'ServiceAffecting' => 'Y'
                            }
                   },
          '83' => {
                    '2' => {
                             'Severity' => 'Maj',
                             'Repair' => '-',
                             'Type' => 'CustomExternalAlarms',
                             'CliName' => 'custextalarm2',
                             'Class' => 'Equ',
                             'ServiceAffecting' => 'N',
                             'Number' => 'custextalarm2',
                             'Description' => 'Customizable External Alarm nbr. 2.'
                           },
                    '1' => {
                             'CliName' => 'custextalarm1',
                             'Class' => 'Equ',
                             'Severity' => 'Maj',
                             'Type' => 'CustomExternalAlarms',
                             'Repair' => '-',
                             'Description' => 'Customizable External Alarm nbr. 1.',
                             'Number' => 'custextalarm1',
                             'ServiceAffecting' => 'N'
                           },
                    '5' => {
                             'ServiceAffecting' => 'N',
                             'Description' => 'Customizable External Alarm nbr. 5.',
                             'Number' => 'custextalarm5',
                             'Repair' => '-',
                             'Type' => 'CustomExternalAlarms',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'custextalarm5'
                           },
                    '4' => {
                             'Type' => 'CustomExternalAlarms',
                             'Repair' => '-',
                             'Severity' => 'Maj',
                             'Class' => 'Equ',
                             'CliName' => 'custextalarm4',
                             'ServiceAffecting' => 'N',
                             'Description' => 'Customizable External Alarm nbr. 4.',
                             'Number' => 'custextalarm4'
                           },
                    '3' => {
                             'Description' => 'Customizable External Alarm nbr. 3.',
                             'Number' => 'custextalarm3',
                             'ServiceAffecting' => 'N',
                             'Class' => 'Equ',
                             'CliName' => 'custextalarm3',
                             'Repair' => '-',
                             'Type' => 'CustomExternalAlarms',
                             'Severity' => 'Maj'
                           }
                  },
          '229' => {
                     '3' => {
                              'Class' => 'Comm',
                              'CliName' => 'olt-chpr-down-bw-tca',
                              'Repair' => 'None. A warning. If situation unacceptable, determine why Downstream BW is high.',
                              'Type' => 'OLT CHANNEL PAIR TC TCA',
                              'Severity' => 'Maj',
                              'Number' => 'olt-chpr-down-bw-tca',
                              'Description' => 'TCA for OLT Channel Pair downstream BW during specified interval',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'Severity' => 'Warn',
                              'Repair' => '1. Check Receive Channel Pair signal at OLT. 2. Check Transmit Channel Pair signal at ONT. 3. Check ONT for ONT TC ERRFRAGS and isolate at ONT level if    ONT counts exist. 4. Reset LT 5. Replace associated LT at OLT if PM counts persist.',
                              'Type' => 'OLT CHANNEL PAIR TC TCA',
                              'CliName' => 'olt-chpr-tc-err-frag',
                              'Class' => 'QOS',
                              'ServiceAffecting' => 'N',
                              'Number' => 'olt-chpr-tc-err-frag',
                              'Description' => 'OLT Near End (Receive at OLT) Number of a Channel Pair unforwarded GEM Fragments due to Header Errors or Unavailable Resources Threshold Crossing Alert.'
                            },
                     '2' => {
                              'Description' => 'TCA for OLT Channel Pair upstream BW during specified interval',
                              'Number' => 'olt-chpr-up-bw-tca',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'olt-chpr-up-bw-tca',
                              'Repair' => 'None. A warning. If situation unacceptable, determine why Upstream BW is high.',
                              'Type' => 'OLT CHANNEL PAIR TC TCA',
                              'Severity' => 'Maj'
                            }
                   },
          '100' => {
                     '3' => {
                              'Number' => 'port-hightemp',
                              'Description' => 'Temperature threshold on the physical PSTN port exceeded, the port will be automatically shutdown.',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Equ',
                              'CliName' => 'port-hightemp',
                              'Type' => 'SIP Termination',
                              'Repair' => 'Check ambient temperature. Check operation of FANs. Check port.',
                              'Severity' => 'Maj'
                            },
                     '14' => {
                               'Repair' => 'Check SIP server.',
                               'Type' => 'SIP Termination',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'inv-srvfailresp',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP invite failure, because of failure response from server.',
                               'Number' => 'inv-srvfailresp'
                             },
                     '6' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'port-jbfltca',
                              'Description' => 'The Jitter Buffer fill level threshold on this physical PSTN port exceed.',
                              'Severity' => 'Min',
                              'Repair' => 'Check JB fill level of the port.',
                              'Type' => 'SIP Termination',
                              'CliName' => 'port-jbfltca',
                              'Class' => 'QOS'
                            },
                     '17' => {
                               'Severity' => 'Maj',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check authenticate element.',
                               'CliName' => 'subs-auth',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'subs-auth',
                               'Description' => 'SIP subscribe failure, because of authenticate failure.'
                             },
                     '8' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'SIP registration failure, because of authenticate failure.',
                              'Number' => 'reg-auth',
                              'Severity' => 'Maj',
                              'Type' => 'SIP Termination',
                              'Repair' => 'Check auth element.',
                              'CliName' => 'reg-auth',
                              'Class' => 'Comm'
                            },
                     '7' => {
                              'Class' => 'Comm',
                              'CliName' => 'reg-domainname',
                              'Repair' => 'Check domain name.',
                              'Type' => 'SIP Termination',
                              'Severity' => 'Maj',
                              'Description' => 'SIP registration failure, because of resolve domain name failure.',
                              'Number' => 'reg-domainname',
                              'ServiceAffecting' => 'Y'
                            },
                     '20' => {
                               'Class' => 'Comm',
                               'CliName' => 'emergency-call',
                               'Type' => 'SIP Termination',
                               'Repair' => 'When emergency call finish, it will be cleared.',
                               'Severity' => 'Min',
                               'Number' => 'emergency-call',
                               'Description' => 'Emergency call is ongoing.',
                               'ServiceAffecting' => 'N'
                             },
                     '10' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Check SIP server.',
                               'Type' => 'SIP Termination',
                               'CliName' => 'reg-srvfailresp',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'reg-srvfailresp',
                               'Description' => 'SIP registration failure, because of failure response from server. Additional Info contains a SIP error response from the registrar server such as: 403 Forbidden.'
                             },
                     '9' => {
                              'CliName' => 'reg-timeout',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Repair' => 'Check network.',
                              'Type' => 'SIP Termination',
                              'Number' => 'reg-timeout',
                              'Description' => 'SIP registration failure, because of message timeout.',
                              'ServiceAffecting' => 'Y'
                            },
                     '18' => {
                               'Number' => 'subs-refreshfail',
                               'Description' => 'SIP subscribe refresh failure, because of message timeout.',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Comm',
                               'CliName' => 'subs-refreshfail',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check network.',
                               'Severity' => 'Maj'
                             },
                     '16' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP subscribe failure, because of resolve domain name failure.',
                               'Number' => 'subs-domainname',
                               'Severity' => 'Maj',
                               'Repair' => 'Check domain name.',
                               'Type' => 'SIP Termination',
                               'CliName' => 'subs-domainname',
                               'Class' => 'Comm'
                             },
                     '11' => {
                               'Severity' => 'Maj',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check domain name.',
                               'CliName' => 'inv-domainname',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP invite failure, because of resolve domain name failure.',
                               'Number' => 'inv-domainname'
                             },
                     '13' => {
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check network.',
                               'Severity' => 'Maj',
                               'Class' => 'Comm',
                               'CliName' => 'inv-timeout',
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP invite failure, because of message timeout.',
                               'Number' => 'inv-timeout'
                             },
                     '15' => {
                               'ServiceAffecting' => 'Y',
                               'Description' => 'SIP subscribe failure, because of failure response from server.',
                               'Number' => 'subs-srvfailresp',
                               'Severity' => 'Maj',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check SIP server.',
                               'CliName' => 'subs-srvfailresp',
                               'Class' => 'Comm'
                             },
                     '1' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Check if the directory number, user name or uri of the SIP termination is valid.',
                              'Type' => 'SIP Termination',
                              'CliName' => 'unknown-sub',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The SIP subscriber information configured in the SIP termination doesn\'t exist in the SIP application server.',
                              'Number' => 'unknown-sub'
                            },
                     '2' => {
                              'Severity' => 'Maj',
                              'Repair' => 'Check the cabling of the port.',
                              'Type' => 'SIP Termination',
                              'CliName' => 'ground-key',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ground-key',
                              'Description' => 'The current threshold of the physical line of the port exceeded. The usual root causes are as following: the tip is connected to AC source. The ring is connected to the source of high voltage or AC.'
                            },
                     '12' => {
                               'Description' => 'SIP invite failure, because of authenticate failure.',
                               'Number' => 'inv-auth',
                               'ServiceAffecting' => 'Y',
                               'Class' => 'Comm',
                               'CliName' => 'inv-auth',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check auth element.',
                               'Severity' => 'Maj'
                             },
                     '19' => {
                               'Severity' => 'Maj',
                               'Repair' => 'Check network.',
                               'Type' => 'SIP Termination',
                               'CliName' => 'subs-inittimeout',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'subs-inittimeout',
                               'Description' => 'SIP subscribe initial failure, because of message timeout.'
                             }
                   },
          '238' => {
                     '9' => {
                              'Description' => 'PSU over temperature failure detected.',
                              'Number' => 'psu-a-fail-overtemp',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'psu-a-fail-overtemp',
                              'Repair' => 'Open the box and check consistency if required  replace the affected PSU.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Severity' => 'Maj'
                            },
                     '18' => {
                               'Severity' => 'Maj',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                               'CliName' => 'psu-b-fail-vin-ac-nok',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Number' => 'psu-b-fail-vin-ac-nok',
                               'Description' => 'PSU input voltage failure. Input AC voltage is NOK (can be under or over voltage).'
                             },
                     '22' => {
                               'Class' => 'Equ',
                               'CliName' => 'psu-b-fail-vout-ov',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check / replace the affected PSU.',
                               'Severity' => 'Maj',
                               'Number' => 'psu-b-fail-vout-ov',
                               'Description' => 'PSU output voltage failure. Output voltage has risen above safe operating threshold.',
                               'ServiceAffecting' => 'N'
                             },
                     '24' => {
                               'Class' => 'Equ',
                               'CliName' => 'psu-b-fail-overtemp',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check consistency if required  replace the affected PSU.',
                               'Severity' => 'Maj',
                               'Description' => 'PSU over temperature failure detected.',
                               'Number' => 'psu-b-fail-overtemp',
                               'ServiceAffecting' => 'N'
                             },
                     '19' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'PSU input voltage failure. Input voltage has dropped below lower threshold.',
                               'Number' => 'psu-b-fail-vin-uv',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'psu-b-fail-vin-uv'
                             },
                     '2' => {
                              'Number' => 'psu-a-fail-presence',
                              'Description' => 'Presence signal of PSU has dropped. Loadsharing PSU has taken over.',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'psu-a-fail-presence',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check / replace the affected PSU.'
                            },
                     '23' => {
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Check the power consumption of the box using show equipment power-supply, if out of bound check / replace PSU.',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'psu-b-fail-iout-oc',
                               'ServiceAffecting' => 'N',
                               'Description' => 'PSU output over current failure detected.',
                               'Number' => 'psu-b-fail-iout-oc'
                             },
                     '1' => {
                              'Severity' => 'Crit',
                              'Repair' => 'Open the box and check / replace both PSU Units.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'CliName' => 'psu-fail-crit',
                              'Class' => 'Equ',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'psu-fail-crit',
                              'Description' => 'Critical failure due to combination of PSU A and PSU B non-critical failures. Service affecting.'
                            },
                     '21' => {
                               'Description' => 'PSU output voltage failure. Output voltage has dropped below safe operating threshold.',
                               'Number' => 'psu-b-fail-vout-uv',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'psu-b-fail-vout-uv',
                               'Repair' => 'Open the box and check / replace the affected PSU.',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Severity' => 'Maj'
                             },
                     '3' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'PSU input voltage failure. Input AC voltage is NOK (can be under or over voltage).',
                              'Number' => 'psu-a-fail-vin-ac-nok',
                              'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'psu-a-fail-vin-ac-nok'
                            },
                     '7' => {
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check / replace the affected PSU.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'psu-a-fail-vout-ov',
                              'ServiceAffecting' => 'N',
                              'Number' => 'psu-a-fail-vout-ov',
                              'Description' => 'PSU output voltage failure. Output voltage has risen above safe operating threshold.'
                            },
                     '4' => {
                              'Class' => 'Equ',
                              'CliName' => 'psu-a-fail-vin-uv',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                              'Severity' => 'Maj',
                              'Description' => 'PSU input voltage failure. Input voltage has dropped below lower threshold.',
                              'Number' => 'psu-a-fail-vin-uv',
                              'ServiceAffecting' => 'N'
                            },
                     '8' => {
                              'CliName' => 'psu-a-fail-iout-oc',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Check the power consumption of the box using show equipment power-supply, if out of bound check / replace PSU.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Description' => 'PSU output over current failure detected.',
                              'Number' => 'psu-a-fail-iout-oc',
                              'ServiceAffecting' => 'N'
                            },
                     '17' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'Presence signal of PSU has dropped. Loadsharing PSU has taken over.',
                               'Number' => 'psu-b-fail-presence',
                               'Repair' => 'Open the box and check / replace the affected PSU.',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'psu-b-fail-presence'
                             },
                     '6' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'psu-a-fail-vout-uv',
                              'Description' => 'PSU output voltage failure. Output voltage has dropped below safe operating threshold.',
                              'Repair' => 'Open the box and check / replace the affected PSU.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'psu-a-fail-vout-uv'
                            },
                     '5' => {
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'psu-a-fail-vin-ov',
                              'ServiceAffecting' => 'N',
                              'Description' => 'PSU input voltage failure. Input voltage has risen above safe threshold.',
                              'Number' => 'psu-a-fail-vin-ov'
                            },
                     '20' => {
                               'Severity' => 'Maj',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                               'CliName' => 'psu-b-fail-vin-ov',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'N',
                               'Description' => 'PSU input voltage failure. Input voltage has risen above safe threshold.',
                               'Number' => 'psu-b-fail-vin-ov'
                             }
                   },
          '180' => {
                     '3' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'SIPUA register connect  - Cannot connect to registration server (due to bad credentials or other fault after the port responded)',
                              'Number' => 'ont-sipa-reg-con-fail',
                              'Repair' => 'SIPUA register connect  - Cannot connect to registration server (due to bad credentials or other fault after the port responded) Possible reasons are: Invalid user login and password. Possible solutions are: Verify configuration.',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-sipa-reg-con-fail'
                            },
                     '2' => {
                              'Description' => 'SIPUA register reach  - Cannot reach registration server (the port cannot be reached, ICMP errors)',
                              'Number' => 'ont-sipa-reg-rec-fail',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ont-sipa-reg-rec-fail',
                              'Class' => 'Comm',
                              'Severity' => 'Maj',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Repair' => 'SIPUA register reach\\"" \\""Cannot reach registration server (the port cannot be reached, ICMP errors). Possible reasons are: Connectivity lost. Possible solutions are: Check network connectivity and configuration.  Check for network alarms. Perform PING to ONT.'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'SIPUA register name  - Failed to resolve the registration server name',
                              'Number' => 'ont-sipa-reg-nm-fail',
                              'Repair' => 'SIPUA register name\\"" \\""Failed to resolve the registration server name.  Possible reasons are: Domain name of SIP server not resolvable. Possible solutions are: Verify registration server name. Check DNS server IP address.',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'ont-sipa-reg-nm-fail'
                            },
                     '5' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ont-sipa-reg-mis',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned SIPUA (SIP User Attribute).',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned SIPUA (SIP User Attribute). Possible reasons are:         1.  The service is not supported by the ONT.         2.  Setup problem. Possible solutions are to restart ONT or to deprovision the SIPUA since not supported.',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'ont-sipa-reg-mis'
                            },
                     '4' => {
                              'Number' => 'ont-sipa-reg-val-fail',
                              'Description' => 'SIPUA register validate - Cannot validate registration server',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Comm',
                              'CliName' => 'ont-sipa-reg-val-fail',
                              'Repair' => 'SIPUA register validate\\"" \\""Cannot validate registration server Possible solutions are: Verify configuration.',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Severity' => 'Maj'
                            }
                   },
          '151' => {
                     '6' => {
                              'Class' => 'Equ',
                              'CliName' => 'ihub-link-fail',
                              'Repair' => 'Check status of both NTs for normal operation. Replace Peer NT. If fault persists, replace this NT.',
                              'Type' => 'IHUB Equipment',
                              'Severity' => 'Maj',
                              'Description' => 'The IHUB peer-to-peer Hi-Gig Data link bus has a failure (near end and/or far end).  This fault is declared when a IHUB LOL near end or far end failure can not be isolated.',
                              'Number' => 'ihub-link-fail',
                              'ServiceAffecting' => 'Y'
                            },
                     '2' => {
                              'Number' => 'ihub-sw-fail',
                              'Description' => 'An IHUB software application/driver exception, software bulksync error, or a discovery (ping) failure has occurred. The alarm clears when the associated fault is no longer active.',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'ihub-sw-fail',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'If failure persists, inform Nokia.',
                              'Type' => 'IHUB Equipment'
                            },
                     '1' => {
                              'Type' => 'IHUB Equipment',
                              'Repair' => 'Check status of both NTs for normal operation.  Perform board reboot or replace board if failure persists.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'ihub-peer-comm',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'ihub-peer-comm',
                              'Description' => 'The IHUB (Core1-to-Core1) peer-to-peer communications (between NTs) has failed.  This is across the peer-to-peer Hi-Gig (XAUI) bus.'
                            },
                     '10' => {
                               'Severity' => 'Crit',
                               'Repair' => 'Try reset of NT to clean up memory depletion.  If fault persists, contact Nokia Technical Assistance Center.',
                               'Type' => 'IHUB Equipment',
                               'CliName' => 'ihub-out-of-mem',
                               'Class' => 'Equ',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'ihub-out-of-mem',
                               'Description' => 'The alarm is raised from the moment the available NE memory is insufficient for allocation to a task. The alarm can only be raised again when such condition occurs, after it has been cleared manually by the operator. Additional Info contains:  Module    The Software Module name string includes various protocol modules. Max string length is 33 characters. Note: Requires MANUAL clearing.'
                             },
                     '9' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'ihub-proc-overload',
                              'Description' => 'The alarm is raised when the IHUB processor has exceeded its processing limits. The alarm is cleared when the IHUB processor load drops below the processing limits.',
                              'Severity' => 'Min',
                              'Repair' => 'Check for possible network, equipment and facility alarms and clear. If problem persists, reset NT card. Replace NT card.',
                              'Type' => 'IHUB Equipment',
                              'CliName' => 'ihub-proc-overload',
                              'Class' => 'Equ'
                            },
                     '3' => {
                              'Type' => 'IHUB Equipment',
                              'Repair' => 'If failure persists, replace NT board.',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'ihub-hw-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'The IHUB hardware has hardware failures detected by the IHUB software.  Such failures include Broadcom switch chip errors such as SDK failure or Broadcom failure.',
                              'Number' => 'ihub-hw-fail'
                            },
                     '11' => {
                               'CliName' => 'ntp-comm-lost',
                               'Class' => 'Equ',
                               'Severity' => 'Maj',
                               'Repair' => 'Check if the NTP servers are operational and reachable.',
                               'Type' => 'IHUB Equipment',
                               'Number' => 'ntp-comm-lost',
                               'Description' => 'No response is received from the NTP servers.',
                               'ServiceAffecting' => 'N'
                             }
                   },
          '109' => {
                     '2' => {
                              'Repair' => 'Check the corresponding queue Load.',
                              'Type' => 'L2Forward',
                              'Severity' => 'Min',
                              'Class' => 'Comm',
                              'CliName' => 'vmac-full',
                              'ServiceAffecting' => 'Y',
                              'Number' => 'vmac-full',
                              'Description' => 'The queue load exceed threshold.'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'mac-conflict',
                              'Description' => 'The number of packets dropped by queue exceed threshold.',
                              'Severity' => 'Min',
                              'Type' => 'L2Forward',
                              'Repair' => 'Check the corresponding queue Load.',
                              'CliName' => 'mac-conflict',
                              'Class' => 'Comm'
                            }
                   },
          '208' => {
                     '2' => {
                              'Number' => 'prot-switchover-fail',
                              'Description' => 'Switchover to standby PON failed',
                              'ServiceAffecting' => 'Y',
                              'Class' => 'Equ',
                              'CliName' => 'prot-switchover-fail',
                              'Type' => 'Protection Group',
                              'Repair' => 'NoRepairAction',
                              'Severity' => 'Crit'
                            },
                     '1' => {
                              'Repair' => 'Check availability of protection equipment',
                              'Type' => 'Protection Group',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'prot-not-available',
                              'ServiceAffecting' => 'N',
                              'Description' => 'There is no protection available within the Protection Group',
                              'Number' => 'prot-not-available'
                            }
                   },
          '168' => {
                     '12' => {
                               'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT',
                               'Number' => 'mdu-gen-eqpt-vers-mis',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'mdu-gen-eqpt-vers-mis',
                               'Class' => 'Equ',
                               'Severity' => 'Maj',
                               'Type' => 'MDU ONT General',
                               'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or  2. Change the physical ONT so that the reported Version ID will match the provisioned Version ID.'
                             },
                     '2' => {
                              'CliName' => 'mdu-gen-eqpt-selftest',
                              'Class' => 'Equ',
                              'Severity' => 'Maj',
                              'Repair' => 'Command another ONT self-test.  If Pass, OK. If Fail, implement creative diagnostics.',
                              'Type' => 'MDU ONT General',
                              'Description' => 'ONT has failed a self-test (either autonomous or operator commanded)',
                              'Number' => 'mdu-gen-eqpt-selftest',
                              'ServiceAffecting' => 'Y'
                            },
                     '23' => {
                               'Class' => 'Equ',
                               'CliName' => 'mdu-gen-eqpt-prov-sa',
                               'Repair' => 'Provisioned attributes failed to be provisioned in ONT.  Check ONTs supported features. Delete the ONT and reprovision.',
                               'Type' => 'MDU ONT General',
                               'Severity' => 'Maj',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes',
                               'Number' => 'mdu-gen-eqpt-prov-sa',
                               'ServiceAffecting' => 'Y'
                             },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Number' => 'mdu-gen-omci-fail',
                              'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications)',
                              'Type' => 'MDU ONT General',
                              'Repair' => 'Attempt to restart the ONT.',
                              'Severity' => 'Maj',
                              'Class' => 'Comm',
                              'CliName' => 'mdu-gen-omci-fail'
                            },
                     '25' => {
                               'Number' => 'mdu-gen-mdu-env2',
                               'Description' => 'ONU Environmental Alarm #2',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'mdu-gen-mdu-env2',
                               'Class' => 'Env',
                               'Severity' => 'Ind',
                               'Repair' => 'Check external equipment connected to MDU Alarm Input #2',
                               'Type' => 'MDU ONT General'
                             },
                     '31' => {
                               'Number' => 'mdu-gen-eqpt-prov-nsa',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting',
                               'ServiceAffecting' => 'N',
                               'CliName' => 'mdu-gen-eqpt-prov-nsa',
                               'Class' => 'Equ',
                               'Severity' => 'Min',
                               'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT.  Check supported capabilites of ONT and deprovision unsupported features.',
                               'Type' => 'MDU ONT General'
                             },
                     '24' => {
                               'Description' => 'ONU Environmental Alarm #1',
                               'Number' => 'mdu-gen-mdu-env1',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Env',
                               'CliName' => 'mdu-gen-mdu-env1',
                               'Repair' => 'Check external equipment connected to MDU Alarm Input #1',
                               'Type' => 'MDU ONT General',
                               'Severity' => 'Ind'
                             },
                     '29' => {
                               'CliName' => 'mdu-gen-opt-sig-high',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => 'Check ReceivedOptical signal and decrease signal level.',
                               'Type' => 'MDU ONT General',
                               'Description' => 'Received Optical signal level is too HIGH.',
                               'Number' => 'mdu-gen-opt-sig-high',
                               'ServiceAffecting' => 'Y'
                             },
                     '16' => {
                               'Number' => 'mdu-gen-sw-vers-mis',
                               'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                               'ServiceAffecting' => 'N',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-gen-sw-vers-mis',
                               'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.',
                               'Type' => 'MDU ONT General',
                               'Severity' => 'Min'
                             },
                     '9' => {
                              'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Type' => 'MDU ONT General',
                              'Severity' => 'Maj',
                              'Class' => 'Equ',
                              'CliName' => 'mdu-gen-sw-act-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'ONT failed to activate the passive image designated by the OLT.',
                              'Number' => 'mdu-gen-sw-act-fail'
                            },
                     '26' => {
                               'ServiceAffecting' => 'N',
                               'Description' => 'ONU Environmental Alarm #3',
                               'Number' => 'mdu-gen-mdu-env3',
                               'Repair' => 'Check external equipment connected to MDU Alarm Input #3',
                               'Type' => 'MDU ONT General',
                               'Severity' => 'Ind',
                               'Class' => 'Env',
                               'CliName' => 'mdu-gen-mdu-env3'
                             },
                     '11' => {
                               'Class' => 'Equ',
                               'CliName' => 'mdu-gen-sw-dnload-p',
                               'Type' => 'MDU ONT General',
                               'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                               'Severity' => 'Min',
                               'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                               'Number' => 'mdu-gen-sw-dnload-p',
                               'ServiceAffecting' => 'N'
                             },
                     '30' => {
                               'Number' => 'mdu-gen-opt-sig-low',
                               'Description' => 'Received Optical signal level is too LOW.',
                               'ServiceAffecting' => 'Y',
                               'CliName' => 'mdu-gen-opt-sig-low',
                               'Class' => 'Comm',
                               'Severity' => 'Maj',
                               'Repair' => 'Check Received Optical signal and increase signal level.',
                               'Type' => 'MDU ONT General'
                             },
                     '28' => {
                               'Severity' => 'Min',
                               'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server.  A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server.  Note: If the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised.  To troubleshoot, 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.',
                               'Type' => 'MDU ONT General',
                               'CliName' => 'mdu-gen-nw-time-err',
                               'Class' => 'Comm',
                               'ServiceAffecting' => 'N',
                               'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                               'Number' => 'mdu-gen-nw-time-err'
                             },
                     '17' => {
                               'Type' => 'MDU ONT General',
                               'Repair' => 'Correct the ONT configuration for the uptream rate.',
                               'Severity' => 'Maj',
                               'Class' => 'Equ',
                               'CliName' => 'mdu-gen-us-rate-mis',
                               'ServiceAffecting' => 'Y',
                               'Number' => 'mdu-gen-us-rate-mis',
                               'Description' => 'ONT Mismatch detected between actual and planned upstream rate.'
                             },
                     '6' => {
                              'Number' => 'mdu-gen-bat-fail',
                              'Description' => 'Battery is provisioned and present, but cannot recharge',
                              'ServiceAffecting' => 'N',
                              'Class' => 'Equ',
                              'CliName' => 'mdu-gen-bat-fail',
                              'Type' => 'MDU ONT General',
                              'Repair' => 'Customer needs to replace.',
                              'Severity' => 'Min'
                            },
                     '8' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Download of software to ONT has failed',
                              'Number' => 'mdu-gen-sw-dnload-f',
                              'Severity' => 'Min',
                              'Type' => 'MDU ONT General',
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'CliName' => 'mdu-gen-sw-dnload-f',
                              'Class' => 'Equ'
                            },
                     '5' => {
                              'ServiceAffecting' => 'N',
                              'Description' => 'Battery charge is low',
                              'Number' => 'mdu-gen-bat-low',
                              'Severity' => 'Min',
                              'Type' => 'MDU ONT General',
                              'Repair' => 'If power is present, determine why battery wont charge, or why its low.',
                              'CliName' => 'mdu-gen-bat-low',
                              'Class' => 'Equ'
                            },
                     '7' => {
                              'Severity' => 'Maj',
                              'Type' => 'MDU ONT General',
                              'Repair' => 'Investigate ONT for possible illegal physical access to ONT (MDU).',
                              'CliName' => 'mdu-gen-phys-intrusion',
                              'Class' => 'Comm',
                              'ServiceAffecting' => 'N',
                              'Description' => 'Unauthorized access to ONT(MDU).  Door or box is open.',
                              'Number' => 'mdu-gen-phys-intrusion'
                            },
                     '4' => {
                              'ServiceAffecting' => 'N',
                              'Number' => 'mdu-gen-bat-missing',
                              'Description' => 'Battery is provisioned for ONT, but is missing',
                              'Severity' => 'Min',
                              'Repair' => 'Change provisioning or determine why battery is missing.',
                              'Type' => 'MDU ONT General',
                              'CliName' => 'mdu-gen-bat-missing',
                              'Class' => 'Equ'
                            },
                     '3' => {
                              'Description' => 'Loss of external AC power to the ONT',
                              'Number' => 'mdu-gen-ac-pwr-fail',
                              'ServiceAffecting' => 'N',
                              'CliName' => 'mdu-gen-ac-pwr-fail',
                              'Class' => 'Env',
                              'Severity' => 'Min',
                              'Type' => 'MDU ONT General',
                              'Repair' => 'Wait for or repair AC power to ONT.'
                            }
                   },
          '235' => {
                     '4' => {
                              'CliName' => 'nni-sfp-inv-id',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => 'Check SFP module ID',
                              'Type' => 'NNI EthSFP',
                              'Description' => 'NNI SFP does not have valid Nokia ID',
                              'Number' => 'nni-sfp-inv-id',
                              'ServiceAffecting' => 'Y'
                            },
                     '5' => {
                              'Class' => 'Comm',
                              'CliName' => 'nni-sfp-t-exceed',
                              'Repair' => 'Chceck SFP temperature',
                              'Type' => 'NNI EthSFP',
                              'Severity' => 'Crit',
                              'Description' => 'NNI SFP temperature exceeds the threshold which is same as the temperature to cause board in thermal major alarm.',
                              'Number' => 'nni-sfp-t-exceed',
                              'ServiceAffecting' => 'Y'
                            },
                     '1' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'NNI SFP loss-of-signal',
                              'Number' => 'nni-sfp-los',
                              'Severity' => 'Crit',
                              'Type' => 'NNI EthSFP',
                              'Repair' => 'Check physical line',
                              'CliName' => 'nni-sfp-los',
                              'Class' => 'Comm'
                            },
                     '6' => {
                              'ServiceAffecting' => 'Y',
                              'Description' => 'NNI SFP mismatches the configured  MAU type',
                              'Number' => 'nni-sfp-mismatch',
                              'Repair' => 'Check SFP type',
                              'Type' => 'NNI EthSFP',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'nni-sfp-mismatch'
                            },
                     '2' => {
                              'Repair' => 'Check SFP module',
                              'Type' => 'NNI EthSFP',
                              'Severity' => 'Crit',
                              'Class' => 'Comm',
                              'CliName' => 'nni-sfp-tx-fail',
                              'ServiceAffecting' => 'Y',
                              'Description' => 'NNI SFP Tx failure',
                              'Number' => 'nni-sfp-tx-fail'
                            },
                     '3' => {
                              'Description' => 'NNI SFP is not detected',
                              'Number' => 'nni-sfp-not-prst',
                              'ServiceAffecting' => 'Y',
                              'CliName' => 'nni-sfp-not-prst',
                              'Class' => 'Comm',
                              'Severity' => 'Crit',
                              'Repair' => 'Check SPP',
                              'Type' => 'NNI EthSFP'
                            }
                   }
        };
