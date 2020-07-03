package IsamAlarmCollector::Model::AlarmInfo;
use Mojo::Base -base, -signatures;

my $INFO;
sub lookup ($type,$number) {
    $INFO->{$type}{$number};
}

=pod

The Alarm Info has been extracted from the csv dump of the excel file by this script:

    #!/bin/perl
    use strict;
    use Data::Dumper;
    my %data;
    open my $csv, '<', 'ISAMAlarms.csv' or die $!;
    my @headers = map { s/\n//; s/"(.+)"/$1/; $_ } split /\t/, <$csv>;
    while (<$csv>){
        chomp;
        my %row;
        @row{@headers} = map { s/"(.+)"/$1/; $_ } split /\t/;
        $row{"Alarm type"} =~ s/\s*\(\d+\)\s*$//;
            
        $data{$row{Type}}{$row{Id}} = {
            Type => $row{"Alarm type"},
            Number => $row{'CLI name'},
            Description => $row{Description},
            Repair => $row{Repair}
        }
    }

    print Dumper \%data;
=cut

$INFO = {
          '250' => {
                     '1' => {
                              'Number' => 'fcs-thresh-exceed',
                              'Description' => 'LT backplane port FCS errors have occurred, and the FCS auto-recovery counter exceeds the threshold.',
                              'Repair' => 'Change to another FELT-B board. Disabling 40GKR4 for the slot will be supported from R6203 onwards.',
                              'Type' => 'LT backplane port'
                            }
                   },
          '145' => {
                     '1' => {
                              'Type' => 'IHUB RIP',
                              'Repair' => '1. Verify RIP interface configurations, 2. Check the memory consumed by the RIP protocol, 3. Check the number of routes learned via RIP, i.e. RIP RIB Note: The RIP protocol instance will attempt to restart within 30 seconds.',
                              'Description' => 'The alarm is raised when RIP is down. The RIP protocol instance has been shut down by the node. The reason for this can be: - RIP interface creation failed, - RIP protocol running out of memory, or - major software failure affecting the protocol instance. The alarm is cleared when the RIP instance is restarted or when the VPRN service or the RIP protocol is shutdown.  Additional Info contains:    vRtrId',
                              'Number' => 'rip-instance-down'
                            }
                   },
          '10' => {
                    '4' => {
                             'Description' => '-',
                             'Number' => 'custom4',
                             'Type' => 'CustomizableAlarm',
                             'Repair' => '-'
                           },
                    '2' => {
                             'Description' => '-',
                             'Number' => 'custom2',
                             'Type' => 'CustomizableAlarm',
                             'Repair' => '-'
                           },
                    '15' => {
                              'Repair' => '-',
                              'Type' => 'CustomizableAlarm',
                              'Number' => 'he-custom5',
                              'Description' => 'Not applicable to ERAM-A.'
                            },
                    '5' => {
                             'Type' => 'CustomizableAlarm',
                             'Repair' => '-',
                             'Description' => '-',
                             'Number' => 'custom5'
                           },
                    '12' => {
                              'Number' => 'he-custom2',
                              'Description' => '-',
                              'Repair' => '-',
                              'Type' => 'CustomizableAlarm'
                            },
                    '11' => {
                              'Description' => '-',
                              'Number' => 'he-custom1',
                              'Type' => 'CustomizableAlarm',
                              'Repair' => '-'
                            },
                    '3' => {
                             'Number' => 'custom3',
                             'Description' => '-',
                             'Repair' => '-',
                             'Type' => 'CustomizableAlarm'
                           },
                    '14' => {
                              'Number' => 'he-custom4',
                              'Description' => '-',
                              'Repair' => '-',
                              'Type' => 'CustomizableAlarm'
                            },
                    '1' => {
                             'Repair' => '-',
                             'Type' => 'CustomizableAlarm',
                             'Number' => 'custom1',
                             'Description' => '-'
                           },
                    '13' => {
                              'Number' => 'he-custom3',
                              'Description' => '-',
                              'Repair' => '-',
                              'Type' => 'CustomizableAlarm'
                            }
                  },
          '247' => {
                     '1' => {
                              'Number' => 'packet-loss',
                              'Description' => 'When the CESoPSN IWF enters or exits the packet loss state, Comcerto reports the appropriate indication messages to Host.',
                              'Repair' => '1. Determine whether problem is due to network problem or misconfiguration. 2. In case no network problem, check for misconfiguration of the pseudowire service between endpoints.',
                              'Type' => 'PseudoWire'
                            },
                     '3' => {
                              'Type' => 'PseudoWire',
                              'Repair' => '1. Determine whether problem is due to no enough DSP resource or misconfiguration. 2. In case no enough DSP resource, check for misconfiguration of the pseudowire service between endpoints. 3. In case no enough DSP resource and no misconfiguration, operator should reduce the number of DS0 channel or delete this pseudo wire.',
                              'Description' => 'When the system allocation DSP resource failed, report indication message to Host.',
                              'Number' => 'no-dsp-resource'
                            },
                     '2' => {
                              'Type' => 'PseudoWire',
                              'Repair' => '1. Determine whether problem is due to network problem or misconfiguration. 2. In case no network problem, check for misconfiguration of the pseudowire service between endpoints.',
                              'Description' => 'When remote packet loss is detected (if enabled), Comcerto reports the appropriate indication message. Remote packet loss is indicated by reception of packets with their CW R bit set.',
                              'Number' => 'remote-packet-loss'
                            }
                   },
          '120' => {
                     '1' => {
                              'Type' => 'MCSRC',
                              'Repair' => '1. Check receive signal at NT and connectivity to video source. 2. If alarm at LT MCSRC, verify provisioning and LT equipment operational state. 3. If Multicast Source no longer in use, deprovision MCAST service.',
                              'Description' => 'Multicast Video Stream lost. This alarm is generated at LT.',
                              'Number' => 'mcsrc-stream-lost'
                            }
                   },
          '143' => {
                     '3' => {
                              'Type' => 'IHUB VPRN',
                              'Repair' => 'The operator can reduce the filling of the lease database in either  way: trigger clearing (specific entries or all) of the lease database for this interface; disable dhcpv6 on the interface disable Ipv6 on the interface. Alternatively, increases the max number of leases such that the filling level drops below the fixed threshold. Note: shutting down the VPRN service or the IP interface does leave the lease database untouched.',
                              'Description' => 'The alarm is raised when the amount of DHCP6 relay lease states on an Interface has reached 95% of its upper limit. The alarm is cleared under these conditions:    the system autonomously clear this alarm when the number of leases drops below a fixed threshold (90%) of the maximum number at the interface   the system clears the alarm when the operator: o disables dhcpv6 on the interface (this event will clear the lease database), o disables Ipv6 on the interface (this event will clear the lease database),  o increases the max number of leases such that the filling level drops below the fixed threshold Note: shutting down the VPRN service or the IP interface will not clear the alarm, the lease database is left untouched. Index2 = vRtrIfIndex Additional Info contains:  vRtrIfName  vRtrId',
                              'Number' => 'dhcpv6-lease-limit'
                            },
                     '2' => {
                              'Repair' => 'Redimensioning of the network is required. In case of wholesale, administrative actions with the customer of the VPRN is required.',
                              'Type' => 'IHUB VPRN',
                              'Number' => 'vprn-ipv6-routes-limit',
                              'Description' => 'The alarm is raised when the number of dynamic ipv6 routes for this virtual router has reached or exceeded the high threshold.  The alarm is cleared when the number of dynamic ipv6 routes for this virtual router has dropped below the mid threshold or when the VPRN service is shutdown. Mid threshold when configured at CLI = Max IPv6 Routes * Max IPv6 Routes Threshold Percentage. High threshold when configured at CLI = (Max IPv6 Routes + Mid IPv6 threshold)/2.  Mid threshold when using SNMP is set directly using vRtrIPv6MidRouteThreshold. High Threshold when using SNMP is set directly using vRtrIPv6HighRouteThreshold. Index2 = 0 Additional Info contains:    vRtrId'
                            },
                     '1' => {
                              'Type' => 'IHUB VPRN',
                              'Repair' => 'Redimensioning of the network is required. In case of wholesale, administrative actions with the customer of the VPRN is required.',
                              'Description' => 'The alarm is raised when the number of dynamic routes for this virtual router has reached or exceeded the high threshold.  The alarm is cleared when the number of dynamic routes for this virtual router has dropped below the mid threshold or when the VPRN service is shutdown..   Mid threshold when configured at CLI = Max Routes * Max Routes Threshold Percentage. High threshold when configured at CLI = (Max Routes + Mid threshold)/2.  Mid threshold when using SNMP is set directly using vRtrMidRouteThreshold. High Threshold when using SNMP is set directly using vRtrHighRouteThreshold.  Index2 = 0Additional Info contains:    vRtrId',
                              'Number' => 'vprn-routes-limit'
                            },
                     '4' => {
                              'Repair' => 'The operator can reduce the filling of the lease database in either  way: trigger clearing (specific entries or all) of the lease database for this interface; disable dhcpv4 on the interface  Note: shutting down the VPRN/IES service or the IP interface does leave the lease database untouched.',
                              'Type' => 'IHUB VPRN',
                              'Number' => 'dhcpv4-lease-limit',
                              'Description' => 'The alarm is raised when the amount of DHCP4 relay lease states on an Interface has reached 95% of its upper limit.  The alarm is cleared under these conditions:    the system autonomously clear this alarm when the number of leases drops below a fixed threshold (90%) of the maximum number at the interface   the system clears the alarm when the operator: o disables dhcpv4 on the interface (this event will clear the lease database), Note: shutting down the VPRN/IES service or the IP interface will not clear the alarm, the lease database is left untouched. Index2 = vRtrIfIndex Additional Info contains:  vRtrIfName  vRtrId'
                            }
                   },
          '190' => {
                     '1' => {
                              'Type' => 'OTDR',
                              'Repair' => 'Replace the SFP with an OTDR capable SFP or disable OTDR on that SFP.',
                              'Description' => 'The alarm is raised when OTDR is enabled on a SFP and the currently plugged-in SFP does not support OTDR. The alarm is cleared when the SFP is plugged-out or when an OTDR capable SFP is plugged-in or when OTDR is disabled.',
                              'Number' => 'otdr-cap-mismatch'
                            }
                   },
          '98' => {
                    '5' => {
                             'Description' => 'The DHCP server is unreachable on this board.',
                             'Number' => 'dhcp-unreach',
                             'Type' => 'SIP User Agent',
                             'Repair' => 'Check the link between ISAM and the DHCP server.'
                           },
                    '7' => {
                             'Repair' => 'Check the configuration of the DHCP server.',
                             'Type' => 'SIP User Agent',
                             'Number' => 'dhcp-inv-srv',
                             'Description' => 'The address in DHCP reply is invalid for the SIP user agent.'
                           },
                    '6' => {
                             'Repair' => 'Check the configuration of the DHCP server.',
                             'Type' => 'SIP User Agent',
                             'Number' => 'dhcp-no-srv',
                             'Description' => 'The address in DHCP reply is NULL for the SIP user agent.'
                           }
                  },
          '121' => {
                     '20' => {
                               'Description' => 'Compact flash has exceeded 75% life expectancy.',
                               'Number' => 'cf-75%used',
                               'Type' => 'equipSupplemental',
                               'Repair' => 'Order new compact flash to replace the aging compact flash device.'
                             },
                     '14' => {
                               'Type' => 'equipSupplemental',
                               'Repair' => '1. This is a normal alarm indicating a download is in progess to one or more ONTs. Wait for alarm to clear. This alarm is activated when the ONT VERCTL Table has been updated requiring 1 or more ONTs to have their software downloaded. The system shall clear the alarm when no further download/activations are pending. 2. Contact Nokia customer service if alarm fails to ever clear.',
                               'Description' => 'Downloading of ONT software stemming from Version Control (VERCTL) table to an ONT is in progress.',
                               'Number' => 'eqptsupl-ontsw-dnload'
                             },
                     '7' => {
                              'Repair' => 'NoRepairAction',
                              'Type' => 'equipSupplemental',
                              'Number' => 'eqptsupl-syslog-upload',
                              'Description' => 'Upload of the NE s system log file to system log server failed.'
                            },
                     '21' => {
                               'Repair' => 'Backup the node and replace the compact flash device.',
                               'Type' => 'equipSupplemental',
                               'Number' => 'cf-90%used',
                               'Description' => 'Compact flash has exceeded 90% life expectancy.'
                             }
                   },
          '170' => {
                     '1' => {
                              'Description' => 'The alarm is raised when LDP is down. The alarm is cleared when the LDP instance is restarted or when the LDP configuration is deleted. Index2=0',
                              'Number' => 'ldp-instance-down',
                              'Type' => 'IHUB LDP',
                              'Repair' => 'Verify LDP status for base router, restart LDP'
                            },
                     '2' => {
                              'Number' => 'ldp-session-down',
                              'Description' => 'The alarm is raised when the TCP session goes down.  The alarm is cleared when the connection is re-established or when the explicit configured peer is removed. The alarm is cleared when the LDP instance is stopped or when the LDP configuration is deleted. Manual clearing is needed for not explicit configured peers. Index2= IP-address',
                              'Repair' => 'verify peer router up Verify correct far end IP address configured verify  LDP interfaces up verify system IP configured verify  configured authentication parameters',
                              'Type' => 'IHUB LDP'
                            }
                   },
          '205' => {
                     '1' => {
                              'Number' => 'ont-snmp-mis',
                              'Description' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned ONT SNMP agent.',
                              'Repair' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned ONT SNMP agent. Possible reasons are:         1. It is not supported by the ONT.         2. Some parameters are not proper Possible solutions are to restart ONT, restart LT, or to deprovision the ONT SNMP agent since not supported.',
                              'Type' => 'ONT SNMP'
                            }
                   },
          '196' => {
                     '2' => {
                              'Number' => 'dns-lookup-failure',
                              'Description' => 'DNS lookup failure',
                              'Repair' => 'Check the configuration of DNS servers in ISAM-V',
                              'Type' => 'SIP Server'
                            },
                     '1' => {
                              'Type' => 'SIP Server',
                              'Repair' => 'Check configuration of the transport mode of ISAM-V and those allowed to SIP servers ISAM-V should connected.',
                              'Description' => 'Mismatch between the transport protocol(s) actually supported  by ISAM-V and the transport protocol(s) to be used to access a SIP first hop.',
                              'Number' => 'transport-mismatch'
                            }
                   },
          '178' => {
                     '1' => {
                              'Repair' => 'In case the duplicate IPv6 address alarm occurs for the LL@: shutdown the interface in order to trigger the System to initiate the DAD procedure once more [and hope for successful outcome] a configured IPv6@: operator can choose a different IPv6@ for the interface',
                              'Type' => 'IHUB IPv6 ADDRESS',
                              'Number' => 'ihub-ipv6-dad-own',
                              'Description' => 'The alarm is raised when either: o a duplicate IPv6 address is detected for a Link Local assigned to one of the System\'s interfaces. The System has exhausted all attempts to generate a unique IPv6 link local address for the interface, all attempts were denied by the neighbor (user or node). This case will hardly ever occur. The IP interface will stay Operational Down. o a duplicate IPv6 address is detected for an operator configured IPv6@ At the point where the IPv6 address is determined to be duplicate, the operational state of that address is set to duplicate.  The alarm is cleared when the operator:  o requests to clear the alarm (manual clearing), o removes the configured IPv6@, o performs an IP interface shutdown,  o disabling Ipv6 on the interface,  o shuts down the vprn service. Index 2 for this alarm: IPv6 Address Index, unique value across all alarms in the Alarm Type Additional Info contains: vRtrIfName, duplicateIP@, MAC@  vRtrId, vRtrIfIndex Or vRtrIfName, duplicateIP@,vRtrId, vRtrIfIndex'
                            },
                     '2' => {
                              'Type' => 'IHUB IPv6 ADDRESS',
                              'Repair' => 'In case the duplicate IPv6 address alarm occurs for If duplicate @ is a link local address and also a duplicate MAC alarm is raised: same MAC is used at 2 ends If duplicate @ is a global address assigned via DHCP address: verify the configuration at the DHCP Server If duplicate @ is an address configured by operator and announced to the user via router advertisement: verify the configuration of the addresses for node and user If duplicate @ is an address that is already allocated to another user (case of local proxy ND): operator should verify the configuration of the addresses for the users',
                              'Description' => 'The alarm is raised when either: a. a neighbor (user or node) has initiated DAD and the tentative address is already in use by the System, for one of the System\'s interfaces; b. a user has initiated DAD for a global IP@ and ISAM detects that the tentative address is already in use by another user; this case can occur when local proxy ND is enabled for the IP interface. The alarm is cleared when the operator:  o requests to clear the alarm (manual clearing). Index 2 for this alarm: IPv6 Address Index, unique value across all alarms in the Alarm Type Additional Info contains: vRtrIfName, duplicateIP@, MAC@   vRtrId, vRtrIfIndex Or vRtrIfName, duplicateIP@,   vRtrId, vRtrIfIndex',
                              'Number' => 'ihub-ipv6-dad'
                            },
                     '3' => {
                              'Number' => 'ihub-ipv6-dup-pd-route',
                              'Description' => 'The alarm is raised when a duplicate IPv6 prefix delegation route is detected for one of the System\'s interfaces. This may happen when a same PD is allocated to two clients by DHCP server or a ONU is moved from one ISAM to another ISAM and the same PD is redistributed to first ISAM.  The alarm is cleared when: - IGP route already Present. Now ONU offline notification received. - DHCP PD Lease timer expired. - Operator clears DHCP PD using CLI. Index 2 for this alarm: duplicate alarm index which is unique value across all alarms in the Alarm Type.  Additional Info contains: Prefix.',
                              'Repair' => 'In case the duplicate IPv6 address alarm occurs for - If same PD is allocated to two clients by DHCP server: check DHCP server since the PD allocation configured in DHCP server is wrong. - If a ONU is moved from one ISAM to another ISAM and the same PD is redistributed to first ISAM: ONU offline notification is not received in first ISAM. Manually clear the duplicate PD from CLI.',
                              'Type' => 'IHUB IPv6 ADDRESS'
                            }
                   },
          '171' => {
                     '1' => {
                              'Number' => 'mpls-instance-down',
                              'Description' => 'The alarm is raised when MPLS is down. The alarm is cleared when the MPLS instance is restarted or when the MPLS configuration is deleted. Index2=0 Additional Info contains',
                              'Repair' => 'Verify MPLS status for base router, restart',
                              'Type' => 'IHUB MPLS'
                            },
                     '3' => {
                              'Description' => 'The alarm is raised when the LSP Path is down operationally, The alarm is cleared when  LSP path is up LSP path is shutdown  mpls-path is shutdown  LSP is shutdown  MPLS instance is shutdown  Index2= lsp-path-Index   (non zero value formed using the combination of tunnel-index lsp-index and also this index2 can not overlap between alarms of same category).   Additional Info contains:   lsp-index, tunnel-index, path-name   tunnel-instance, tunnel-ingress-lsr-id   Note: In the MPLS alarm table(s), the alarms  LSPDown    LSP Path Down  are represented in mutually exclusive entries. The entry with  lsp-path-down  yes  does not convey the status of the other alarm lap down though the corresponding lsp is also down.  Also the value of index-2 is specific  to the alarm. For LspDown alarm, the value of index-2 (lsp-id) 65536,For Lsp Path Down alarm, the value of index2 (lsp-path-index) = 65536',
                              'Number' => 'mpls-lsp-path-down',
                              'Type' => 'IHUB MPLS',
                              'Repair' => 'Check if the corresponding LSP is up           If yes, check how the path is associated to the lsp. i.e primary path /secondary path in standby/secondary path in non-standby.  (It is expected that the path configured as secondary in non-standby mode to have oper down (while lsp is up), until lsp switches to that secondary path).                      Check if the HOPs in the path are reachable (via ping).'
                            },
                     '2' => {
                              'Number' => 'mpls-lsp-down',
                              'Description' => 'The alarm is raised when the LSP is down. The alarm is cleared when the LSP is shutdown. The alarm is cleared when the MPLS instance is stopped or when the MPLS configuration is deleted. Index2= LspIndex   ( type: TmnxVRtrMplsLspID: Unsigned32 (0..65535])  Additional Info contains: LSPName Note: This alarm is reported for static LSP s as well dynamic LSP s ( i.e rsvp based)',
                              'Repair' => 'Verify nextHop IP-address,  ping it',
                              'Type' => 'IHUB MPLS'
                            }
                   },
          '234' => {
                     '4' => {
                              'Repair' => 'Check SFP module ID',
                              'Type' => 'Uplink EthSFP',
                              'Number' => 'uplink-sfp-inv-id',
                              'Description' => 'Uplink SFP does not have valid Nokia ID'
                            },
                     '6' => {
                              'Repair' => 'Check SFP type',
                              'Type' => 'Uplink EthSFP',
                              'Number' => 'uplink-sfp-mismatch',
                              'Description' => 'Uplink SFP mismatches the configured MAU type'
                            },
                     '2' => {
                              'Repair' => 'Check SFP module',
                              'Type' => 'Uplink EthSFP',
                              'Number' => 'uplink-sfp-tx-fail',
                              'Description' => 'Uplink SFP Tx failure'
                            },
                     '3' => {
                              'Repair' => 'Check SPP',
                              'Type' => 'Uplink EthSFP',
                              'Number' => 'uplink-sfp-not-prst',
                              'Description' => 'Uplink SFP is not detected'
                            },
                     '1' => {
                              'Number' => 'uplink-sfp-los',
                              'Description' => 'Uplink SFP loss-of-signal',
                              'Repair' => 'Check physical line',
                              'Type' => 'Uplink EthSFP'
                            },
                     '5' => {
                              'Number' => 'nni-sfp-t-exceed',
                              'Description' => 'NNI SFP temperature exceeds the threshold which is same as the temperature to cause board in thermal major alarm.',
                              'Repair' => 'Chceck SFP temperature',
                              'Type' => 'Uplink EthSFP'
                            }
                   },
          '34' => {
                    '2' => {
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Number' => 'der-temp2'
                           },
                    '20' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Number' => 'der-temp20',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '7' => {
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Number' => 'der-temp7',
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.'
                           },
                    '8' => {
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Type' => 'TmpFilter',
                             'Number' => 'der-temp8',
                             'Description' => 'Derived Alarm for Temporal Filter.'
                           },
                    '4' => {
                             'Number' => 'der-temp4',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Type' => 'TmpFilter'
                           },
                    '18' => {
                              'Number' => 'der-temp18',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter'
                            },
                    '21' => {
                              'Number' => 'der-temp21',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter'
                            },
                    '29' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp29'
                            },
                    '26' => {
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp26',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.'
                            },
                    '28' => {
                              'Number' => 'der-temp28',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter'
                            },
                    '30' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp30'
                            },
                    '15' => {
                              'Number' => 'der-temp15',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter'
                            },
                    '31' => {
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp31',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.'
                            },
                    '5' => {
                             'Number' => 'der-temp5',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Type' => 'TmpFilter'
                           },
                    '25' => {
                              'Number' => 'der-temp25',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter'
                            },
                    '19' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Number' => 'der-temp19',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '6' => {
                             'Type' => 'TmpFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Number' => 'der-temp6'
                           },
                    '24' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp24'
                            },
                    '16' => {
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp16',
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.'
                            },
                    '23' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Number' => 'der-temp23',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '27' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Number' => 'der-temp27',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '10' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp10'
                            },
                    '3' => {
                             'Number' => 'der-temp3',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Type' => 'TmpFilter'
                           },
                    '14' => {
                              'Number' => 'der-temp14',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter'
                            },
                    '1' => {
                             'Number' => 'der-temp1',
                             'Description' => 'Derived Alarm for Temporal Filter.',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Type' => 'TmpFilter'
                           },
                    '22' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp22'
                            },
                    '13' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp13'
                            },
                    '17' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp17'
                            },
                    '9' => {
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                             'Type' => 'TmpFilter',
                             'Number' => 'der-temp9',
                             'Description' => 'Derived Alarm for Temporal Filter.'
                           },
                    '12' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Type' => 'TmpFilter',
                              'Number' => 'der-temp12',
                              'Description' => 'Derived Alarm for Temporal Filter.'
                            },
                    '11' => {
                              'Type' => 'TmpFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related temporal filter.',
                              'Description' => 'Derived Alarm for Temporal Filter.',
                              'Number' => 'der-temp11'
                            }
                  },
          '150' => {
                     '1' => {
                              'Repair' => 'Check the physical Ethernet link.',
                              'Type' => 'IHUB EthPort',
                              'Number' => 'link-down',
                              'Description' => 'The alarm is raised when the ethernet link is down. The alarm is cleared when the ethernet link is up again. Note: Associated equipment bus link failures are integrated into Alarmtype IHUB Equipment (151). For 10G faceplate ports, additional Info may contain one of the strings given below: 1. Local Fault, 2. Remote Fault 3. Local and Remote Fault.'
                            },
                     '2' => {
                              'Description' => 'Failure to add a port to the Link Aggregation group. The alarm is cleared when the port is successfully added to the Link Aggregation group or when the LAG is shutdown or when the port is unconfigured from the LAG. Additional Info contains:  Reason    Possible reason strings are: - unknown - adminkey-mismatch - sysid-mismatch - lacp-passive-both-ends - link-down',
                              'Number' => 'link-lagport-add-fail',
                              'Type' => 'IHUB EthPort',
                              'Repair' => '1. Retrieve alarms additional info to see failure reason string and correct.  Possible reasons are: Adminkey-mismatch Sysid-mismatch Lacp-passive-both-ends  Link-down - Check links Unknown - Contact Nokia Technical Assistance.'
                            },
                     '3' => {
                              'Description' => 'The inserted SFP or SFP+ type does not match the planned speed and/or auto-negotiation for the port. The alarm is cleared when the planned speed and auto-negotiation matches the inserted SFP or SFP+ type or when the administrative state of the port is down or when the SFP or SFP+ is extracted.',
                              'Number' => 'link-conf-mismatch',
                              'Type' => 'IHUB EthPort',
                              'Repair' => 'Indicates SFP or SFP+ type does not match the planned speed and/or auto-negotiation for the port. Either reconfigure the planned speed and/or the auto-negotiation to match the current speed and auto-negotiation, or reconfigure external device to match current configured speed and auto-negotiation.'
                            }
                   },
          '105' => {
                     '1' => {
                              'Description' => 'The system is not able to connect to the file server for file transfer or the file transfer has failed. This alarm is raised when this event occurs. The alarm is cleared when a successful file transfer has been completed.',
                              'Number' => 'fileserv-unavail',
                              'Type' => 'FileTransfer',
                              'Repair' => 'Check whether the file transfer server has been correctly configured, check the network to file transfer server. Check if the file to be transferred exists.'
                            }
                   },
          '221' => {
                     '19' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.',
                               'Number' => 'mdu-sup-olt-rx-hi-warn'
                             },
                     '24' => {
                               'Number' => 'mdu-sup-poe-overload-yell',
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.',
                               'Repair' => 'Check the Power of PDs under the ONT.',
                               'Type' => 'MDU ONT General Supplemental'
                             },
                     '16' => {
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (Decrease the number of ONT or remove optical attenuator)',
                               'Number' => 'mdu-sup-olt-rx-low',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,'
                             },
                     '25' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.',
                               'Number' => 'mdu-opti-malfunc'
                             },
                     '15' => {
                               'Description' => 'ONT loop detection configuration mismatch',
                               'Number' => 'mdu-sup-ld-cfg-mism',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support loop detection'
                             },
                     '5' => {
                              'Number' => 'mdu-sup-emergency-call',
                              'Description' => 'Emergency Call active on ONT.',
                              'Repair' => 'Indication that an emergency phone call is active.  Wait for the call to terminate. Note: During an emergency call, no upgrade or modification to the system should be performed which could cause call termination.',
                              'Type' => 'MDU ONT General Supplemental'
                            },
                     '17' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit',
                               'Number' => 'mdu-sup-olt-rx-high'
                             },
                     '9' => {
                              'Type' => 'MDU ONT General Supplemental',
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok 3. Retry the download again.',
                              'Description' => 'Download of voice xml file to ONT failed (For OMCI download method)',
                              'Number' => 'mdu-sup-cfg-dnld-fail'
                            },
                     '12' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP temperrature',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold',
                               'Number' => 'mdu-sup-sfp-temp-high'
                             },
                     '11' => {
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold',
                               'Number' => 'mdu-sup-sfp-tx-low',
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check and increase ONT Tx power'
                             },
                     '3' => {
                              'Description' => 'Abnormally high temperature at the ONT/ONU',
                              'Number' => 'mdu-sup-temp-high-warn',
                              'Type' => 'MDU ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature'
                            },
                     '10' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support this function or parameter',
                               'Description' => 'ONT RSSI configuration mismatch',
                               'Number' => 'mdu-sup-rssi-cfg-mism'
                             },
                     '14' => {
                               'Repair' => 'Check and decrease ONT SFP bias current',
                               'Type' => 'MDU ONT General Supplemental',
                               'Number' => 'mdu-sup-sfp-bias-high',
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold'
                             },
                     '13' => {
                               'Number' => 'mdu-sup-sfp-volt-high',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold',
                               'Repair' => 'Check and decrease ONT SFP voltage',
                               'Type' => 'MDU ONT General Supplemental'
                             },
                     '22' => {
                               'Number' => 'mdu-tr069-parm-fail',
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.',
                               'Repair' => 'Check HGU TR069 parameters to see why failed to be provisioned.',
                               'Type' => 'MDU ONT General Supplemental'
                             },
                     '1' => {
                              'Number' => 'mdu-sup-sw-file-error',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT.  2. Retry the download again.  3. Reload the ONT image on the OLT.  Call Nokia customer service.',
                              'Type' => 'MDU ONT General Supplemental'
                            },
                     '23' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check whether multiple PTP Port Profiles are supported by ONT.',
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.',
                               'Number' => 'mdu-sup-tod-mismatch'
                             },
                     '4' => {
                              'Number' => 'mdu-sup-temp-shutoff',
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Type' => 'MDU ONT General Supplemental'
                            },
                     '8' => {
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output',
                              'Type' => 'MDU ONT General Supplemental',
                              'Number' => 'mdu-sup-poe-exceed-max',
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU'
                            },
                     '20' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => '-',
                               'Description' => 'ONU lost the TOD sync from OLT',
                               'Number' => 'mdu-sup-tod-out-sync'
                             },
                     '2' => {
                              'Description' => 'Fan Failure at the ONT/ONU',
                              'Number' => 'mdu-sup-fan-failure',
                              'Type' => 'MDU ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature'
                            },
                     '7' => {
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'Number' => 'mdu-sup-swverctrl-err',
                              'Type' => 'MDU ONT General Supplemental',
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO ,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.'
                            },
                     '21' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => 'Check OLT and/or ONT to see why failed to tune.',
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT.  Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair  AND  Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2  NOTE:  This alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1)',
                               'Number' => 'mdu-sup-ont-tune-fail'
                             },
                     '18' => {
                               'Type' => 'MDU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'Number' => 'mdu-sup-olt-rx-lo-warn'
                             }
                   },
          '220' => {
                     '9' => {
                              'Number' => 'soho-sup-cfg-dnld-fail',
                              'Description' => 'Download of voice xml file to ONT failed (For OMCI download method)',
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok 3. Retry the download again.',
                              'Type' => 'SOHO ONT General Supplemental'
                            },
                     '17' => {
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit.',
                               'Number' => 'soho-sup-olt-rx-high',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,'
                             },
                     '11' => {
                               'Number' => 'soho-sup-sfp-tx-low',
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold',
                               'Repair' => 'Check and increase ONT Tx power',
                               'Type' => 'SOHO ONT General Supplemental'
                             },
                     '12' => {
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP temperrature',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold',
                               'Number' => 'soho-sup-sfp-temp-high'
                             },
                     '23' => {
                               'Repair' => 'Check whether multiple PTP Port Profiles are supported by ONT.',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Number' => 'soho-sup-tod-mismatch',
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.'
                             },
                     '10' => {
                               'Description' => 'ONT RSSI configuration mismatch',
                               'Number' => 'soho-sup-rssi-cfg-mism',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support this function or parameter'
                             },
                     '3' => {
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Description' => 'Abnormally high temperature at the ONT/ONU',
                              'Number' => 'soho-sup-temp-high-warn'
                            },
                     '14' => {
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold',
                               'Number' => 'soho-sup-sfp-bias-high',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP bias current'
                             },
                     '22' => {
                               'Number' => 'soho-tr069-parm-fail',
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.',
                               'Repair' => 'Check HGU TR069 parameters to see why failed to be provisioned.',
                               'Type' => 'SOHO ONT General Supplemental'
                             },
                     '13' => {
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP voltage',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold',
                               'Number' => 'soho-sup-sfp-volt-high'
                             },
                     '1' => {
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT.  2. Retry the download again.  3. Reload the ONT image on the OLT.  Call Nokia customer service.',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.',
                              'Number' => 'soho-sup-sw-file-error'
                            },
                     '19' => {
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Number' => 'soho-sup-olt-rx-hi-warn',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.'
                             },
                     '24' => {
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.',
                               'Number' => 'soho-sup-poe-overload-yell',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check the Power of PDs under the ONT.'
                             },
                     '16' => {
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (Decrease the number of ONT or remove optical attenuator)',
                               'Number' => 'soho-sup-olt-rx-low',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,'
                             },
                     '15' => {
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support loop detection',
                               'Description' => 'ONT loop detection configuration mismatch',
                               'Number' => 'soho-sup-ld-cfg-mism'
                             },
                     '5' => {
                              'Number' => 'soho-sup-emergency-call',
                              'Description' => 'Emergency Call active on ONT.',
                              'Repair' => 'Indication that an emergency phone call is active.  Wait for the call to terminate. Note: During an emergency call, no upgrade or modification to the system should be performed which could cause call termination.',
                              'Type' => 'SOHO ONT General Supplemental'
                            },
                     '25' => {
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.',
                               'Number' => 'soho-opti-malfunc'
                             },
                     '18' => {
                               'Number' => 'soho-sup-olt-rx-lo-warn',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SOHO ONT General Supplemental'
                             },
                     '21' => {
                               'Repair' => '1. Check OLT and/or ONT to see why failed to tune.',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Number' => 'soho-sup-ont-tune-fail',
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT.  Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair  AND  Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2 . NOTE:  This alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1)'
                             },
                     '8' => {
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU',
                              'Number' => 'soho-sup-poe-exceed-max',
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output'
                            },
                     '4' => {
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.',
                              'Number' => 'soho-sup-temp-shutoff',
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature'
                            },
                     '2' => {
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Description' => 'Fan Failure at the ONT/ONU',
                              'Number' => 'soho-sup-fan-failure'
                            },
                     '20' => {
                               'Description' => 'ONU lost the TOD sync from OLT',
                               'Number' => 'soho-sup-tod-out-sync',
                               'Type' => 'SOHO ONT General Supplemental',
                               'Repair' => '-'
                             },
                     '7' => {
                              'Type' => 'SOHO ONT General Supplemental',
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO ,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'Number' => 'soho-sup-swverctrl-err'
                            }
                   },
          '164' => {
                     '11' => {
                               'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                               'Number' => 'sfu-gen-sw-dnload-p',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'Not a problem. This is a transient condition that self clears once download activity ceases.'
                             },
                     '12' => {
                               'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or  2. Change the physical ONT so that the reported Version ID will match the provisioned Version ID.',
                               'Type' => 'SFU ONT General',
                               'Number' => 'sfu-gen-eqpt-vers-mis',
                               'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT'
                             },
                     '9' => {
                              'Number' => 'sfu-gen-sw-act-fail',
                              'Description' => 'ONT failed to activate the passive image designated by the OLT.',
                              'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Type' => 'SFU ONT General'
                            },
                     '17' => {
                               'Description' => 'ONT Mismatch detected between actual and planned upstream rate.',
                               'Number' => 'sfu-gen-us-rate-mis',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'Correct the ONT configuration for the uptream rate.'
                             },
                     '1' => {
                              'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications)',
                              'Number' => 'sfu-gen-omci-fail',
                              'Type' => 'SFU ONT General',
                              'Repair' => 'Attempt to restart the ONT.'
                            },
                     '3' => {
                              'Description' => 'Loss of external AC power to the ONT',
                              'Number' => 'sfu-gen-ac-pwr-fail',
                              'Type' => 'SFU ONT General',
                              'Repair' => 'Wait for or repair AC power to ONT.'
                            },
                     '23' => {
                               'Repair' => 'Provisioned attributes failed to be provisioned in ONT.  Check ONTs supported features. Delete the ONT and reprovision.',
                               'Type' => 'SFU ONT General',
                               'Number' => 'sfu-gen-eqpt-prov-sa',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes'
                             },
                     '16' => {
                               'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                               'Number' => 'sfu-gen-sw-vers-mis',
                               'Type' => 'SFU ONT General',
                               'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.'
                             },
                     '6' => {
                              'Description' => 'Battery is provisioned and present, but cannot recharge',
                              'Number' => 'sfu-gen-bat-fail',
                              'Type' => 'SFU ONT General',
                              'Repair' => 'Customer needs to replace.'
                            },
                     '31' => {
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting',
                               'Number' => 'sfu-gen-eqpt-prov-nsa',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT.  Check supported capabilites of ONT and deprovision unsupported features.'
                             },
                     '5' => {
                              'Repair' => 'If power is present, determine why battery wont charge, or why its low.',
                              'Type' => 'SFU ONT General',
                              'Number' => 'sfu-gen-bat-low',
                              'Description' => 'Battery charge is low'
                            },
                     '30' => {
                               'Repair' => 'Check Received Optical signal and increase signal level.',
                               'Type' => 'SFU ONT General',
                               'Number' => 'sfu-gen-opt-sig-low',
                               'Description' => 'Received Optical signal level is too LOW'
                             },
                     '28' => {
                               'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                               'Number' => 'sfu-gen-nw-time-err',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server.  A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server.  Note: If the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised.  To troubleshoot, 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.'
                             },
                     '29' => {
                               'Description' => 'Received Optical signal level is too HIGH',
                               'Number' => 'sfu-gen-opt-sig-high',
                               'Type' => 'SFU ONT General',
                               'Repair' => 'Check ReceivedOptical signal and decrease signal level.'
                             },
                     '4' => {
                              'Number' => 'sfu-gen-bat-missing',
                              'Description' => 'Battery is provisioned for ONT, but is missing',
                              'Repair' => 'Change provisioning or determine why battery is missing.',
                              'Type' => 'SFU ONT General'
                            },
                     '8' => {
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Type' => 'SFU ONT General',
                              'Number' => 'sfu-gen-sw-dnload-f',
                              'Description' => 'Download of software to ONT has failed'
                            },
                     '2' => {
                              'Repair' => 'Command another ONT self-test.  If Pass, OK. If Fail, implement creative diagnostics.',
                              'Type' => 'SFU ONT General',
                              'Number' => 'sfu-gen-eqpt-selftest',
                              'Description' => 'ONT has failed a self-test (either autonomous or operator commanded)'
                            }
                   },
          '139' => {
                     '3' => {
                              'Number' => 'meg-dhcp-rtpunreach',
                              'Description' => 'The DHCP server is unreachable for RTP on this board',
                              'Repair' => '1. Manually Configure  the RTP  with a static IP address. Or. 2. Successfully  get an IP address from DHCP server.',
                              'Type' => 'VoicePluginUnit'
                            },
                     '2' => {
                              'Description' => 'The DHCP server is unreachable on this board',
                              'Number' => 'meg-dhcp-unreach',
                              'Type' => 'VoicePluginUnit',
                              'Repair' => '1. Manually Configure the MGC with a static IP address. Or  2. Successfully get an IP address from DHCP server.'
                            },
                     '5' => {
                              'Description' => 'The MGI IP info retrieved by DHCP is collided with IVPS IP info.',
                              'Number' => 'meg-dhcp-signalipclash',
                              'Type' => 'VoicePluginUnit',
                              'Repair' => 'Check the collision between MGI IP info retrieved by DHCP and IVPS IP info.'
                            },
                     '4' => {
                              'Repair' => 'Check the collision between IVPS IP info retrieved by DHCP and MGI IP info.',
                              'Type' => 'VoicePluginUnit',
                              'Number' => 'meg-dhcp-rtpipclash',
                              'Description' => 'The IVPS IP info retrieved by DHCP is collided with MGI IP info.'
                            }
                   },
          '91' => {
                    '1' => {
                             'Number' => 'ont-uni-ds-drpd-fr-tc',
                             'Description' => 'Downstream (from PON, out physical service interface) Layer 2 dropped frames. The supported interfaces currently include: - ontServicesLAN, - ontServicesVDSL, and - ontServicesMoCA.',
                             'Repair' => '1. Check Receive PON signal at ONT. 2. Check Transmit PON signal at OLT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.',
                             'Type' => 'ONT L2 UNI Ethernet TCA'
                           },
                    '2' => {
                             'Type' => 'ONT L2 UNI Ethernet TCA',
                             'Repair' => '1. Check PON signal at ONT. 2. Check UNI interface physical signal. 3. Reset ONT. 4. If PM counts persist, replace ONT.',
                             'Description' => 'Upstream (from physical interface toward PON) Layer 2 dropped frames. The supported interfaces currently include: - ontServicesLAN, - ontServicesVDSL,  and - ontServicesMoCA.',
                             'Number' => 'ont-uni-up-drpd-fr-tc'
                           }
                  },
          '61' => {
                    '4' => {
                             'Type' => 'ONT Services Video',
                             'Repair' => '1. Check RF Video output level for being too low. 2. If Level too low, replace failed ONT. 3. Else RESET ONT. 4. Replace ONT if failure persists.',
                             'Description' => 'A condition meaning the RF Video signal being generated out the ONT has a low power level.',
                             'Number' => 'ont-svc-video-pw-low'
                           },
                    '1' => {
                             'Repair' => 'The provisioned VIDEO Service was rejected by the ONT during OMCI configuration requests. Verify RF Video Overlay service capability of ONT. Restart ONT to see if problem persists, or delete unsupported Video port. (Note: This service is for Video Overlay).',
                             'Type' => 'ONT Services Video',
                             'Number' => 'ont-svc-video-conf-mis',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the Video service.'
                           },
                    '3' => {
                             'Number' => 'ont-svc-video-pw-high',
                             'Description' => 'A condition meaning the RF Video signal being generated out the ONT has a high power level.',
                             'Repair' => '1. Check RF Video output level for being too high. 2. If Level too high, replace failed ONT. 3. Else RESET ONT. 4. Replace ONT if failure persists.',
                             'Type' => 'ONT Services Video'
                           }
                  },
          '222' => {
                     '1' => {
                              'Repair' => 'Check the if the port or lag on which the path is configured  is operational down or if the corresponding path-mep has encountered a ccm-failure. If the port / lag is oper-up and there  is no ccm failure for the path-mep,then the Eth-Ring-Path is blocked due to normal protocol functionality,in this case no action is required.',
                              'Type' => 'IHUB ETH-RING',
                              'Number' => 'eth-ring-path-block',
                              'Description' => 'The alarm is raised when eth-ring path forward state changes to blocking.  The alarm is cleared when: the eth-ring path forward state changes to forwarding, the eth-ring path is administratively shutdown, the eth-ring instance is administratively shutdown. Note:  Manual clearing is not supported.'
                            }
                   },
          '142' => {
                     '2' => {
                              'Repair' => 'A condition whereby the system has detected a STP root-guard violation.  When root guard is enabled for the access interface, this condition can occur when a port that has STP enabled is attempting to become root (has a better STP priority vector).Possible reasons: 1, STP Peers are indicating they have higher Bridge address or priority.Possible Solutions: 1. Configure STP Peers to have a lower Bridge Priority. 2. Check for possible spoofing by untrusted equipment that is attempting to become Root via the alarmed port.',
                              'Type' => 'IHUB L2FWD',
                              'Number' => 'l2fw-stp-root-guard',
                              'Description' => 'The alarm is raised when there is an STP root-guard violation. This can occur only when root guard is enabled for the access interface.  It happens when a port/lag has STP enabled and is attempting to become root (has a better STP priority vector). The alarm is cleared when the m-VPLS service or the STP or the STP SAP or the port/lag is shutdown. Otherwise it needs manual clearing by the operator. Possible reasons: 1. STP Peers are indicating they have higher Bridge address or priority  Note: May require MANUAL clearing.'
                            },
                     '1' => {
                              'Description' => 'The alarm is raised when an STP exception condition is present. It is cleared when the STP exception condition no longer exists or when the m-VPLS service or the STP or the STP SAP or the port/lag is shutdown. A condition detected by STP on a port/lag. Possible reasons:detection of a topology loop.',
                              'Number' => 'l2fw-stp-exception',
                              'Type' => 'IHUB L2FWD',
                              'Repair' => 'A condition detected by STP on a port. Possible reasons: detection of a topology loop. Possible solutions: Check STP Peer to see if misconfigured to flood BPDUs, and its Ethernet ports are cabled together.'
                            }
                   },
          '216' => {
                     '1' => {
                              'Type' => 'IHUB RSVP',
                              'Repair' => 'Check the peer configuration and operational status. Check if the peer is part of lsp path (which is active)',
                              'Description' => 'The alarm is raised when the RSVP Neighbor state changes to inactive. (Ie., When the particular neighbor hello-timeout happens.)  The alarm is cleared when  .     RSVP Neighbor state changes to active  .     IP interface is shutdown .     RSVP interface is  shutdown .     RSVP instance is shutdown Otherwise it needs manual clearing by the operator.  Index2 = Neighbor Index (non zero value in which the Virtual Index can not overlap between alarms; to be used as Index2 when manually clearing the alarm)  Additional Info contains: IPInterfaceName, Neighbor-Address vRtrRsvpIfVRtrIfIndex  Note: May require MANUAL clearing.',
                              'Number' => 'rsvp-neighbor-down'
                            },
                     '2' => {
                              'Description' => 'The alarm is raised when the RSVP protocol Instance goes down.   The alarm is cleared when  .    RSVP protocol is restarted .    RSVP instance is shutdown   Index2 = 0 Additional Info contains: empty string.',
                              'Number' => 'rsvp-neighbor-down',
                              'Type' => 'IHUB RSVP',
                              'Repair' => 'Check MPLS admin status Check RSVP/MPLS  configuration  Check memory usage for RSVP/MPLS'
                            }
                   },
          '204' => {
                     '1' => {
                              'Repair' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned TR069 management server. Possible reasons are:         1. It is not supported by the ONT.         2. Some parameters are not proper Possible solutions are to restart ONT, restart LT, or to deprovision the TR069 management server since not supported.',
                              'Type' => 'ONT TR069SERV',
                              'Number' => 'ont-tr069-serv-mis',
                              'Description' => 'A condition meaning that either the ONT did not accept the configuration requests for the provisioned TR069 management server'
                            }
                   },
          '108' => {
                     '1' => {
                              'Type' => 'EthSFP',
                              'Repair' => 'Check physical line.',
                              'Description' => 'User SFP loss-of-signal.',
                              'Number' => 'user-sfp-los'
                            },
                     '2' => {
                              'Repair' => 'Check SFP module.',
                              'Type' => 'EthSFP',
                              'Number' => 'user-sfp-tx-fail',
                              'Description' => 'User SFP Tx failure.'
                            },
                     '3' => {
                              'Number' => 'user-sfp-not-prst',
                              'Description' => 'User SFP is not detected.',
                              'Repair' => 'Check SFP present.',
                              'Type' => 'EthSFP'
                            },
                     '5' => {
                              'Repair' => 'Check SFP temperature.',
                              'Type' => 'EthSFP',
                              'Number' => 'user-sfp-t-exceed',
                              'Description' => 'User SFP temperature exceeds the threshold which is same as the temperature to cause board in thermal major alarm.'
                            },
                     '4' => {
                              'Type' => 'EthSFP',
                              'Repair' => 'Check SFP module ID.',
                              'Description' => 'User SFP does not have valid Nokia ID.',
                              'Number' => 'user-sfp-inv-id'
                            },
                     '6' => {
                              'Type' => 'EthSFP',
                              'Repair' => 'Check SFP type.',
                              'Description' => 'User SFP mismatches the configured speed rate (100Mbps / 1Gbps).',
                              'Number' => 'user-sfp-mismatch'
                            }
                   },
          '151' => {
                     '11' => {
                               'Repair' => 'Check if the NTP servers are operational and reachable.',
                               'Type' => 'IHUB Equipment',
                               'Number' => 'ntp-comm-lost',
                               'Description' => 'No response is received from the NTP servers.'
                             },
                     '9' => {
                              'Type' => 'IHUB Equipment',
                              'Repair' => 'Check for possible network, equipment and facility alarms and clear. If problem persists, reset NT card. Replace NT card.',
                              'Description' => 'The alarm is raised when the IHUB processor has exceeded its processing limits. The alarm is cleared when the IHUB processor load drops below the processing limits.',
                              'Number' => 'ihub-proc-overload'
                            },
                     '6' => {
                              'Number' => 'ihub-link-fail',
                              'Description' => 'The IHUB peer-to-peer Hi-Gig Data link bus has a failure (near end and/or far end).  This fault is declared when a IHUB LOL near end or far end failure can not be isolated.',
                              'Repair' => 'Check status of both NTs for normal operation. Replace Peer NT. If fault persists, replace this NT.',
                              'Type' => 'IHUB Equipment'
                            },
                     '1' => {
                              'Description' => 'The IHUB (Core1-to-Core1) peer-to-peer communications (between NTs) has failed.  This is across the peer-to-peer Hi-Gig (XAUI) bus.',
                              'Number' => 'ihub-peer-comm',
                              'Type' => 'IHUB Equipment',
                              'Repair' => 'Check status of both NTs for normal operation.  Perform board reboot or replace board if failure persists.'
                            },
                     '2' => {
                              'Description' => 'An IHUB software application/driver exception, software bulksync error, or a discovery (ping) failure has occurred. The alarm clears when the associated fault is no longer active.',
                              'Number' => 'ihub-sw-fail',
                              'Type' => 'IHUB Equipment',
                              'Repair' => 'If failure persists, inform Nokia.'
                            },
                     '10' => {
                               'Number' => 'ihub-out-of-mem',
                               'Description' => 'The alarm is raised from the moment the available NE memory is insufficient for allocation to a task. The alarm can only be raised again when such condition occurs, after it has been cleared manually by the operator. Additional Info contains:  Module    The Software Module name string includes various protocol modules. Max string length is 33 characters. Note: Requires MANUAL clearing.',
                               'Repair' => 'Try reset of NT to clean up memory depletion.  If fault persists, contact Nokia Technical Assistance Center.',
                               'Type' => 'IHUB Equipment'
                             },
                     '3' => {
                              'Type' => 'IHUB Equipment',
                              'Repair' => 'If failure persists, replace NT board.',
                              'Description' => 'The IHUB hardware has hardware failures detected by the IHUB software.  Such failures include Broadcom switch chip errors such as SDK failure or Broadcom failure.',
                              'Number' => 'ihub-hw-fail'
                            }
                   },
          '188' => {
                     '1' => {
                              'Number' => 'ont-ip-host-mismatch',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned ONT IP host.',
                              'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned ONT IP host. Possible reasons are:         1.  The interface is not supported by the ONT.         2.  LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the IP HOST since not supported.',
                              'Type' => 'ONT IP HOST'
                            },
                     '2' => {
                              'Type' => 'ONT IP HOST',
                              'Repair' => 'Check that network specific extensions file is available.',
                              'Description' => 'The voice service profile attempted to access a network specific extensions file that is not available.',
                              'Number' => 'ont-ip-host-file'
                            }
                   },
          '230' => {
                     '1' => {
                              'Description' => 'Temperature is lower than low threshold.',
                              'Number' => 'ont-gen-temp-low',
                              'Type' => 'ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP temperature.'
                            },
                     '13' => {
                               'Repair' => 'Check and decrease ONT SFP bias.',
                               'Type' => 'ONT General Supplemental 2',
                               'Number' => 'ont-gen-bias-hwarn',
                               'Description' => 'Bias is higher than warn threshold.'
                             },
                     '14' => {
                               'Number' => 'ont-gen-bias-lwarn',
                               'Description' => 'Bias is lower than warn threshold.',
                               'Repair' => 'Check and increase ONT SFP bias.',
                               'Type' => 'ONT General Supplemental 2'
                             },
                     '3' => {
                              'Type' => 'ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Description' => 'Tx power is higher than high threshold.',
                              'Number' => 'ont-gen-tx-pwr-high'
                            },
                     '10' => {
                               'Repair' => 'Check and increase ONT SFP temperature.',
                               'Type' => 'ONT General Supplemental 2',
                               'Number' => 'ont-gen-temp-lwarn',
                               'Description' => 'Temperature is lower than warn threshold.'
                             },
                     '11' => {
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Type' => 'ONT General Supplemental 2',
                               'Number' => 'ont-gen-volt-hwarn',
                               'Description' => 'Voltage is higher than warn threshold.'
                             },
                     '12' => {
                               'Description' => 'Voltage is lower than warn threshold.',
                               'Number' => 'ont-gen-volt-lwarn',
                               'Type' => 'ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP voltage.'
                             },
                     '9' => {
                              'Type' => 'ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP temperature.',
                              'Description' => 'Temperature is higher than warn threshold.',
                              'Number' => 'ont-gen-temp-hwarn'
                            },
                     '5' => {
                              'Repair' => 'Check and decrease ONT SFP Rx power.',
                              'Type' => 'ONT General Supplemental 2',
                              'Number' => 'ont-gen-rx-hwarn',
                              'Description' => 'Rx power is higher than warn threshold.'
                            },
                     '7' => {
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Type' => 'ONT General Supplemental 2',
                              'Number' => 'ont-gen-tx-hwarn',
                              'Description' => 'Tx power is higher than warn threshold.'
                            },
                     '2' => {
                              'Number' => 'ont-gen-volt-low',
                              'Description' => 'Voltage is lower than low threshold.',
                              'Repair' => 'Check and increase ONT SFP voltage.',
                              'Type' => 'ONT General Supplemental 2'
                            },
                     '8' => {
                              'Number' => 'ont-gen-tx-lwarn',
                              'Description' => 'Tx power is lower than warn threshold.',
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'Type' => 'ONT General Supplemental 2'
                            },
                     '6' => {
                              'Repair' => 'Check and increase ONT SFP Rx power.',
                              'Type' => 'ONT General Supplemental 2',
                              'Number' => 'ont-gen-rx-lwarn',
                              'Description' => 'Rx power is lower than warn threshold.'
                            },
                     '4' => {
                              'Description' => 'Bias is lower than lower threshold.',
                              'Number' => 'ont-gen-bias-low',
                              'Type' => 'ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP bias.'
                            }
                   },
          '206' => {
                     '4' => {
                              'Number' => 'rx-power-low-alarm',
                              'Description' => 'The Rx optical power is lower than the configured alarm low threshold This alarm is used for NT/NTIO ports only.',
                              'Repair' => 'Check Rx Optical signal power and increase signal level.',
                              'Type' => 'RSSI TCA'
                            },
                     '8' => {
                              'Description' => 'The voltage is lower than the configured alarm low threshold.',
                              'Number' => 'volt-low-alarm',
                              'Type' => 'RSSI TCA',
                              'Repair' => 'Check voltage and increase voltage'
                            },
                     '2' => {
                              'Repair' => 'Check Tx power and increase signal level',
                              'Type' => 'RSSI TCA',
                              'Number' => 'tx-power-low-alarm',
                              'Description' => 'The Tx optical power is lower than the configured alarm low threshold.'
                            },
                     '20' => {
                               'Repair' => 'Check temperature and increase temperature',
                               'Type' => 'RSSI TCA',
                               'Number' => 'temp-low-warn',
                               'Description' => 'The temperature is lower than the configured warning low threshold.'
                             },
                     '7' => {
                              'Type' => 'RSSI TCA',
                              'Repair' => 'Check voltage and decrease voltage',
                              'Description' => 'The voltage is higher than the configured alarm high threshold.',
                              'Number' => 'volt-high-alarm'
                            },
                     '18' => {
                               'Number' => 'volt-low-warn',
                               'Description' => 'The voltage is lower than the configured warning low threshold.',
                               'Repair' => 'Check voltage and increase voltage',
                               'Type' => 'RSSI TCA'
                             },
                     '6' => {
                              'Repair' => 'Check Tx bias and increase Bias',
                              'Type' => 'RSSI TCA',
                              'Number' => 'tx-biascur-low-alarm',
                              'Description' => 'The Tx bias Current is lower than the configured alarm low threshold.'
                            },
                     '19' => {
                               'Repair' => 'Check temperature and decrease temperature',
                               'Type' => 'RSSI TCA',
                               'Number' => 'temp-high-warn',
                               'Description' => 'The temperature is higher than the configured warning high threshold.'
                             },
                     '16' => {
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check Tx bias and increase Bias',
                               'Description' => 'The Tx bias Current is lower than the configured warning low threshold.',
                               'Number' => 'tx-biascur-low-warn'
                             },
                     '15' => {
                               'Description' => 'The Tx bias Current is higher than the configured warning high threshold.',
                               'Number' => 'tx-biascur-high-warn',
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check Tx bias and decrease Bias'
                             },
                     '5' => {
                              'Repair' => 'Check Tx bias and decrease Bias',
                              'Type' => 'RSSI TCA',
                              'Number' => 'tx-biascur-high-alarm',
                              'Description' => 'The Tx bias Current is higher than the configured alarm high threshold.'
                            },
                     '9' => {
                              'Repair' => 'Check temperature and decrease temperature',
                              'Type' => 'RSSI TCA',
                              'Number' => 'temp-high-alarm',
                              'Description' => 'The temperature is higher than the configured alarm high threshold.'
                            },
                     '17' => {
                               'Description' => 'The voltage is higher than the configured warning high threshold.',
                               'Number' => 'volt-high-warn',
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check voltage and decrease voltage'
                             },
                     '11' => {
                               'Description' => 'The Tx optical power is higher than the configured warning high threshold.',
                               'Number' => 'tx-power-high-warn',
                               'Type' => 'RSSI TCA',
                               'Repair' => 'Check Tx power and decrease singal level'
                             },
                     '12' => {
                               'Number' => 'tx-power-low-warn',
                               'Description' => 'The Tx optical power is lower than the configured warning low threshold.',
                               'Repair' => 'Check Tx power and increase signal level',
                               'Type' => 'RSSI TCA'
                             },
                     '3' => {
                              'Number' => 'rx-power-high-alarm',
                              'Description' => 'The Rx optical power is higher than the configured alarm high threshold.  This alarm is used for NT/NTIO ports only.',
                              'Repair' => 'Check Rx Optical signal power and decrease signal level.',
                              'Type' => 'RSSI TCA'
                            },
                     '10' => {
                               'Number' => 'temp-low-alarm',
                               'Description' => 'The temperature is lower than the configured alarm low threshold.',
                               'Repair' => 'Check temperature and increase temperature',
                               'Type' => 'RSSI TCA'
                             },
                     '14' => {
                               'Number' => 'rx-power-low-warn',
                               'Description' => 'The Rx optical power is lower than the configured warning low threshold.This alarm is used for NT/NTIO ports only.',
                               'Repair' => 'Check Rx Optical signal power and increase signal level.',
                               'Type' => 'RSSI TCA'
                             },
                     '13' => {
                               'Repair' => 'Check Rx Optical signal power and decrease signal level.',
                               'Type' => 'RSSI TCA',
                               'Number' => 'rx-power-high-warn',
                               'Description' => 'The Rx optical power is higher than the configured warning high threshold.This alarm is used for NT/NTIO  ports only.'
                             },
                     '1' => {
                              'Repair' => 'Check Tx power and decrease singal level',
                              'Type' => 'RSSI TCA',
                              'Number' => 'tx-power-high-alarm',
                              'Description' => 'The Tx optical power is higher than the configured alarm high threshold.'
                            }
                   },
          '131' => {
                     '1' => {
                              'Type' => 'LSM Redundancy',
                              'Repair' => 'Check link on standby LSM. Check standby boards. Wait for Quench time-out.',
                              'Description' => 'LSM Group Switchover capability in a redundant system has been lost. Index1 = actual slotId of the LSM pair (i.e. the slotId of the preferred active LSM).',
                              'Number' => 'loss-lsmswp-cap'
                            },
                     '2' => {
                              'Repair' => 'Check the xVPS pair Data',
                              'Type' => 'LSM Redundancy',
                              'Number' => 'inv-xvps-pair-data',
                              'Description' => 'When xVPS pair is configured in redundant operation, the data of the active board is different from the standby board. Index1 = actual slotId of the LSM pair (i.e. the slotId of the preferred active LSM).'
                            }
                   },
          '106' => {
                     '5' => {
                              'Description' => 'Downstream load overflow.',
                              'Number' => 'dw-overflow',
                              'Type' => 'TrafficOverflow',
                              'Repair' => 'Check LT load in downstream.'
                            },
                     '3' => {
                              'Repair' => 'Check LT load to OBC in upstream.',
                              'Type' => 'TrafficOverflow',
                              'Number' => 'upobc-overflow',
                              'Description' => 'Upstream load to OBC overflow.'
                            },
                     '2' => {
                              'Description' => 'Upstream load overflow.',
                              'Number' => 'up-overflow',
                              'Type' => 'TrafficOverflow',
                              'Repair' => 'Check LT load in upstream.'
                            },
                     '1' => {
                              'Description' => 'LT load overflow.',
                              'Number' => 'fanout',
                              'Type' => 'TrafficOverflow',
                              'Repair' => 'Check LT Load.'
                            },
                     '6' => {
                              'Repair' => 'Check Voice and Video load.',
                              'Type' => 'TrafficOverflow',
                              'Number' => 'lwpri-overflow',
                              'Description' => 'The number of BE and CF packets dropped exceed threshold.'
                            },
                     '4' => {
                              'Type' => 'TrafficOverflow',
                              'Repair' => 'Check LT load to OBC in downstream.',
                              'Description' => 'Downstream load to OBC overflow.',
                              'Number' => 'dwobc-overflow'
                            }
                   },
          '130' => {
                     '26' => {
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the power supply.',
                               'Description' => 'Alarm notifying all LTs are powered down/powered up due to swithover of power supply from main power to backup battery and vice-versa. Alarm raised when all LTs are powered down due to swithover of power supply from main power to backup battery. Alarm gets cleared, when all LTs are powered up after switchover of power supply from backup battery to main power. Applicable for 7363 MX equipment.',
                               'Number' => 'low-pwr-all-lt-down'
                             },
                     '18' => {
                               'Description' => 'Applicable to 7363 ISAM MX. Local DC B power failure. 7363 ISAM MX : no impact on functionality, local DC A takes over (if installed). If 7363-MX is intentionally powered from a single DC power feed, then this alarm will be raised when DC B is missing.',
                               'Number' => 'dc-b-fail',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check that the DC B power source, is sourcing power.'
                             },
                     '21' => {
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Close the box asap, as to avoid permanent damage because of weather influence.',
                               'Description' => 'The sealed box is open.',
                               'Number' => 'sealed-box-open'
                             },
                     '8' => {
                              'Number' => 'bat-low',
                              'Description' => 'Applicable for AC module of 7362 ISAM DF/SF. Battery charge is low.',
                              'Repair' => 'Charge the battery unit.',
                              'Type' => 'EquipHolder_2'
                            },
                     '2' => {
                              'Description' => 'Applicable for network-powered variant of the 7330 ISAM FTTN ANSI (+-190VDC RFT-V). One or both of the +- 190VDC power feeds is missing. The 7330 ISAM FTTN ANSI variant has a hold-up module that allows at least 2 seconds operation without power. Applied as EquipHolder, so Alarm is not cleared when unit resets. Also applicable for a few other boards.',
                              'Number' => 'network-power-loss',
                              'Type' => 'EquipHolder_2',
                              'Repair' => 'Check that both RFT-V power sources are sourcing power.'
                            },
                     '20' => {
                               'Description' => 'Detecting water seepage i.e. water seeping/ingressing into the box.',
                               'Number' => 'water-seepage-in-box',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the environmental conditions of the box, if water has entered the box, consider replacing the box.'
                             },
                     '7' => {
                              'Number' => 'bat-fail',
                              'Description' => 'Applicable for AC module of 7362 ISAM DF/SF. Battery is provisioned and present, but cannot recharge.',
                              'Repair' => 'Replace the battery unit.',
                              'Type' => 'EquipHolder_2'
                            },
                     '9' => {
                              'Number' => 'bat-a-fail',
                              'Description' => 'Applicable to FX only : power source BAT-A not available Alarm. No impact on functionality, BAT-B takes over.',
                              'Repair' => '-',
                              'Type' => 'EquipHolder_2'
                            },
                     '17' => {
                               'Repair' => 'Check that the DC A power source, is sourcing power.',
                               'Type' => 'EquipHolder_2',
                               'Number' => 'dc-a-fail',
                               'Description' => 'Applicable to 7360 ISAM SX-48V ANSI / 7363 ISAM MX. Local DC A power failure. 7363 ISAM MX : no impact on functionality, local DC B takes over (if installed). If 7363-MX is intentionally powered from a single DC power feed, then this alarm will be raised when DC A is missing. 7360 ISAM SX-48V ANSI : no impact on functionality, AC or NetworkPower takes over (if installed).'
                             },
                     '12' => {
                               'Number' => 'ac-vol-out-range',
                               'Description' => 'AC over-voltage or under-voltage.',
                               'Repair' => 'Check AC supply.',
                               'Type' => 'EquipHolder_2'
                             },
                     '23' => {
                               'Description' => 'Applicable for DC module of 7362 ISAM DF/SF. When DC B power input voltage is lower than default low threshold or input voltage is higher than default high threshold, alarm is raised.',
                               'Number' => 'dc-b-vol-outrange',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the input voltage of the concerned power unit.'
                             },
                     '10' => {
                               'Description' => 'Applicable to FX only : power source BAT-B not available alarm. No impact on functionality, BAT-A takes over.',
                               'Number' => 'bat-b-fail',
                               'Type' => 'EquipHolder_2',
                               'Repair' => '-'
                             },
                     '3' => {
                              'Description' => 'Monitoring circuits have detected a hardware fault internal to the unit. The fault cannot be repaired in the field (non-FRU section of unit).',
                              'Number' => 'hw-fault',
                              'Type' => 'EquipHolder_2',
                              'Repair' => 'Replace the failed unit.'
                            },
                     '13' => {
                               'Number' => 'network-power-loss-b',
                               'Description' => 'Applicable for network-powered variant of the 7330 ISAM FTTN ANSI / 7360 ISAM SX-48V ANSI (190VDC RFT-V). One of the 190VDC power feeds is missing or failing (power feed B). The 7330 ISAM FTTN ANSI / 7360 ISAM SX-48V ANSI variant has a hold-up module that allows at least 2 seconds operation without power. Applied as EquipHolder, so Alarm is not cleared when unit resets.',
                               'Repair' => 'Check that both RFT-V power sources are sourcing power (chain B).',
                               'Type' => 'EquipHolder_2'
                             },
                     '22' => {
                               'Description' => 'Applicable for DC module of 7362 ISAM DF/SF. When DC A power input voltage is lower than default low threshold or input voltage is higher than default high threshold, alarm is raised.',
                               'Number' => 'dc-a-vol-outrange',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Check the input voltage of the concerned power unit.'
                             },
                     '6' => {
                              'Type' => 'EquipHolder_2',
                              'Repair' => 'Connect battery unit.',
                              'Description' => 'Applicable for AC module of 7362 ISAM DF/SF. Battery is provisioned for AC module, but is missing.',
                              'Number' => 'bat-missing'
                            },
                     '19' => {
                               'Description' => 'Inform the operator if the detected power mode is different from the planned power mode.',
                               'Number' => 'plan-power-mismatch',
                               'Type' => 'EquipHolder_2',
                               'Repair' => 'Adapt the planned powerMode, or replace the power supply.'
                             },
                     '16' => {
                               'Repair' => 'Check that the RFT-V power source has correct voltage.',
                               'Type' => 'EquipHolder_2',
                               'Number' => 'sem-ups-fail',
                               'Description' => 'Applicable to 7360 ISAM SX-48V ANSI/ 7363 ISAM MX. External power supply (190VDC RFT-V) voltage has fallen to a dangerously low level.'
                             },
                     '24' => {
                               'Number' => 'inlet-temp-major',
                               'Description' => 'This alarm will be raised, when the ambient inlet temperature exceeds 65C. Applicable for 7363 ISAM MX equipment.',
                               'Repair' => 'Check the FAN and check the dust filter of the FAN if any.',
                               'Type' => 'EquipHolder_2'
                             },
                     '15' => {
                               'Number' => 'sem-ac-power-fail',
                               'Description' => 'Applicable to 7360 ISAM SX-48V ANSI / 7363 ISAM MX : AC variants of SEMS. For 7360 ISAM SX-48V ANSI / 7363 ISAM MX the AC power input has failed and the 7360 ISAM SX-48V ANSI / 7363 ISAM MX is running on hold-up power or local -48V power or Battery.',
                               'Repair' => 'Check that the AC power source is sourcing power.',
                               'Type' => 'EquipHolder_2'
                             },
                     '25' => {
                               'Number' => 'inlet-temp-critical',
                               'Description' => 'This alarm will be raised, when the ambient inlet temperature exceeds 70C. Applicable for 7363 ISAM MX equipment.',
                               'Repair' => 'Check the FAN and check the dust filter of the FAN if any.',
                               'Type' => 'EquipHolder_2'
                             }
                   },
          '55' => {
                    '8' => {
                             'Repair' => 'No repair necessary, indication that more than one device use same mac to authenticate.',
                             'Type' => 'authentication',
                             'Number' => 'auth-mac-conflict',
                             'Description' => 'This alarm is raised when current MAC address has established a session already or when the authentication process failed for client\'s MAC address since it conflicted with configured static MAC address, cleared when a new authentication process on this port start or the old session is cleared.'
                           },
                    '9' => {
                             'Repair' => 'Check configuration of RADIUS server.',
                             'Type' => 'authentication',
                             'Number' => 'user-pwd-fault',
                             'Description' => 'This alarm is raised when client\'s username or password is invalid, or current username has established a session already. Cleared when a new authentication process on this port start or the old session is cleared.'
                           },
                    '7' => {
                             'Description' => 'This alarm is raised when server distribute vlanID or QoS profile ID mismatch before and after re-authenticaton, or distribute un-preconfigured vlanID or QoS profile ID, or distributed dynamic vlan has been attached static mac @ on by VSA, tunnel or other ways. Cleared when new authentication process on this port start.',
                             'Number' => 'vsa-info-invalid',
                             'Type' => 'authentication',
                             'Repair' => 'Check configuration of RADIUS server.'
                           },
                    '2' => {
                             'Type' => 'authentication',
                             'Repair' => 'Check configuration of system. Check configuration of RADIUS server.',
                             'Description' => 'Failure to assign a VLAN for a user session: unknown VLAN: VLAN returned by RADIUS server is not locally configured in the system; or no VLAN: RADIUS server did not return a VLAN while no default VLAN is locally configured for the domain.',
                             'Number' => 'vlan-assign-fail'
                           }
                  },
          '51' => {
                    '4' => {
                             'Type' => 'LANX',
                             'Repair' => 'Check the local flash or remote file system or the availability of SW package.',
                             'Description' => 'LANX has rebooted from emergency boot package. Index 1 = not used. Index 2 = not used. Not Supported in ETSI release. Supported only for ECNT-A in ANSI.',
                             'Number' => 'reboot'
                           },
                    '3' => {
                             'Type' => 'LANX',
                             'Repair' => 'Check the local flash or remote file system or the availability of MIB database.',
                             'Description' => 'LANX database restore failure. Index 1 = not used. Index 2 = not used.',
                             'Number' => 'db-restore'
                           },
                    '7' => {
                             'Repair' => 'No special repair action. The collisions can be manually prohibited if needed.',
                             'Type' => 'LANX',
                             'Number' => 'collision-count',
                             'Description' => 'Occurrence of L2 Collisions in the system. Index1 = Not Used. Index 2 = Not Used.'
                           },
                    '5' => {
                             'Type' => 'LANX',
                             'Repair' => 'Check the SNTP server.',
                             'Description' => 'The SNTP server does not respond to the requested messages from LANX. Index 1 = not used. Index 2 = not used.',
                             'Number' => 'sntp-comm'
                           }
                  },
          '134' => {
                     '13' => {
                               'Number' => 'holdover',
                               'Description' => 'DPLL is in the holdover mode.',
                               'Repair' => 'DPLL is in the holdover mode.',
                               'Type' => 'Sync'
                             },
                     '1' => {
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for the corresponding BITS timing reference.  Check that there is no Alarm Indication Signal (AIS) on the corresponding BITS input.',
                              'Type' => 'Sync',
                              'Number' => 'bits-fail',
                              'Description' => 'Failure or unavailability of the BITS timing source. This alarm is only applicable for Enhanced Clock management.'
                            },
                     '14' => {
                               'Description' => 'Loss timing information due to LOS and EFD.',
                               'Number' => 'lti',
                               'Type' => 'Sync',
                               'Repair' => 'Loss timing information due to LOS and EFD, clock system is in the holdover mode.'
                             },
                     '3' => {
                              'Description' => 'System QL is lower than the configuration of the QL threshold for BITS-out, resulting in the shutoff of the BITS output. This alarm is only applicable for Enhanced Clock management.',
                              'Number' => 'bits-output-shutoff',
                              'Type' => 'Sync',
                              'Repair' => 'The configuration implies that the BITS output has been shutoff because the overall System QL has become worse than the configured mimimum QL for BITS output. Note that when the system clock is in free-running (i.e. has never been locked on any external clock source since the last reset), the BITS output signal is shut down and this alarm will also be raised. To get it cleared, the system must have been locked on a valid external clock source, at least once since the last system reset.'
                            },
                     '10' => {
                               'Number' => 'esmc-loss',
                               'Description' => 'SSM of syncE timing source is lost.',
                               'Repair' => 'SSM of syncE timing source is lost.',
                               'Type' => 'Sync'
                             },
                     '11' => {
                               'Number' => 'bits-output-exceed',
                               'Description' => 'System QL of clock system is lower than QL threshold of T4 out (QL is lower, clock quality is worse).',
                               'Repair' => 'System QL of clock system is lower than QL threshold of T4 out.',
                               'Type' => 'Sync'
                             },
                     '12' => {
                               'Type' => 'Sync',
                               'Repair' => 'Input timing clock QL is higher than QL threshold of input SyncE clock.',
                               'Description' => 'Input timing clock QL is lower than QL threshold of input SyncE clock (when SSM enable, QL threshold is available, BITS not support).',
                               'Number' => 'ql-input-exceed'
                             },
                     '9' => {
                              'Repair' => 'Frequency deviation of input clock signal exceed the threshold of frequency monitoring.',
                              'Type' => 'Sync',
                              'Number' => 'signal-efd',
                              'Description' => 'Frequency deviation of input clock signal exceed the threshold of frequency monitoring.'
                            },
                     '7' => {
                              'Description' => 'Failure or unavailability of the PON 8K source. This alarm is only applicable for Enhanced Clock management of 7363 MX / 7367 SX.',
                              'Number' => 'pon-8k-fail',
                              'Type' => 'Sync',
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for PON 8K timing reference. This could be due to a Loss of Signal. Note: this alarm is used for 7363 MX / 7367 SX.'
                            },
                     '2' => {
                              'Number' => 'synce-fail',
                              'Description' => 'Failure or unavailability of the SyncE timing source. This alarm is only applicable for Enhanced Clock management.',
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for the timing reference for the specified synchronous Ethernet port. This could be due to a Loss Of Signal, or the Frequency has deviated beyond the capture range of 4.7 ppm or the received SSM-QL value is below the minimum value that has been configured by the operator for allowing this source.',
                              'Type' => 'Sync'
                            },
                     '5' => {
                              'Number' => 'gnss-fail',
                              'Description' => 'Failure or unavailability of the GNSS ToD source. This alarm is only applicable for Enhanced Clock management.',
                              'Repair' => 'Check the peer equipment and connection between the alarming equipment and the ISAM for the corresponding GNSS timing reference interface. If the peer equipment is right connected, then the alarm is removed.',
                              'Type' => 'Sync'
                            },
                     '15' => {
                               'Type' => 'Sync',
                               'Repair' => 'Check all timing ToD references. If GNSS is nominated as external timing ToD input, check the signals at the GNSS inputs. If IEEE1588 is nominated as external timing ToD input, check the IEEE1588 ToD state.',
                               'Description' => 'System has been configured to work in autonomous mode and timing ToD is either in holdover mode or in free-run mode since all external timing ToD references are in failure.',
                               'Number' => 'tod-reference-fail'
                             },
                     '4' => {
                              'Number' => 'ieee1588-fail',
                              'Description' => 'Failure or unavailability of the IEEE1588 timing source. This alarm is only applicable for Enhanced Clock management.',
                              'Repair' => 'Check the peer equipment and connection between the equipment and the ISAM for the corresponding IEEE1588 timing reference.',
                              'Type' => 'Sync'
                            },
                     '6' => {
                              'Repair' => 'Connect 1588 resource and try to sync with hybrid mode.',
                              'Type' => 'Sync',
                              'Number' => 'ieee1588-hybrid-fail',
                              'Description' => 'Failure or unavailability of the IEEE1588 hybrid mode ToD source. This alarm is only applicable for Enhanced Clock management.'
                            },
                     '8' => {
                              'Type' => 'Sync',
                              'Repair' => 'Check whether clock signal is connected or not.',
                              'Description' => 'Loss of clock signal.',
                              'Number' => 'signal-loss'
                            }
                   },
          '1' => {
                   '5' => {
                            'Repair' => 'Check the peer equipment and link between peer equipment and the ISAM for all the timing references that correspond to the preferred timing mode. If the BITS mode is E1 or DS1, check that there is no Alarm Indication Signal (AIS) on the BITS inputs to the system.',
                            'Type' => 'Equip',
                            'Number' => 'preferred-mode',
                            'Description' => 'System has been configured to work in autonomous mode with both timing modes allowed and is not using the preferred timing mode since all timing references corresponding to the preferred timing mode are in failure. This alarm is only applicable for Basic Clock Management.  Index 2 = not used.'
                          },
                   '2' => {
                            'Type' => 'Equip',
                            'Repair' => 'Check SNTP server.',
                            'Description' => 'The SNTP server does not respond to the requested messages. Index 2 = not used.',
                            'Number' => 'sntp-comm-lost'
                          },
                   '25' => {
                             'Number' => 'back-pnl-inv',
                             'Description' => 'The Back Panel type read from the SMAS is of an unknown type (only NEP). Index 2 = not used.',
                             'Repair' => 'System will startup with default Back Panel type (NEP). Check Back Panel type configuration when system is running.',
                             'Type' => 'Equip'
                           },
                   '8' => {
                            'Type' => 'Equip',
                            'Repair' => 'The SHUB or IHUB has reset. Wait until it has restarted.',
                            'Description' => 'Loss of Contact with SHUB or IHUB. NT cannot communicate with SHUB or IHUB. Index 2 = not used.',
                            'Number' => 'shub-loc'
                          },
                   '4' => {
                            'Description' => 'The NT disk has reached a 95% filling level. Index 2 = partition (0 is ISAM SW, 1 is ONT SW)',
                            'Number' => 'nt-disk-95%full',
                            'Type' => 'Equip',
                            'Repair' => 'Clean up disk space.'
                          },
                   '6' => {
                            'Number' => 'timing-reference',
                            'Description' => 'System has been configured to work in autonomous mode and is either in holdover mode or in free-run mode since all timing references for all preferred timing modes are in failure. In Enhanced Clock mgmt, this alarm applies to the state of the external clock sources (see alarm type Sync [134]) independently of the manual clock selection configuration (FORCE). Index 2 = not used.',
                            'Repair' => 'Check peer equipment and link between the peer equipment and the ISAM for all timing references. If BITS is used as external source for network timing reference, check that the signals at the BITS inputs to the system are within specification and that there is no Alarm Indication Signal (AIS) on these inputs.',
                            'Type' => 'Equip'
                          },
                   '10' => {
                             'Number' => 'cf-error',
                             'Description' => 'An error occurred while accessing the Compact Flash card. Index 2 = eqptSlotId of the NT that has the compact flash access error.',
                             'Repair' => 'Replace the Compact Flash card of the concerned NT (index2 of the alarm).',
                             'Type' => 'Equip'
                           },
                   '1' => {
                            'Type' => 'Equip',
                            'Repair' => 'Reconfigure ISAM.',
                            'Description' => 'ISAM has lost all persistent data after RESTART. System is not configured. Index 2 = not used.',
                            'Number' => 'persist-data-loss'
                          },
                   '28' => {
                             'Repair' => 'Check SHUB/IHUB configuration with respect to database (last database changes may be lost).',
                             'Type' => 'Equip',
                             'Number' => 'shub-conf-loss',
                             'Description' => 'Notification alarm raised by the NT in order to inform the operator that the SHUB/IHUB configuration saved on NT differs from the actual SHUB/IHUB configuration, the last changes onto SHUB/IHUB database in between two configuration save actions are lost due to NT and/or SHUB/IHUB reset. Index 2 = not used.'
                           }
                 },
          '112' => {
                     '3' => {
                              'Repair' => 'NoRepairAction',
                              'Type' => 'QueueCounter',
                              'Number' => 'queue-peak-usage',
                              'Description' => 'NoDescription'
                            },
                     '2' => {
                              'Type' => 'QueueCounter',
                              'Repair' => 'NoRepairAction',
                              'Description' => 'NoDescription',
                              'Number' => 'queue-load'
                            },
                     '1' => {
                              'Type' => 'QueueCounter',
                              'Repair' => 'NoRepairAction',
                              'Description' => 'NoDescription',
                              'Number' => 'queue-drop'
                            }
                   },
          '63' => {
                    '2' => {
                             'Description' => 'Loss of signal on an Ethernet port interface (i.e no carrier). This is actually the OMCI LAN-LOS alarm on the PPTP Ethernet UNI Managed Entity.  It is directly related to the LAN Link LED on the ONT.',
                             'Number' => 'ont-svc-lan-loss-sig',
                             'Type' => 'ONT Services LAN',
                             'Repair' => 'Determine why no Ethernet signal on Ethernet port.'
                           },
                    '1' => {
                             'Number' => 'ont-svc-lan-mismatch',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the LAN service.',
                             'Repair' => 'The provisioned LAN Service was rejected by the ONT during OMCI configuration requests. Verify LAN service capability of ONT. Restart ONT to see if problem persists, or delete unsupported LAN service port.',
                             'Type' => 'ONT Services LAN'
                           },
                    '4' => {
                             'Repair' => 'To clear, reduce the planned number of Ethernet ports.',
                             'Type' => 'ONT Services LAN',
                             'Number' => 'ont-svc-enet-poos',
                             'Description' => 'The UNI is out of service because the planned number of ethernet ports is more than the actual number of ethernet ports of a plug-in ONT Card.'
                           }
                  },
          '167' => {
                     '4' => {
                              'Description' => 'Loss of GEM/ATM Channel Delineation of ONT',
                              'Number' => 'mdu-ploam-loss-cd',
                              'Type' => 'MDU ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.'
                            },
                     '7' => {
                              'Number' => 'mdu-ploam-startup-fail',
                              'Description' => 'Startup Failure in Ranging of ONT',
                              'Repair' => 'Re-range the ONT.',
                              'Type' => 'MDU ONT PLOAM'
                            },
                     '20' => {
                               'Repair' => '1. Check receive signal at ONT.   2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.',
                               'Type' => 'MDU ONT PLOAM',
                               'Number' => 'mdu-ploam-oam',
                               'Description' => 'Loss of PLOAM for ONT.'
                             },
                     '2' => {
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                              'Type' => 'MDU ONT PLOAM',
                              'Number' => 'mdu-ploam-loss-ack',
                              'Description' => 'Loss of Acknowledge from ONT'
                            },
                     '26' => {
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                               'Type' => 'MDU ONT PLOAM',
                               'Number' => 'mdu-ploam-rog-disa',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn t affect the entire PON.'
                             },
                     '28' => {
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => '1. Power Cycle the ONT unit 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit 3. If problem persists after registration ID re-programming, replace the ONT unit.',
                               'Description' => 'Loss of OMCI Channel due to persistent MIC failure',
                               'Number' => 'mdu-ploam-looc'
                             },
                     '18' => {
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT',
                               'Description' => 'Received Dying Gasp indication from ONT.',
                               'Number' => 'mdu-ploam-dying-gasp'
                             },
                     '21' => {
                               'Repair' => 'Check quality of line from ONT if condition persists.  OLT received a transmission from the ONT at an unexpected place within the upstream virtual frame.',
                               'Type' => 'MDU ONT PLOAM',
                               'Number' => 'mdu-ploam-win-drift',
                               'Description' => 'Drift of Window.  (GPON only)'
                             },
                     '24' => {
                               'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT.  If condition persists, replace ONT.',
                               'Type' => 'MDU ONT PLOAM',
                               'Number' => 'mdu-ploam-loss-ks',
                               'Description' => 'Loss of Key synchronization between OLT and ONT.  This key is used for the AES encryption algorithm between OLT and ONT.'
                             },
                     '19' => {
                               'Description' => 'Deactivate Failure of ONT.',
                               'Number' => 'mdu-ploam-deact-fail',
                               'Type' => 'MDU ONT PLOAM',
                               'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.'
                             },
                     '6' => {
                              'Number' => 'mdu-ploam-phy-eqpt-err',
                              'Description' => 'Physical Equipment Error of ONT',
                              'Repair' => 'Perform loop back tests.',
                              'Type' => 'MDU ONT PLOAM'
                            },
                     '15' => {
                               'Repair' => 'ONT needs to be ranged (made active).',
                               'Type' => 'MDU ONT PLOAM',
                               'Number' => 'mdu-ploam-inactive',
                               'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).'
                             },
                     '25' => {
                               'Number' => 'mdu-ploam-pwr-burst',
                               'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT.',
                               'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode',
                               'Type' => 'MDU ONT PLOAM'
                             },
                     '12' => {
                               'Number' => 'mdu-ploam-disabled',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions.  This is actually a defense alarm so that the ONT doesn t affect the entire PON.  This is also declared for ROGUE ONT detection.',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS.  If alarm occurs again, then ONT must likely be physically repaired or swapped.  Note: This can occur due to detection of a ROGUE ONT.',
                               'Type' => 'MDU ONT PLOAM'
                             },
                     '17' => {
                               'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                               'Type' => 'MDU ONT PLOAM',
                               'Number' => 'mdu-ploam-sig-fail',
                               'Description' => 'Signal Fail BER threshold exceeded from ONT'
                             },
                     '9' => {
                              'Description' => 'Signal Degrade BER threshold exceeded from ONT.',
                              'Number' => 'mdu-ploam-sig-degrade',
                              'Type' => 'MDU ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.'
                            },
                     '22' => {
                               'Number' => 'mdu-ploam-rdi',
                               'Description' => 'Remote Defect Indication from ONT.',
                               'Repair' => 'Check receive signal at ONT.  The OLT transmission was received with errors at the ONT.',
                               'Type' => 'MDU ONT PLOAM'
                             },
                     '13' => {
                               'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                               'Type' => 'MDU ONT PLOAM',
                               'Number' => 'mdu-ploam-err-msg',
                               'Description' => 'Message Error Message from ONT'
                             },
                     '1' => {
                              'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).',
                              'Number' => 'mdu-ploam-loss-sig',
                              'Type' => 'MDU ONT PLOAM',
                              'Repair' => 'Check receive signal at ONT.'
                            },
                     '27' => {
                               'Number' => 'mdu-ploam-diff-reach',
                               'Description' => 'ONT has been deactivated because its location on the PON has exceeded its  differential reach capability.',
                               'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.',
                               'Type' => 'MDU ONT PLOAM'
                             }
                   },
          '153' => {
                     '6' => {
                              'Number' => 'ihub-mac-limit',
                              'Description' => 'Internal MAC entries are used by L3 interfaces, interfaces in a true VPLS and CFM end points. Hence when the internal mac entries corss a limit this alarm will be raised .Hardware MAC table sizes are different for NANT-E and NANT-D.  NANT-E =  Raise = 23% and Clear = 18 % of the hardware MAC table size                NANT-D = Raise = 33 % and Clear = 28 %  of the hardware MAC table size. Higher the level of a MEP more is the number of internal MACs used Possible Reasons:  Too many CFM MEPs have been configured. Reduce the number of MEPs',
                              'Repair' => 'Condition occurs when number of of internal MAC entries used by IHUB has reached 20% of the hardware MAC table size.Internal MAC entries are used by L3 interfaces, interfaces in a true VPLS and CFM end points. Higher the level of a MEP more is the number of internal MACs used Possible Reasons:  Too many CFM MEPs have been configured. Reduce the number of MEPs',
                              'Type' => 'IHUB General'
                            },
                     '4' => {
                              'Repair' => 'System is almost used above it\'s capacity, it cannot store that many DHCP sessions in the system. Consider reducing DHCP lease time or reducing the allowed DHCP sessions for that ISAM in DHCP server',
                              'Type' => 'IHUB General',
                              'Number' => 'dhcp-session-oor',
                              'Description' => 'The alarm is raised when the sum of all DHCPv4 and DHCPv6 L3 relay sessions ( for all VRFS) is above 95 % of the maximum. This maximum is currently set to 24K ( a SW limit ).   The alarm is cleared when the actual value goes below 90 % of the maximum.'
                            },
                     '1' => {
                              'Number' => 'general-arp-limit',
                              'Description' => 'The number of ARP entries has reached the maximum threshold.  This alarm clears, when number of ARP entries drops below the threshold.',
                              'Repair' => 'Condition occurs when number of ARP entries in the system\'s ARP cache has exceeded its resource limits. Possible Reasons: Too many subscriber Host Devices are using L3 Services on the NT. Possible Solutions: 1. Check and reduce the number of directly attached hosts to local subnets in the instance, 2. Check Subscribers\' Residential Gateway to see if in Bridge mode when it should be in Router mode, 3. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port and enable anti-spoofing (if feature supported).',
                              'Type' => 'IHUB General'
                            },
                     '2' => {
                              'Description' => 'Switch-Out of Resources.  The alarm is raised from the moment the Hardware is out of resources, i.e. to accommodate the current configuration or the current network topology (e.g. the learned dynamic routes) or the learned multicast forwarding entries.  Other reasons for raising this alarm (non-exhaustive): - a DHCPv6 managed route could not be installed  - a v6 Neighbor Cache entry (host address)  could not be installed: either a managed Neighbor Cache entry snooped from Dhcpv6 or a dynamically learned Neighbor Cache entry - Self LinkLocal IPv6 address could not be installed  - a configured self Ipv6 address could not be installed. - Static MAC entries for a MEP/MIP created cannot be installed. The alarm can only be raised again when such condition occurs, after it has been cleared manually by the operator. Note: Requires MANUAL clearing.',
                              'Number' => 'gen-switch-out-of-res',
                              'Type' => 'IHUB General',
                              'Repair' => 'The alarm can be raised as result of a recent configuration change. If this is the case then check most recent new configuration for: i) IP Interface If no shutdown but operationally is Down check for underlying failure. If none, then Make I/F Down, clear alarm, then I/F back UP.  Check Alarm again. If alarm present, then   1. Make I/F Down and try back later,   2. Remove Static MAC addresses,   3. Reduce number of subnets,   4. Clear IPv6 Neighbor cache entries. ii) Static-MAC Remove Static-MAC. Manually Clear Alarm. Add Static-MAC back. Check for Alarm again. If present, then remove other Static MACs. iii) Static IP Multicast Group Remove Static-Group. Manually Clear Alarm. Add Static-Group back. Check for Alarm again.  If present then reduce size of various subnets. iiii) SAP  Remove SAP of VPLS. Manually Clear Alarm. Try using a SAP with different encapsulation value. If no recent configuration change was done, then check the current network topology.'
                            },
                     '3' => {
                              'Number' => 'ipv6-nc-limit',
                              'Description' => 'The alarm is raised when the filling level of the Systems IPv6 Neighbor Cache entry reaches the high watermark (95%).  The alarm is cleared when the filling level of the Systems IPv6 Neighbor Cache drops below the low watermark (90%).',
                              'Repair' => 'Condition occurs when number of NC entries (IPv6) in the system\'s Neighbor Cache is about to exceed its resource limits. Possible Reasons: Too many    1. Check and reduce the number of directly attached hosts to localPossible Solutions:subscriber Host Devices are using L3 Services on the NT. subnets in the instance, 2. Check Subscribers\' Residential Gateway to see if in Bridge mode when it should be in Router mode, 3. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port and enable anti-spoofing (if feature supported).',
                              'Type' => 'IHUB General'
                            },
                     '5' => {
                              'Number' => 'ihub-fdb-limit',
                              'Description' => 'The alarm is raised when the filling level of the iHUB Layer 2 FDB table for the node has reached an upper threshold (95%).  This alarm acts as a warning. Once the L2 FDB table is full the system will not be able to learn any new mac address on interfaces of the NT board.  The alarm is cleared when the filling level of the iHUB Layer 2 FDB table for the drops below the low watermark (90%).',
                              'Repair' => 'The alarm informs about the fact that the amount of MAC addresses being learned for all layer 2 services is nearing the node\'s limit. Possible Solutions:  1. Check Subscriber\'s Gateway to see if in Bridge mode when it should be in router mode, 2. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port (if feature supported), 3. Check Aggregation Network that connects multiple Access Nodes together is operating in split horizon L2 forwarding. If not, then the Access Node may also be learning subscriber MACs from another Access Node, 4. If subtending off of a Hub Access node, make sure the Hub node\'s port connected to the subtended Access Node is configured as Residential. If not, then the subtended Access Node may also be learning subscriber MACs from the Hub Access node.',
                              'Type' => 'IHUB General'
                            }
                   },
          '217' => {
                     '1' => {
                              'Description' => 'Alarm is raised when the  internal alarm table has overflowed. If the alarm table is full, newly raised higher severity alarms will push out lower severity alarms from the table. To minimize the chance to be pushed out, the severity for this alarm is set to critical  The alarm  is cleared when sufficient free entries.',
                              'Number' => 'alrm-tbl-overflow',
                              'Type' => 'Alarm Table',
                              'Repair' => 'Change the alarm severity to ignore for alarms of no interest.'
                            }
                   },
          '41' => {
                    '6' => {
                             'Description' => 'Battery is provisioned and present, but cannot recharge.',
                             'Number' => 'ont-gen-bat-fail',
                             'Type' => 'ONT General',
                             'Repair' => 'Customer needs to replace.'
                           },
                    '16' => {
                              'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                              'Number' => 'ont-gen-sw-vers-mis',
                              'Type' => 'ONT General',
                              'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. make the Planned version equal Active version via operator update.'
                            },
                    '24' => {
                              'Type' => 'ONT General',
                              'Repair' => 'Check external equipment connected to MDU Alarm Input #1.',
                              'Description' => 'MDU Environmental Alarm #1.',
                              'Number' => 'ont-gen-mdu-env1'
                            },
                    '25' => {
                              'Description' => 'MDU Environmental Alarm #2.',
                              'Number' => 'ont-gen-mdu-env2',
                              'Type' => 'ONT General',
                              'Repair' => 'Check external equipment connected to MDU Alarm Input #2.'
                            },
                    '30' => {
                              'Description' => 'Received Optical signal level is too LOW.',
                              'Number' => 'ont-gen-opt-sig-low',
                              'Type' => 'ONT General',
                              'Repair' => 'Check Received Optical signal and increase signal level.'
                            },
                    '31' => {
                              'Number' => 'ont-gen-eqpt-prov-nsa',
                              'Description' => 'ONT failed to be provisioned. Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting.',
                              'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT. Check supported capabilites of ONT and deprovision unsupported features.',
                              'Type' => 'ONT General'
                            },
                    '5' => {
                             'Description' => 'Battery charge is low.',
                             'Number' => 'ont-gen-bat-low',
                             'Type' => 'ONT General',
                             'Repair' => 'If power is present, determine why battery won\'t charge, or why its low.'
                           },
                    '17' => {
                              'Repair' => 'Correct the ONT configuration for the uptream rate.',
                              'Type' => 'ONT General',
                              'Number' => 'ont-gen-us-rate-mis',
                              'Description' => 'ONT Mismatch detected between actual and planned upstream rate.'
                            },
                    '9' => {
                             'Number' => 'ont-gen-sw-act-fail',
                             'Description' => 'ONT failed to activate the passive image designated by the OLT.',
                             'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                             'Type' => 'ONT General'
                           },
                    '11' => {
                              'Type' => 'ONT General',
                              'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                              'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                              'Number' => 'ont-gen-sw-dnload-p'
                            },
                    '12' => {
                              'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or 2. change the physical ONT so that the reported Version ID will match the provisioned Version ID.',
                              'Type' => 'ONT General',
                              'Number' => 'ont-gen-eqpt-vers-mis',
                              'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT.'
                            },
                    '3' => {
                             'Number' => 'ont-gen-ac-pwr-fail',
                             'Description' => 'Loss of external AC power to the ONT.',
                             'Repair' => 'Wait for or repair AC power to ONT.',
                             'Type' => 'ONT General'
                           },
                    '1' => {
                             'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications).',
                             'Number' => 'ont-gen-omci-fail',
                             'Type' => 'ONT General',
                             'Repair' => '1. Attempt to restart the ONT.'
                           },
                    '23' => {
                              'Number' => 'ont-gen-eqpt-prov-sa',
                              'Description' => 'ONT failed to be provisioned. Mismatch between ONT Equipment and ONT provisioning attributes.',
                              'Repair' => 'Provisioned attributes failed to be provisioned in ONT. Check ONTs supported features. Delete the ONT and reprovision.',
                              'Type' => 'ONT General'
                            },
                    '4' => {
                             'Repair' => 'Change provisioning or determine why battery is missing.',
                             'Type' => 'ONT General',
                             'Number' => 'ont-gen-bat-missing',
                             'Description' => 'Battery is provisioned for ONT, but is missing.'
                           },
                    '8' => {
                             'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                             'Type' => 'ONT General',
                             'Number' => 'ont-gen-sw-dnload-f',
                             'Description' => 'Download of software to ONT has failed.'
                           },
                    '2' => {
                             'Number' => 'ont-gen-eqpt-selftest',
                             'Description' => 'ONT has failed a self-test (either autonomous or operator commanded).',
                             'Repair' => 'Command another ONT self-test. If Pass, OK. If Fail, implement creative diagnostics.',
                             'Type' => 'ONT General'
                           },
                    '7' => {
                             'Type' => 'ONT General',
                             'Repair' => 'Investigate ONT for possible illegal physical access to ONT (MDU).',
                             'Description' => 'Unauthorized access to ONT(MDU). Door or box is open.',
                             'Number' => 'ont-gen-phys-intrusion'
                           },
                    '28' => {
                              'Type' => 'ONT General',
                              'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server. A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server. Note: if the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised. To troubleshoot. 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.',
                              'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                              'Number' => 'ont-gen-nw-time-err'
                            },
                    '26' => {
                              'Type' => 'ONT General',
                              'Repair' => 'Check external equipment connected to MDU Alarm Input #3.',
                              'Description' => 'MDU Environmental Alarm #3.',
                              'Number' => 'ont-gen-mdu-env3'
                            },
                    '29' => {
                              'Repair' => 'Check Received Optical signal and decrease signal level.',
                              'Type' => 'ONT General',
                              'Number' => 'ont-gen-opt-sig-high',
                              'Description' => 'Received Optical signal level is too HIGH.'
                            }
                  },
          '83' => {
                    '1' => {
                             'Repair' => '-',
                             'Type' => 'CustomExternalAlarms',
                             'Number' => 'custextalarm1',
                             'Description' => 'Customizable External Alarm nbr. 1.'
                           },
                    '2' => {
                             'Repair' => '-',
                             'Type' => 'CustomExternalAlarms',
                             'Number' => 'custextalarm2',
                             'Description' => 'Customizable External Alarm nbr. 2.'
                           },
                    '3' => {
                             'Type' => 'CustomExternalAlarms',
                             'Repair' => '-',
                             'Description' => 'Customizable External Alarm nbr. 3.',
                             'Number' => 'custextalarm3'
                           },
                    '5' => {
                             'Description' => 'Customizable External Alarm nbr. 5.',
                             'Number' => 'custextalarm5',
                             'Type' => 'CustomExternalAlarms',
                             'Repair' => '-'
                           },
                    '4' => {
                             'Description' => 'Customizable External Alarm nbr. 4.',
                             'Number' => 'custextalarm4',
                             'Type' => 'CustomExternalAlarms',
                             'Repair' => '-'
                           }
                  },
          '235' => {
                     '6' => {
                              'Description' => 'NNI SFP mismatches the configured  MAU type',
                              'Number' => 'nni-sfp-mismatch',
                              'Type' => 'NNI EthSFP',
                              'Repair' => 'Check SFP type'
                            },
                     '4' => {
                              'Number' => 'nni-sfp-inv-id',
                              'Description' => 'NNI SFP does not have valid Nokia ID',
                              'Repair' => 'Check SFP module ID',
                              'Type' => 'NNI EthSFP'
                            },
                     '3' => {
                              'Number' => 'nni-sfp-not-prst',
                              'Description' => 'NNI SFP is not detected',
                              'Repair' => 'Check SPP',
                              'Type' => 'NNI EthSFP'
                            },
                     '2' => {
                              'Type' => 'NNI EthSFP',
                              'Repair' => 'Check SFP module',
                              'Description' => 'NNI SFP Tx failure',
                              'Number' => 'nni-sfp-tx-fail'
                            },
                     '1' => {
                              'Description' => 'NNI SFP loss-of-signal',
                              'Number' => 'nni-sfp-los',
                              'Type' => 'NNI EthSFP',
                              'Repair' => 'Check physical line'
                            },
                     '5' => {
                              'Number' => 'nni-sfp-t-exceed',
                              'Description' => 'NNI SFP temperature exceeds the threshold which is same as the temperature to cause board in thermal major alarm.',
                              'Repair' => 'Chceck SFP temperature',
                              'Type' => 'NNI EthSFP'
                            }
                   },
          '93' => {
                    '1' => {
                             'Number' => 'none',
                             'Description' => 'The number of near end MoCA Physical interface received Errored Frames threshold has been crossed.',
                             'Repair' => '1. Check MoCA UNI Physical interface receive signal. 2. Check MoCA CPE equipment and CPE signal for problems.',
                             'Type' => 'ONT Services MoCA TCA'
                           }
                  },
          '146' => {
                     '5' => {
                              'Description' => 'The alarm is raised when on a SDPbinding of a VPLS service a Self Duplicate MAC is detected.  The alarm is cleared when no Self Duplicate MAC is present after expiry of the 5 minutes ageing timer. Index2 = Duplicate MAC index (fadDupMacIndex: non zero value in which the index can not overlap between VPLS (Self) Dup Mac alarms) Additional Info contains: \\""MAC,,,,,,DupSDPbindId\\""',
                              'Number' => 'vpls-sdp-self-dup-mac',
                              'Type' => 'IHUB VPLS',
                              'Repair' => 'Disable responsible user-side ports involved in the Duplicate MAC alarm in this network element or in the surrounding network elements.  Use IACM Forwarding Data Base of these network elements to identify responsible user-side ports. Re-enable port when alarm is cleared after a timeout. Try to identify the source of DOS attack, and remove from the network.'
                            },
                     '1' => {
                              'Number' => 'vpls-mfib-limit',
                              'Description' => 'The alarm is raised for a VPLS service when the size of the Multicast FIB Table has reached the high watermark. This alarm is cleared when the size of the Multicast FIB Table drops below the low watermark. The alarm is also cleared when the VPLS service or igmp-snooping is shutdown. Index2 = 0',
                              'Repair' => 'Redimensioning of the node required; In case of wholesale, administrative actions with the customer of the VPLS required.',
                              'Type' => 'IHUB VPLS'
                            },
                     '3' => {
                              'Number' => 'vpls-fdb-limit',
                              'Description' => 'The alarm is raised when the number of MAC address entries in the FIB reaches or exceeds the high watermark specified for the service site (i.e. number of MAC addresses being learned for a v-VPLS service instance is nearing or has exceeded a configured table size limit). Possible reasons: Too many subscriber MACs for configured service. The alarm clears when the number of MAC addresses entries in the FIB drops below the low watermark specified for the service site or when the VPLS service is shutdown.  Index 2 = 0',
                              'Repair' => 'A condition meaning the number of MAC addresses being learned for a vVPLS service instance is nearing or has exceeded a configured table size limit.   Possible reasons: Too many subscriber MACs for the configured service. Possible Solutions: 1. Increase the v-VPLS FDB Table size, 2. Check Subscriber\'s Gateway to see if in Bridge mode when it should be in router mode, 3. Check Subscriber\'s port to see if too many MACs are being learned, and if so put learning limit on that subscriber port (if feature supported) , 4. Check Aggregation Network that connects multiple Access Nodes together is operating in split horizon L2 forwarding. If not, then the Access Node may also be learning subscriber MACs from another Access Node, 5. If subtending off of a Hub Access node, make sure the Hub node\'s port connected to the subtended Access Node is configured as Residential. If not, then the subtended Access Node may also be learning subscriber MACs from the Hub Access node.',
                              'Type' => 'IHUB VPLS'
                            },
                     '2' => {
                              'Number' => 'vpls-duplicate-mac',
                              'Description' => '-  The alarm is raised when on a residential SAP of a VPLS service a MAC is detected which is already learned or statically configured on a regular SAP or SDP binding.  The alarm is cleared after expiry of the 5 minutes ageing timer  or when the VPLS service or the residential SAP or the residential port/lag where the MAC was owned is shutdown. On clearance of the alarm after the expiry of ageing timer, the alarm will be raised again, if the duplicate MAC continues to be detected. Index2 = Duplicate MAC index  (fadDupMacIndex: non zero value in which the index can not overlap between VPLS (Self) Dup Mac alarms) ) Additional Info contains:  Content when Port field is present  MAC,DupPort,DupVlan,Port,Vlan,[CVlan],,     Content when Port field is not present  MAC,DupPort,DupVlan,,,,SDPBindId,',
                              'Repair' => 'Disable responsible user-side ports involved in the Duplicate MAC alarm in this network element or in the surrounding network elements.  Use IACM Forwarding Data Base of these network elements to identify responsible user-side ports. Re-enable port when alarm is cleared after a timeout. Try to identify the source of DOS attack, and remove from the network.',
                              'Type' => 'IHUB VPLS'
                            },
                     '4' => {
                              'Description' => 'The alarm is raised when on a SAP of a VPLS service a Self Duplicate MAC is detected.  The alarm is cleared when no Self Duplicate MAC is present after expiry of the 5 minutes ageing timer. Index2 = Duplicate MAC index (fadDupMacIndex: non zero value in which the index can not overlap between VPLS (Self) Dup Mac alarms) Additional Info contains:  MAC,DupPort,DupVlan,Port,Vlan, [CVlan],,    Note: Port and Vlan value is not relevant (void) and will not be provided.',
                              'Number' => 'vpls-self-duplic-mac',
                              'Type' => 'IHUB VPLS',
                              'Repair' => 'Disable responsible user-side ports involved in the Duplicate MAC alarm in this network element or in the surrounding network elements.  Use IACM Forwarding Data Base of these network elements to identify responsible user-side ports. Re-enable port when alarm is cleared after a timeout. Try to identify the source of DOS attack, and remove from the network.'
                            }
                   },
          '141' => {
                     '1' => {
                              'Number' => 'isis-adjacency-down',
                              'Description' => 'The alarm is raised when the ISIS state with the adjacency  (isisISAdjState) is failed or down.  It is cleared when the ISIS state with the adjacency is up or when the ISIS protocol or the ISIS interface or the ISIS interface for a level or the IP interface is shutdown or when the ISIS configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = ISIS Adjacency Index (non zero value in which the Virtual Index can not overlap between the Adjacency Down and the Adjacency Reject alarms; to be used as Index2 when manually clearing the alarm)  Additional Info contains: ifName,NeighborSystemID  isisCircIndex,isisISAdjIndex Note: May require MANUAL clearing.',
                              'Repair' => 'Check operational status of any interfaces needed for peer connections. If operational states are up, then ISIS config commands must be reviewed for misconfiguration, e.g. verify autonomous system ids of peers are correct.',
                              'Type' => 'IHUB ISIS'
                            },
                     '2' => {
                              'Repair' => 'Check ISIS level-capability configuration.',
                              'Type' => 'IHUB ISIS',
                              'Number' => 'isis-adjacency-reject',
                              'Description' => 'The alarm is raised when connection to peer router is rejected. The alarm is cleared when the ISIS protocol or the ISIS interface or the ISIS interface for a level or the IP interface is shutdown or when the ISIS configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = ISIS Adjacency Index (non zero value in which the Virtual Index can not overlap between the Adjacency Down and the Adjacency Reject alarms; to be used as Index2 when manually clearing the alarm) Additional Info contains:  ifName     Note: May require MANUAL clearing.'
                            },
                     '3' => {
                              'Type' => 'IHUB ISIS',
                              'Repair' => 'Check ISIS configuration.',
                              'Description' => 'The alarm is raised when ISIS is down. The alarm is cleared when the ISIS instance is restarted or when the ISIS configuration is deleted. Index2 = 0',
                              'Number' => 'isis-instance-down'
                            }
                   },
          '45' => {
                    '19' => {
                              'Number' => 'olt-gen-sfp-mism',
                              'Description' => 'This alarm indicates that there is a mismatch between the PON provisioned SFP laser characteristics and actual SFP laser transceiver that is plugged in.',
                              'Repair' => 'This alarm indicates that there is a mismatch between the PON provisioned SFP laser characteristics and actual SFP laser transceiver that is plugged in.  Either re-provision the PON to match the SFP. Or plug in a new SFP that matches the provisioning, or do both.',
                              'Type' => 'OLT General'
                            },
                    '16' => {
                              'Type' => 'OLT General',
                              'Repair' => 'Wait for test to complete or abort/stop current test. Once test completes, look for PONALIENDETECTED alarm to resolve the problem.',
                              'Description' => 'Indicates that an Alien Detection Test (part of PON diagnostics) is currently running on the PON. Index 2 not used.',
                              'Number' => 'olt-gen-pon-alien-test'
                            },
                    '15' => {
                              'Description' => 'This alarm Indicates that due to \'rogue ONT testing\' an \'unranged ONT\' on the PON may have been DISABLED via OLT broadcast \'disable laser\' command. Index 2 = not used.',
                              'Number' => 'none',
                              'Type' => 'OLT General',
                              'Repair' => 'Indicates that due to rogue ONT testing an unranged ONT on the PON may have been DISABLED via OLT broadcast disable laser command. This alarm clears automatically after 12 hours. If such an ONT was disabled, the only way to re-range it is to plan it via direct provisioning of its Serial Number. But prior to doing that, the physical ONT should be examined to determine if it has a stuck laser.'
                            },
                    '17' => {
                              'Number' => 'olt-gen-alien-detect',
                              'Description' => 'Indicates that the OLT suspects the presence of an Alien end-user device on the PON, as a result of an Alien Detection Test. Index 2 not used.',
                              'Repair' => 'A symptom of the presence of such Alien device on the PON can be that new ONUs are not able to range correctly. Check the last devices connected to the PON at the subscriber premises, as one of those is likely to dazzle the PON by continuously sending light in the upstream direction.',
                              'Type' => 'OLT General'
                            },
                    '9' => {
                             'Number' => 'olt-gen-pon-loss-sig',
                             'Description' => 'PON Loss of Signal. OLT is not receiving any upstream transmissions. Index2 not used.',
                             'Repair' => 'The fiber connected to the corresponding OLT optical module could be damaged or broken. Check that there is no fiber cut on the feeder section. Check that the fiber connector is correctly inserted in the OLT optical module. Alternatively, the Loss of Signal could be caused by the presence of a rogue ONU connected to the PON. Consider running a Rogue Test. Please note that a Loss of Signal alarm is also raised when none of the provisioned ONUs are connected on the PON.',
                             'Type' => 'OLT General'
                           },
                    '23' => {
                              'Description' => 'This alarm is raise when DDR Fault is detected in PONMAC chip.',
                              'Number' => 'olt-gen-ddr-fault',
                              'Type' => 'OLT General',
                              'Repair' => 'Plug out/in the board or send board to repair.'
                            },
                    '10' => {
                              'Description' => 'Indicates that a Rogue ONU detection test (part of PON diagnostics) is currently running on the PON. Index 2 not used.',
                              'Number' => 'olt-gen-pon-diagnostic',
                              'Type' => 'OLT General',
                              'Repair' => 'Wait for test to complete or abort/stop current test. Once test completes, look for any ONTs diagnosed as misbehaving (INACT alarm) and resolve.'
                            },
                    '14' => {
                              'Repair' => 'No repair necessary, indication to operator that there is a Loid Password Error ONT/MDU on the PON.',
                              'Type' => 'OLT General',
                              'Number' => 'olt-gen-loid-pwderr',
                              'Description' => 'An ONT has been discovered on the PON (Index 2 = 1 to 128). But its LOID Password is not correct. This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number, SLID and LOID of the discovered ONT.'
                            },
                    '13' => {
                              'Description' => 'An ONT has been discovered on the PON (Index 2 = 1 to 128). But it\'s LOID is already in use. This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number, SLID and LOID of the discovered ONT.',
                              'Number' => 'olt-gen-loid-conflict',
                              'Type' => 'OLT General',
                              'Repair' => 'No repair necessary, indication to operator that there is a Loid Conflict ONT/MDU on the PON.'
                            },
                    '22' => {
                              'Repair' => 'Check the reason for SIP Registration Timeout alarms on POTS lines associated with this PON or Check the reason for OMCICOMM alarms associated with this PON.',
                              'Type' => 'OLT General',
                              'Number' => 'olt-gen-dp-integ',
                              'Description' => 'This alarm is raised when the number of SIP configured and ranged ONTs in the PON having SIPREGTO alarm has crossed the data path integrity threshold OR this alarm is raised when the number of configured and ranged ONTs in the PON having OMCICOMM alarm has crossed the data path integrity threshold.'
                            },
                    '1' => {
                             'Repair' => 'Suggest to put the PON interface administratively down then up again. Alternatively, try to pull out then plug back the OLT optical module in the cage..',
                             'Type' => 'OLT General',
                             'Number' => 'olt-gen-pon-com-fail',
                             'Description' => 'PON Communication Failure on OLT Port. Index2 not used.'
                           },
                    '8' => {
                             'Repair' => 'Provisioned attributes failed to be provisioned for PON. Reprovision the PON.',
                             'Type' => 'OLT General',
                             'Number' => 'olt-gen-pon-eqpt-prov',
                             'Description' => 'PON failed to be provisioned. Mismatch between PON Equipment and PON provisioning attributes. Index2 not used.'
                           },
                    '2' => {
                             'Description' => 'Transmitter Failure on OLT Port. Index2 not used.',
                             'Number' => 'olt-gen-tx-fail',
                             'Type' => 'OLT General',
                             'Repair' => 'Laser of OLT optical module could be damaged. Consider replacing the module.'
                           },
                    '20' => {
                              'Number' => 'olt-gen-deact-hightca',
                              'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the high threshold.  Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number,% is the percent).',
                              'Repair' => 'Check the reason that the ONUs under the PON are deactivated.',
                              'Type' => 'OLT General'
                            },
                    '7' => {
                             'Repair' => 'No repair necessary, indication to operator that further provisioning should commence newly installed ONT/MDU on PON.',
                             'Type' => 'OLT General',
                             'Number' => 'olt-gen-unprov-ont',
                             'Description' => 'An unprovisioned ONT has been discovered on the PON. (Index 2 = 1 to 128).  This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number, SLID, LOID and UsRate of the discovered ONT. SNMP table also contains additional appended text. DISABLED meaning ONT has been told via a PLOAM message to turn off its laser. PWRERR meaning extraneous power bursts have been detected for this ONT. DIFREACH meaning ONT has been deactivated because its location on the PON has exceeded its differential reach capability. \'Null string\' (i.e. no text) meaning none of the above are true. Additional Info contains the values for Serial Number, SLID, LOID of the discovered ONT. E.G. SERNUM=ALCL00000001, SLID=SLIDabcd0001, LOID=admin1. In case of XGSPON the additional info also contains the Upstream Rate (USRATE). E.G. SERNUM=ALCL00000001, SLID=SLIDabcd0001, LOID=admin1, USRATE=10g.'
                           },
                    '18' => {
                              'Type' => 'OLT General',
                              'Repair' => 'Disconnect some ONUs from the PON or increase the parameter that is limiting the maximum number of ONUs allowed to be connected. The alarm is cleared after 12 hours or if the operator clears the alarm manually. The alarm will be raised again when the condition still exists.',
                              'Description' => 'Indicates that there are more ONUs physically connected on the PON than what is allowed by configuration (max-ranging-ont parameter).  Index 2 not used.',
                              'Number' => 'olt-gen-rng-mism'
                            },
                    '21' => {
                              'Repair' => 'Check the reason that the ONUs under the PON are deactivated.',
                              'Type' => 'OLT General',
                              'Number' => 'olt-gen-deact-lowtca',
                              'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the low threshold.  Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number,i % is the percent).'
                            }
                  },
          '99' => {
                    '3' => {
                             'Repair' => 'Check the link between ISAM and the DHCP server.',
                             'Type' => 'SIP PlugInUnit',
                             'Number' => 'dhcp-unreach',
                             'Description' => 'The DHCP server is unreachable on this board.'
                           }
                  },
          '172' => {
                     '1' => {
                              'Description' => 'The alarm is raised when the operational state of the SDP is down because:   The underlying LSP is operationally down.   The LDP sessions are down. The alarm is cleared when the SDP is shutdown. The alarm is cleared when the SDP  becomes Operational up Index2=0 additional info contains:    ,',
                              'Number' => 'sdp-instance-down',
                              'Type' => 'IHUB SDP',
                              'Repair' => 'Verify what the reason is to be operational down, use the given index to read sdpBindOperStatus of SDPbind table TLPD parameters mismatch: VC-TYPE , MTU  ? Associated service operational down ? Associated SDP operational down No configuration at the peer for this VC-id, so no egress label received'
                            },
                     '2' => {
                              'Type' => 'IHUB SDP',
                              'Repair' => 'Verify whether configured far end router is alive, ping configured far end IP address. Verify own status LDP, MPLS Verify LDP session/adjacency status Verify path towards far end ip accessible via network ports',
                              'Description' => 'The alarm is raised when the SDP binding administrative state is up and the SDP binding operational state is not up. The alarm is cleared when the SDP binding is shutdown. The alarm is cleared when the SDP is shutdown. The alarm is cleared when the service is shutdown. The alarm is cleared when the SDP binding becomes  operational up. Index2=VCid ( type : TmnxVcId Unsigned32 (1..4294967295) ) Additional Info contains:    svcId, SDPbindId  Note: additional info contains data needed by AWS to access the SDP bind table that has as index svcId, sdpBindId Note: index1, index2 also uniquely identify a SDPbinding',
                              'Number' => 'sdp-binding-down'
                            }
                   },
          '168' => {
                     '9' => {
                              'Description' => 'ONT failed to activate the passive image designated by the OLT.',
                              'Number' => 'mdu-gen-sw-act-fail',
                              'Type' => 'MDU ONT General',
                              'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.'
                            },
                     '17' => {
                               'Description' => 'ONT Mismatch detected between actual and planned upstream rate.',
                               'Number' => 'mdu-gen-us-rate-mis',
                               'Type' => 'MDU ONT General',
                               'Repair' => 'Correct the ONT configuration for the uptream rate.'
                             },
                     '11' => {
                               'Type' => 'MDU ONT General',
                               'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                               'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                               'Number' => 'mdu-gen-sw-dnload-p'
                             },
                     '12' => {
                               'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT',
                               'Number' => 'mdu-gen-eqpt-vers-mis',
                               'Type' => 'MDU ONT General',
                               'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or  2. Change the physical ONT so that the reported Version ID will match the provisioned Version ID.'
                             },
                     '23' => {
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes',
                               'Number' => 'mdu-gen-eqpt-prov-sa',
                               'Type' => 'MDU ONT General',
                               'Repair' => 'Provisioned attributes failed to be provisioned in ONT.  Check ONTs supported features. Delete the ONT and reprovision.'
                             },
                     '3' => {
                              'Number' => 'mdu-gen-ac-pwr-fail',
                              'Description' => 'Loss of external AC power to the ONT',
                              'Repair' => 'Wait for or repair AC power to ONT.',
                              'Type' => 'MDU ONT General'
                            },
                     '1' => {
                              'Number' => 'mdu-gen-omci-fail',
                              'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications)',
                              'Repair' => 'Attempt to restart the ONT.',
                              'Type' => 'MDU ONT General'
                            },
                     '6' => {
                              'Number' => 'mdu-gen-bat-fail',
                              'Description' => 'Battery is provisioned and present, but cannot recharge',
                              'Repair' => 'Customer needs to replace.',
                              'Type' => 'MDU ONT General'
                            },
                     '16' => {
                               'Number' => 'mdu-gen-sw-vers-mis',
                               'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                               'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.',
                               'Type' => 'MDU ONT General'
                             },
                     '24' => {
                               'Repair' => 'Check external equipment connected to MDU Alarm Input #1',
                               'Type' => 'MDU ONT General',
                               'Number' => 'mdu-gen-mdu-env1',
                               'Description' => 'ONU Environmental Alarm #1'
                             },
                     '30' => {
                               'Repair' => 'Check Received Optical signal and increase signal level.',
                               'Type' => 'MDU ONT General',
                               'Number' => 'mdu-gen-opt-sig-low',
                               'Description' => 'Received Optical signal level is too LOW.'
                             },
                     '31' => {
                               'Number' => 'mdu-gen-eqpt-prov-nsa',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting',
                               'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT.  Check supported capabilites of ONT and deprovision unsupported features.',
                               'Type' => 'MDU ONT General'
                             },
                     '5' => {
                              'Number' => 'mdu-gen-bat-low',
                              'Description' => 'Battery charge is low',
                              'Repair' => 'If power is present, determine why battery wont charge, or why its low.',
                              'Type' => 'MDU ONT General'
                            },
                     '25' => {
                               'Type' => 'MDU ONT General',
                               'Repair' => 'Check external equipment connected to MDU Alarm Input #2',
                               'Description' => 'ONU Environmental Alarm #2',
                               'Number' => 'mdu-gen-mdu-env2'
                             },
                     '26' => {
                               'Repair' => 'Check external equipment connected to MDU Alarm Input #3',
                               'Type' => 'MDU ONT General',
                               'Number' => 'mdu-gen-mdu-env3',
                               'Description' => 'ONU Environmental Alarm #3'
                             },
                     '28' => {
                               'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                               'Number' => 'mdu-gen-nw-time-err',
                               'Type' => 'MDU ONT General',
                               'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server.  A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server.  Note: If the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised.  To troubleshoot, 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.'
                             },
                     '29' => {
                               'Description' => 'Received Optical signal level is too HIGH.',
                               'Number' => 'mdu-gen-opt-sig-high',
                               'Type' => 'MDU ONT General',
                               'Repair' => 'Check ReceivedOptical signal and decrease signal level.'
                             },
                     '8' => {
                              'Description' => 'Download of software to ONT has failed',
                              'Number' => 'mdu-gen-sw-dnload-f',
                              'Type' => 'MDU ONT General',
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.'
                            },
                     '4' => {
                              'Number' => 'mdu-gen-bat-missing',
                              'Description' => 'Battery is provisioned for ONT, but is missing',
                              'Repair' => 'Change provisioning or determine why battery is missing.',
                              'Type' => 'MDU ONT General'
                            },
                     '2' => {
                              'Description' => 'ONT has failed a self-test (either autonomous or operator commanded)',
                              'Number' => 'mdu-gen-eqpt-selftest',
                              'Type' => 'MDU ONT General',
                              'Repair' => 'Command another ONT self-test.  If Pass, OK. If Fail, implement creative diagnostics.'
                            },
                     '7' => {
                              'Repair' => 'Investigate ONT for possible illegal physical access to ONT (MDU).',
                              'Type' => 'MDU ONT General',
                              'Number' => 'mdu-gen-phys-intrusion',
                              'Description' => 'Unauthorized access to ONT(MDU).  Door or box is open.'
                            }
                   },
          '166' => {
                     '23' => {
                               'Number' => 'soho-gen-tune-fail',
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes',
                               'Repair' => 'Provisioned attributes failed to be provisioned in ONT.  Check ONTs supported features. Delete the ONT and reprovision.',
                               'Type' => 'SOHO ONT General'
                             },
                     '3' => {
                              'Number' => 'soho-gen-ac-pwr-fail',
                              'Description' => 'Loss of external AC power to the ONT',
                              'Repair' => 'Wait for or repair AC power to ONT.',
                              'Type' => 'SOHO ONT General'
                            },
                     '1' => {
                              'Description' => 'ONT fails to respond to OMCI message requests (Loss of communications)',
                              'Number' => 'soho-gen-omci-fail',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'Attempt to restart the ONT.'
                            },
                     '17' => {
                               'Type' => 'SOHO ONT General',
                               'Repair' => 'Correct the ONT configuration for the uptream rate.',
                               'Description' => 'ONT Mismatch detected between actual and planned upstream rate.',
                               'Number' => 'soho-gen-us-rate-mis'
                             },
                     '9' => {
                              'Repair' => '1. Retry another activation (e.g. changed Planned version to Current Passive version). 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Type' => 'SOHO ONT General',
                              'Number' => 'soho-gen-sw-act-fail',
                              'Description' => 'ONT failed to activate the passive image designated by the OLT.'
                            },
                     '12' => {
                               'Type' => 'SOHO ONT General',
                               'Repair' => '1. Change the provisioned Version ID to match the reported Version ID, or  2. Change the physical ONT so that the reported Version ID will match the provisioned Version ID.',
                               'Description' => 'A condition meaning the provisioned ONT equipment part number does not match the version reported by the ONT',
                               'Number' => 'soho-gen-eqpt-vers-mis'
                             },
                     '11' => {
                               'Number' => 'soho-gen-sw-dnload-p',
                               'Description' => 'A condition meaning that a transfer of ONT software from the OLT to the ONT is pending or is actually being transmitted.',
                               'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                               'Type' => 'SOHO ONT General'
                             },
                     '30' => {
                               'Repair' => 'Check Received Optical signal and increase signal level.',
                               'Type' => 'SOHO ONT General',
                               'Number' => 'soho-gen-opt-sig-high',
                               'Description' => 'Received Optical signal level is too LOW.'
                             },
                     '31' => {
                               'Description' => 'ONT failed to be provisioned.  Mismatch between ONT Equipment and ONT provisioning attributes. Non Service Affecting',
                               'Number' => 'soho-gen-opt-sig-low',
                               'Type' => 'SOHO ONT General',
                               'Repair' => 'Non service affecting provisioned attributes failed to be provisioned in ONT.  Check supported capabilites of ONT and deprovision unsupported features.'
                             },
                     '5' => {
                              'Description' => 'Battery charge is low',
                              'Number' => 'soho-gen-bat-low',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'If power is present, determine why battery wont charge, or why its low.'
                            },
                     '6' => {
                              'Description' => 'Battery is provisioned and present, but cannot recharge',
                              'Number' => 'soho-gen-bat-fail',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'Customer needs to replace.'
                            },
                     '16' => {
                               'Type' => 'SOHO ONT General',
                               'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.',
                               'Description' => 'A condition meaning that the Planned software version does not equal the Active software version.',
                               'Number' => 'soho-gen-sw-vers-mis'
                             },
                     '29' => {
                               'Description' => 'Received Optical signal level is too HIGH.',
                               'Number' => 'soho-gen-nw-time-err',
                               'Type' => 'SOHO ONT General',
                               'Repair' => 'Check ReceivedOptical signal and decrease signal level.'
                             },
                     '28' => {
                               'Number' => 'soho-gen-omci-fail',
                               'Description' => 'A condition meaning the ONT is unable to establish timing from the NTP server(s).',
                               'Repair' => 'This alarm indicates the ONT has never been able to reach and get time from a NTP server.  A 30 minute alarm declaration interval is started when the NTP and VoIP clients are both enabled, and ends as soon as the ONT syncs with the NTP server.  Note: If the ONT successfully gets time from an NTP server and then loses contact with it, the alarm is not raised.  To troubleshoot, 1. Check NTP server accessibility and ONT provisioning configuration.  2. Restart the ONT to see if alarm returns.',
                               'Type' => 'SOHO ONT General'
                             },
                     '2' => {
                              'Description' => 'ONT has failed a self-test (either autonomous or operator commanded)',
                              'Number' => 'soho-gen-eqpt-selftest',
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'Command another ONT self-test.  If Pass, OK. If Fail, implement creative diagnostics.'
                            },
                     '8' => {
                              'Number' => 'soho-gen-sw-dnload-f',
                              'Description' => 'Download of software to ONT has failed',
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm (e.g. changed Planned version). Call Nokia customer service.',
                              'Type' => 'SOHO ONT General'
                            },
                     '4' => {
                              'Type' => 'SOHO ONT General',
                              'Repair' => 'Change provisioning or determine why battery is missing.',
                              'Description' => 'Battery is provisioned for ONT, but is missing',
                              'Number' => 'soho-gen-bat-missing'
                            }
                   },
          '246' => {
                     '1' => {
                              'Type' => 'LldpMed',
                              'Repair' => '.',
                              'Description' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned LLDPMed Port Configuration.',
                              'Number' => 'lldpmed-portcfg-mis'
                            },
                     '2' => {
                              'Number' => 'lldpmed-mediapl-mis',
                              'Description' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned LLDPMed Media Policy.',
                              'Repair' => '.',
                              'Type' => 'LldpMed'
                            }
                   },
          '186' => {
                     '1' => {
                              'Repair' => 'A condition meaning that either the ONT or LT did not accept the configuration requests for the provisioned VEIP. Possible reasons are:         1.  The interface is not supported by the ONT.         2.  LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the VEIP since not supported.',
                              'Type' => 'ONT VEIP',
                              'Number' => 'ont-veip-mismatch',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned VEIP (Virtual Ethernet Interface Point).'
                            }
                   },
          '203' => {
                     '2' => {
                              'Type' => 'EFM-IACM',
                              'Repair' => 'CPE is failing: CPE should be restarted or replaced.',
                              'Description' => 'An unrecoverable failure condition has occurred at the CPE connected to the port with Index 1.',
                              'Number' => 'efm-oam-cpedyinggasp'
                            },
                     '3' => {
                              'Description' => 'An unspecified critical event has occurred at the CPE connected to the port with Index 1.',
                              'Number' => 'efm-oam-cpecrevt',
                              'Type' => 'EFM-IACM',
                              'Repair' => 'Check the operational state of the port identified by Index 1; restart CPE.'
                            },
                     '1' => {
                              'Repair' => 'Check the operational state of the port identified by Index 1.',
                              'Type' => 'EFM-IACM',
                              'Number' => 'efm-oam-cpelinkfault',
                              'Description' => 'The PHY of the CPE connected to the port with Index 1, has detected a receive fault.'
                            }
                   },
          '248' => {
                     '1' => {
                              'Type' => 'LAG',
                              'Repair' => 'Check LAG configuration or link of eth ports in the LAG.',
                              'Description' => 'The LAG is operationally down.',
                              'Number' => 'la-down'
                            },
                     '2' => {
                              'Number' => 'la-standby-na',
                              'Description' => 'The number of operational link is lower than or equal to the threshold of cross-lt LAG.',
                              'Repair' => 'Check link of eth ports on standby slot.',
                              'Type' => 'LAG'
                            },
                     '3' => {
                              'Description' => 'There is a problem in switching over. Standby slot did not respond the switchover request from active slot.',
                              'Number' => 'la-switch-fail',
                              'Type' => 'LAG',
                              'Repair' => 'Check whether standy slot is busy or blocked.'
                            },
                     '4' => {
                              'Type' => 'LAG',
                              'Repair' => 'Check the LAG configuration or the number of active ports in the LAG.',
                              'Description' => 'The number of active ports is less than the MIN(number of configured member ports on the active LT, maximum active port number). There is more than one port in the LAG and at least one port is admin up.',
                              'Number' => 'la-degrade'
                            }
                   },
          '84' => {
                    '7' => {
                             'Repair' => 'Check NTB NTR status.',
                             'Type' => 'PlugInUnit2',
                             'Number' => 'ntr-b-loss',
                             'Description' => 'LT report NTR loss event when the NTR signal is not available. NTR-B loss will be reported even if NT B are not inserted on system.'
                           },
                    '20' => {
                              'Repair' => 'Check the firmware version in the alarm. Restart the first LT plugged in the expansion shelf.',
                              'Type' => 'PlugInUnit2',
                              'Number' => 'ctrl-dnld-failure',
                              'Description' => 'The downloading of the software image to the controller card failed. Additional Info contains: current running Firmware Version of the Controller Card.'
                            },
                    '2' => {
                             'Repair' => 'Check cabling, fuse.',
                             'Type' => 'PlugInUnit2',
                             'Number' => 'plugin-dc-a',
                             'Description' => 'Applicable to REM only (note that this alarm is not applicable to the XD-REM): REM DC A voltage low Alarm. No impact on functionality; DC B takes over.'
                           },
                    '4' => {
                             'Number' => 'plugin-dg',
                             'Description' => 'Applicable to REM only (note that this alarm is not applicable to the XD-REM): Dying Gasp, going out of service because of power shutdown (reason can be power failure, mains switch-off, excessive overtemperature).',
                             'Repair' => 'Check cabling, fuse, convertor, temperature, on/off-switch at REM or cabinet level.',
                             'Type' => 'PlugInUnit2'
                           },
                    '29' => {
                              'Repair' => 'Unplan the LT, plan with legacy profile to roll back or retry the action and plan LT with ncy-managed-board profile.',
                              'Type' => 'PlugInUnit2',
                              'Number' => 'mgnt-type-mismatch',
                              'Description' => 'Alarm is raised when LT Fails to come up with the NCY software after planning the board with ncy-managed-board profile. Alarm is cleared after successful activation of LT with NCY software or after unplanning the LT.'
                            },
                    '21' => {
                              'Number' => 'board-hw-issue',
                              'Description' => 'MELT Self Diagnostic test fails, one or more SLIC is not-operational. MELT SLIC test service is impacted due to a MELT HW issue even though the board can startup and other services could be provided successful. See repair actions.',
                              'Repair' => 'There is a hardware issue with the board. Check the ltHwStatusTable. If this table indicates there is a problem with one of the SLIC components used for the MELT functionality, then one knows that this MELT functionality is affected for the set of lines served by this SLIC component. Other services for these lines are not affected. The repair action is to replace the board. If this data does not reveal errors then there is another hardware issue and the service impact is not defined. Then the repair action is to replace the board.',
                              'Type' => 'PlugInUnit2'
                            },
                    '18' => {
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Check for faulty fiber link, NTIO, host SFP, remote SFP and CTRL board (on FD-REM).',
                              'Description' => 'The actual link speed is not in line with the end-to-end link capability between NT and remote LT. The end-to-end link capability takes into account the speed capability of equipment between (and including) NT and LT (i.e. speed capability of NT, NTIO, host SFP, remote SFP, CTRL board, Hi-Cap License and LT). Index1 = eqptSlotId of the LT.',
                              'Number' => 'link-cap-mismatch'
                            },
                    '26' => {
                              'Repair' => 'Reinsert the fan tray.',
                              'Type' => 'PlugInUnit2',
                              'Number' => 'fan-tray-missing',
                              'Description' => 'The alarm is raised when the fan tray is plugged out. The alarm is cleared as soon as the fan tray is reinserted.'
                            },
                    '25' => {
                              'Description' => 'The alarm is raised when multiple fan units in the fan tray are failing. The alarm is cleared as soon as the fan tray is replaced with working fan units.',
                              'Number' => 'multi-fan-fail',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Replace the failing fan units.'
                            },
                    '5' => {
                             'Type' => 'PlugInUnit2',
                             'Repair' => 'Check applique power supply.',
                             'Description' => 'Applique power supply malfunction. If applicable, relays are no longer configurable and are switched to the hardware default position.',
                             'Number' => 'apsf-alarm'
                           },
                    '30' => {
                              'Repair' => 'No special repair action required. It is an indication that melt board has gone for reset, the alarm will be cleared when it completes its intialisation.',
                              'Type' => 'PlugInUnit2',
                              'Number' => 'melt-board-reset',
                              'Description' => 'MELT board reset alarm will be triggered when a MELT board goes for a reset and the alarm is cleared as soon as the MELT board got initialized successfully.'
                            },
                    '24' => {
                              'Description' => 'The alarm is raised when one of the fan unit fails in the fan tray. The alarm is cleared as soon as the fan tray is replaced with working fan unit.',
                              'Number' => 'single-fan-fail',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Replace the failing fan unit.'
                            },
                    '6' => {
                             'Type' => 'PlugInUnit2',
                             'Repair' => 'Check NTA NTR status.',
                             'Description' => 'LT report NTR loss event when the NTR signal is not available. NTR-A loss will be reported even if NT A are not inserted on system.',
                             'Number' => 'ntr-a-loss'
                           },
                    '19' => {
                              'Repair' => 'Check the speed capability of NTIO, host SFP, remote SFP and CTRL board (on FD-REM).',
                              'Type' => 'PlugInUnit2',
                              'Number' => 'eqpt-cap-mismatch',
                              'Description' => 'HighCap key is enabled. NT and LT are both HighCap capable but at least one piece of equipment between NT and LT is not HighCap capable. The equipment between NT and LT may include NTIO, host SFP, remote SFP and CTRL board (on FD-REM). Index1 = eqptSlotId of the LT.'
                            },
                    '1' => {
                             'Repair' => 'Check REM fan.',
                             'Type' => 'PlugInUnit2',
                             'Number' => 'pluginfan',
                             'Description' => 'Applicable to REM only : REM Fan Power Alarm.'
                           },
                    '3' => {
                             'Number' => 'plugin-dc-b',
                             'Description' => 'Applicable to REM only (note that this alarm is not applicable to the XD-REM): REM DC B voltage low Alarm. No impact on functionality; DC A takes over.',
                             'Repair' => 'Check cabling, fuse.',
                             'Type' => 'PlugInUnit2'
                           },
                    '11' => {
                              'Number' => 'xvps-conf-loss',
                              'Description' => 'Notification alarm raised by the NT in order to inform the operator that the xVPS configuration saved on NT differs from the actual xVPS configuration, t.i. the last changes onto xVPS database in between two configuration save actions are lost due to NT and/or xVPS reset. Index1 = lowest equipSlotId of the xVPS pair.',
                              'Repair' => 'Check xVPS configuration with respect to database (last database changes may be lost).',
                              'Type' => 'PlugInUnit2'
                            },
                    '12' => {
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'No special repair action. Only notification of no more free MAC entry in MAC table on LT board.',
                              'Description' => 'There is no free MAC entry in the MAC table on the LT board.',
                              'Number' => 'mac-entry-nofree'
                            },
                    '17' => {
                              'Description' => 'The detected FD-REM CTRL card serial number doesn\'t match the configured value. Note: alarm is only supported for certain customers (based on the operator id).',
                              'Number' => 'fibre-conn-mismatch',
                              'Type' => 'PlugInUnit2',
                              'Repair' => 'Check the physical connection of the FD-REM. Check the configuration of the CTRL card identification of the FD-REM.'
                            }
                  },
          '163' => {
                     '21' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'Check quality of line from ONT if condition persists.  OLT received a transmission from the ONT at an unexpected place within the upstream virtual frame.',
                               'Description' => 'Drift of Window.  (GPON only)',
                               'Number' => 'sfu-ploam-win-drift'
                             },
                     '18' => {
                               'Number' => 'sfu-ploam-dying-gasp',
                               'Description' => 'Received Dying Gasp indication from ONT.',
                               'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT',
                               'Type' => 'SFU ONT PLOAM'
                             },
                     '28' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => '1. Power Cycle the ONT unit 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit 3. If problem persists after registration ID re-programming, replace the ONT unit.',
                               'Description' => 'Loss of OMCI Channel due to persistent MIC failure',
                               'Number' => 'sfu-ploam-looc'
                             },
                     '26' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn t affect the entire PON.',
                               'Number' => 'sfu-ploam-rog-disa'
                             },
                     '2' => {
                              'Number' => 'sfu-ploam-loss-ack',
                              'Description' => 'Loss of Acknowledge from ONT',
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                              'Type' => 'SFU ONT PLOAM'
                            },
                     '20' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => '1. Check receive signal at ONT.  2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.',
                               'Description' => 'Loss of PLOAM for ONT.',
                               'Number' => 'sfu-ploam-oam'
                             },
                     '7' => {
                              'Description' => 'Startup Failure in Ranging of ONT',
                              'Number' => 'sfu-ploam-startup-fail',
                              'Type' => 'SFU ONT PLOAM',
                              'Repair' => 'Re-range the ONT.'
                            },
                     '4' => {
                              'Number' => 'sfu-ploam-loss-cd',
                              'Description' => 'Loss of GEM/ATM Channel Delineation of ONT',
                              'Repair' => 'Check quality of line from ONT.',
                              'Type' => 'SFU ONT PLOAM'
                            },
                     '27' => {
                               'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.',
                               'Type' => 'SFU ONT PLOAM',
                               'Number' => 'sfu-ploam-diff-reach',
                               'Description' => 'ONT has been deactivated because its location on the PON has exceeded its  differential reach capability.'
                             },
                     '1' => {
                              'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).',
                              'Number' => 'sfu-ploam-loss-sig',
                              'Type' => 'SFU ONT PLOAM',
                              'Repair' => 'Check receive signal at ONT.'
                            },
                     '13' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                               'Description' => 'Message Error Message from ONT',
                               'Number' => 'sfu-ploam-err-msg'
                             },
                     '22' => {
                               'Description' => 'Remote Defect Indication from ONT.',
                               'Number' => 'sfu-ploam-rdi',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'Check receive signal at ONT.  The OLT transmission was received with errors at the ONT.'
                             },
                     '9' => {
                              'Description' => 'Signal Degrade BER threshold exceeded from ONT.',
                              'Number' => 'sfu-ploam-sig-degrade',
                              'Type' => 'SFU ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.'
                            },
                     '17' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                               'Description' => 'Signal Fail BER threshold exceeded from ONT',
                               'Number' => 'sfu-ploam-sig-fail'
                             },
                     '12' => {
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS.  If alarm occurs again, then ONT must likely be physically repaired or swapped.  Note: This can occur due to detection of a ROGUE ONT.',
                               'Type' => 'SFU ONT PLOAM',
                               'Number' => 'sfu-ploam-disabled',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions.  This is actually a defense alarm so that the ONT doesn t affect the entire PON.  This is also declared for ROGUE ONT detection.'
                             },
                     '25' => {
                               'Number' => 'sfu-ploam-pwr-burst',
                               'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT.',
                               'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode',
                               'Type' => 'SFU ONT PLOAM'
                             },
                     '15' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => 'ONT needs to be ranged (made active).',
                               'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).',
                               'Number' => 'sfu-ploam-inactive'
                             },
                     '19' => {
                               'Description' => 'Deactivate Failure of ONT.',
                               'Number' => 'sfu-ploam-deact-fail',
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.'
                             },
                     '6' => {
                              'Repair' => 'Perform loop back tests.',
                              'Type' => 'SFU ONT PLOAM',
                              'Number' => 'sfu-ploam-phy-eqpt-err',
                              'Description' => 'Physical Equipment Error of ONT'
                            },
                     '24' => {
                               'Type' => 'SFU ONT PLOAM',
                               'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT.  If condition persists, replace ONT.',
                               'Description' => 'Loss of Key synchronization between OLT and ONT.  This key is used for the AES encryption algorithm between OLT and ONT.',
                               'Number' => 'sfu-ploam-loss-ks'
                             }
                   },
          '218' => {
                     '9' => {
                              'Type' => 'IHUB TCA',
                              'Repair' => 'Check the LT port\'s high bandwidth input usage.',
                              'Description' => 'The alarm is raised when the average input bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured high threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                              'Number' => 'tca-inputhighbw'
                            },
                     '11' => {
                               'Repair' => 'Check the LT port\'s low bandwidth input usage.',
                               'Type' => 'IHUB TCA',
                               'Number' => 'tca-inputlowbw',
                               'Description' => 'The alarm is raised when the average input bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured low threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).'
                             },
                     '3' => {
                              'Description' => 'The alarm is raised when the received crc align errors on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Number' => 'tca-rxcrcalign',
                              'Type' => 'IHUB TCA',
                              'Repair' => 'Check the port\'s physical connections'
                            },
                     '10' => {
                               'Description' => 'The alarm is raised when the average input bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured medium threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                               'Number' => 'tca-inputmediumbw',
                               'Type' => 'IHUB TCA',
                               'Repair' => 'Check the LT port\'s medium bandwidth input usage.'
                             },
                     '1' => {
                              'Description' => 'The alarm is raised when the average output bandwidth on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for N 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than TCA interval (N). For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Number' => 'tca-outputbw',
                              'Type' => 'IHUB TCA',
                              'Repair' => 'Check the port\'s bandwidth usage'
                            },
                     '8' => {
                              'Repair' => 'Check the LT port\'s low bandwidth output usage.',
                              'Type' => 'IHUB TCA',
                              'Number' => 'tca-outputlowbw',
                              'Description' => 'The alarm is raised when the average output bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured low threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).'
                            },
                     '4' => {
                              'Type' => 'IHUB TCA',
                              'Repair' => 'Check the port\'s physical connections',
                              'Description' => 'The alarm is raised when the transmitted crc align errors on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Number' => 'tca-txcrcalign'
                            },
                     '6' => {
                              'Number' => 'tca-outputhighbw',
                              'Description' => 'The alarm is raised when the average output bandwidth on a LT port since the beginning of the current 15 minute interval crosses the configured high threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                              'Repair' => 'Check the LT port\'s high bandwidth output usage.',
                              'Type' => 'IHUB TCA'
                            },
                     '5' => {
                              'Number' => 'tca-txcollisions',
                              'Description' => 'The alarm is raised when the transmitted collision errors on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).   The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Repair' => 'Check the port\'s physical connections',
                              'Type' => 'IHUB TCA'
                            },
                     '2' => {
                              'Type' => 'IHUB TCA',
                              'Repair' => 'Check the port\'s bandwidth usage',
                              'Description' => 'The alarm is raised when the average input bandwidth on an uplink port since the beginning of the current 15 minute interval crosses the configured threshold (%) for \'N\' 15-min intervals(Where N is the configured tca-interval and can have a value of max 32).  The Alarm is cleared when in the previous 32 valid intervals the number of times the threshold exceeded is less than \'TCA interval (N)\'. For the alarm to get cleared there must be 32 valid intervals for which the PM history exists. During startup it will take minimum 32 intervals for the alarm to get cleared.',
                              'Number' => 'tca-inputbw'
                            },
                     '7' => {
                              'Number' => 'tca-outputmedbw',
                              'Description' => 'The alarm is raised when the average output bandwidth on an LT port since the beginning of the current 15 minute interval crosses the configured medium threshold for \'N\' 15-min intervals (where N is the configured tca-interval and can have a value of max 32). Alarm additional info will be shown in alarm table. The additional info format looks \'lt physical slot \'slot number\'\'. The Alarm is cleared when in the \'N\' valid intervals the number of times the threshold exceeded is less than TCA interval (N).',
                              'Repair' => 'Check the LT port\'s medium bandwidth output usage.',
                              'Type' => 'IHUB TCA'
                            }
                   },
          '201' => {
                     '3' => {
                              'Repair' => 'No specific advise.',
                              'Type' => 'AI Platform',
                              'Number' => 'ip-assign-fail',
                              'Description' => 'Ip pool is empty, new dhcp client can not get ip address.'
                            }
                   },
          '238' => {
                     '9' => {
                              'Repair' => 'Open the box and check consistency if required  replace the affected PSU.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Number' => 'psu-a-fail-overtemp',
                              'Description' => 'PSU over temperature failure detected.'
                            },
                     '17' => {
                               'Description' => 'Presence signal of PSU has dropped. Loadsharing PSU has taken over.',
                               'Number' => 'psu-b-fail-presence',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check / replace the affected PSU.'
                             },
                     '23' => {
                               'Repair' => 'Check the power consumption of the box using show equipment power-supply, if out of bound check / replace PSU.',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Number' => 'psu-b-fail-iout-oc',
                               'Description' => 'PSU output over current failure detected.'
                             },
                     '3' => {
                              'Description' => 'PSU input voltage failure. Input AC voltage is NOK (can be under or over voltage).',
                              'Number' => 'psu-a-fail-vin-ac-nok',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.'
                            },
                     '22' => {
                               'Number' => 'psu-b-fail-vout-ov',
                               'Description' => 'PSU output voltage failure. Output voltage has risen above safe operating threshold.',
                               'Repair' => 'Open the box and check / replace the affected PSU.',
                               'Type' => 'EquipPSUAlarms Alarm'
                             },
                     '1' => {
                              'Description' => 'Critical failure due to combination of PSU A and PSU B non-critical failures. Service affecting.',
                              'Number' => 'psu-fail-crit',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check / replace both PSU Units.'
                            },
                     '19' => {
                               'Description' => 'PSU input voltage failure. Input voltage has dropped below lower threshold.',
                               'Number' => 'psu-b-fail-vin-uv',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.'
                             },
                     '6' => {
                              'Number' => 'psu-a-fail-vout-uv',
                              'Description' => 'PSU output voltage failure. Output voltage has dropped below safe operating threshold.',
                              'Repair' => 'Open the box and check / replace the affected PSU.',
                              'Type' => 'EquipPSUAlarms Alarm'
                            },
                     '24' => {
                               'Repair' => 'Open the box and check consistency if required  replace the affected PSU.',
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Number' => 'psu-b-fail-overtemp',
                               'Description' => 'PSU over temperature failure detected.'
                             },
                     '5' => {
                              'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Number' => 'psu-a-fail-vin-ov',
                              'Description' => 'PSU input voltage failure. Input voltage has risen above safe threshold.'
                            },
                     '18' => {
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                               'Description' => 'PSU input voltage failure. Input AC voltage is NOK (can be under or over voltage).',
                               'Number' => 'psu-b-fail-vin-ac-nok'
                             },
                     '21' => {
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check / replace the affected PSU.',
                               'Description' => 'PSU output voltage failure. Output voltage has dropped below safe operating threshold.',
                               'Number' => 'psu-b-fail-vout-uv'
                             },
                     '8' => {
                              'Repair' => 'Check the power consumption of the box using show equipment power-supply, if out of bound check / replace PSU.',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Number' => 'psu-a-fail-iout-oc',
                              'Description' => 'PSU output over current failure detected.'
                            },
                     '4' => {
                              'Description' => 'PSU input voltage failure. Input voltage has dropped below lower threshold.',
                              'Number' => 'psu-a-fail-vin-uv',
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.'
                            },
                     '2' => {
                              'Number' => 'psu-a-fail-presence',
                              'Description' => 'Presence signal of PSU has dropped. Loadsharing PSU has taken over.',
                              'Repair' => 'Open the box and check / replace the affected PSU.',
                              'Type' => 'EquipPSUAlarms Alarm'
                            },
                     '20' => {
                               'Type' => 'EquipPSUAlarms Alarm',
                               'Repair' => 'Open the box and check  the input (coax /filter/PSU)  of the affected PSU.',
                               'Description' => 'PSU input voltage failure. Input voltage has risen above safe threshold.',
                               'Number' => 'psu-b-fail-vin-ov'
                             },
                     '7' => {
                              'Type' => 'EquipPSUAlarms Alarm',
                              'Repair' => 'Open the box and check / replace the affected PSU.',
                              'Description' => 'PSU output voltage failure. Output voltage has risen above safe operating threshold.',
                              'Number' => 'psu-a-fail-vout-ov'
                            }
                   },
          '239' => {
                     '1' => {
                              'Number' => 'ont-prot-not-available',
                              'Description' => 'ONT protection is currently not available.',
                              'Repair' => 'Check availability of the preferred or protecting channel pair for this ONT.',
                              'Type' => 'ONT protection'
                            }
                   },
          '40' => {
                    '17' => {
                              'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                              'Type' => 'ONT PLOAM',
                              'Number' => 'ont-ploam-sig-fail',
                              'Description' => 'Signal Fail BER threshold exceeded from ONT.'
                            },
                    '9' => {
                             'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.',
                             'Type' => 'ONT PLOAM',
                             'Number' => 'ont-ploam-sig-degrade',
                             'Description' => 'Signal Degrade BER threshold exceeded from ONT.'
                           },
                    '12' => {
                              'Type' => 'ONT PLOAM',
                              'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped. Note: this can occur due to detection of a ROGUE ONT.',
                              'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions. This is actually a defense alarm so that the ONT doesn\'t affect the entire PON. This is also declared for ROGUE ONT detection.',
                              'Number' => 'ont-ploam-disabled'
                            },
                    '27' => {
                              'Number' => 'ont-ploam-diff-reach',
                              'Description' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.',
                              'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.',
                              'Type' => 'ONT PLOAM'
                            },
                    '1' => {
                             'Repair' => 'Check receive signal at ONT.',
                             'Type' => 'ONT PLOAM',
                             'Number' => 'ont-ploam-loss-sig',
                             'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).'
                           },
                    '13' => {
                              'Number' => 'ont-ploam-err-msg',
                              'Description' => 'Message Error Message from ONT. Only supported for GPON.',
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                              'Type' => 'ONT PLOAM'
                            },
                    '22' => {
                              'Type' => 'ONT PLOAM',
                              'Repair' => 'Check receive signal at ONT. The OLT transmission was received with errors at the ONT.',
                              'Description' => 'Remote Defect Indication from ONT. Only supported for GPON.',
                              'Number' => 'ont-ploam-rdi'
                            },
                    '6' => {
                             'Number' => 'ont-ploam-phy-eqpt-err',
                             'Description' => 'Physical Equipment Error of ONT. Only supported for GPON.',
                             'Repair' => 'Perform loop back tests.',
                             'Type' => 'ONT PLOAM'
                           },
                    '19' => {
                              'Number' => 'ont-ploam-deact-fail',
                              'Description' => 'Deactivate Failure of ONT.',
                              'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.',
                              'Type' => 'ONT PLOAM'
                            },
                    '24' => {
                              'Description' => 'Loss of Key synchronization between OLT and ONT. This key is used for the AES encryption algorithm between OLT and ONT. Only supported for GPON.',
                              'Number' => 'ont-ploam-loss-ks',
                              'Type' => 'ONT PLOAM',
                              'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT. If condition persists, replace ONT.'
                            },
                    '15' => {
                              'Repair' => 'ONT needs to be ranged (made active).',
                              'Type' => 'ONT PLOAM',
                              'Number' => 'ont-ploam-inactive',
                              'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).'
                            },
                    '25' => {
                              'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT. Only supported for GPON.',
                              'Number' => 'ont-ploam-pwr-burst',
                              'Type' => 'ONT PLOAM',
                              'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue persists, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode.'
                            },
                    '26' => {
                              'Repair' => '1. Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                              'Type' => 'ONT PLOAM',
                              'Number' => 'ont-ploam-rog-disa',
                              'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn\'t affect the entire PON.'
                            },
                    '28' => {
                              'Repair' => '1. Power Cycle the ONT unit. 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit. 3. If problem persists after registration ID re-programming, replace the ONT unit.',
                              'Type' => 'ONT PLOAM',
                              'Number' => 'ont-ploam-looc',
                              'Description' => 'Loss of OMCI Channel due to persistent MIC failure.'
                            },
                    '18' => {
                              'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT.',
                              'Type' => 'ONT PLOAM',
                              'Number' => 'ont-ploam-dying-gasp',
                              'Description' => 'Received Dying Gasp indication from ONT.'
                            },
                    '21' => {
                              'Number' => 'ont-ploam-win-drift',
                              'Description' => 'Drift of Window. Indicates that the OLT received shifted upstream bursts from that ONU.',
                              'Repair' => 'None. While the condition indicates a deviation in the ONU\'s upstream transmission, it is still within the acceptable tolerance and it remains correctable by the OLT via EqD update. Alarm will be cleared when the OLT receives the ONU\'s upstream transmission in the correct position. If the deviation continues and worsens beyond the OLT\'s acceptable tolerance, the OLT will automatically deactivate the offending ONU to protect other ONUs on the PON.',
                              'Type' => 'ONT PLOAM'
                            },
                    '4' => {
                             'Description' => 'Loss of GEM/ATM Channel Delineation of ONT. Only supported for GPON.',
                             'Number' => 'ont-ploam-loss-cd',
                             'Type' => 'ONT PLOAM',
                             'Repair' => 'Check quality of line from ONT.'
                           },
                    '2' => {
                             'Number' => 'ont-ploam-loss-ack',
                             'Description' => 'Loss of Acknowledge from ONT.',
                             'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                             'Type' => 'ONT PLOAM'
                           },
                    '20' => {
                              'Type' => 'ONT PLOAM',
                              'Repair' => '1. Check receive signal at ONT. 2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.',
                              'Description' => 'Loss of PLOAM for ONT.',
                              'Number' => 'ont-ploam-oam'
                            },
                    '7' => {
                             'Description' => 'Startup Failure in Ranging of ONT.',
                             'Number' => 'ont-ploam-startup-fail',
                             'Type' => 'ONT PLOAM',
                             'Repair' => 'Re-range the ONT.'
                           }
                  },
          '62' => {
                    '1' => {
                             'Repair' => 'The provisioned POTS Service was rejected by the ONT during OMCI configuration requests. Verify POTS service capability of ONT. Restart ONT to see if problem persists, or deprovision unsupported POTS service port.',
                             'Type' => 'ONT Services POTS',
                             'Number' => 'ont-svc-pots-svc-mis',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the provisioned POTS service. One possible reason is that the POTS service is not physically supported by the ONT (e.g. POTS provisioned for port that does not support POTS, special version of 2GONT).'
                           },
                    '22' => {
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because the domain name could not be resolved.',
                              'Number' => 'ont-svc-pots-http-dns',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, Domain name must be resolved or not used in a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.'
                            },
                    '13' => {
                              'Repair' => 'To clear, TCP socket must open successfully. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Number' => 'ont-svc-pots-subs-tcp',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TCP socket could not be opened.'
                            },
                    '10' => {
                              'Description' => 'A condition meaning the number of RTP bearer packets loss on a POTS line has been crossed.',
                              'Number' => 'ont-svc-pots-pk-los-tc',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'The POTS service RTP Bearer packet threshold crossed. 1. Check network connectivity and configuration. 2. Check connectivity with remote POTS interface.'
                            },
                    '27' => {
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because there was a failure response from the configuration server.',
                              'Number' => 'ont-svc-pots-http-err',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, a Subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check POTS configuration.'
                            },
                    '3' => {
                             'Type' => 'ONT Services POTS',
                             'Repair' => 'The provisioned POTS service cannot establish iConfig subscription. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check iConfig configuration. 5. Deprovision service if no longer required.',
                             'Description' => 'A condition meaning iConfig subscription of the POTS line failed.',
                             'Number' => 'ont-svc-pots-icnf-subs'
                           },
                    '14' => {
                              'Repair' => 'To clear, TLS session must be established successfully. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Number' => 'ont-svc-pots-subs-tls',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TLS session could not be established.'
                            },
                    '23' => {
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TCP socket could be opened.',
                              'Number' => 'ont-svc-pots-http-tcp',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, a TCP socket must be opened on a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.'
                            },
                    '12' => {
                              'Number' => 'ont-svc-pots-subs-dns',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because the domain name could not be resolved.',
                              'Repair' => 'Domain name is resolved, or SIPPING address reconfigured to not use a Domain name.',
                              'Type' => 'ONT Services POTS'
                            },
                    '11' => {
                              'Number' => 'ont-svc-pots-jitter-tc',
                              'Description' => 'A condition meaning RTP Jitter Threshold has been crossed on a POTS line.',
                              'Repair' => 'The POTS service Jitter threshold crossed. 1. Check network connectivity and configuration. 2. Check connectivity with remote POTS interface.',
                              'Type' => 'ONT Services POTS'
                            },
                    '17' => {
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server.',
                              'Number' => 'ont-svc-pots-subs-err',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, Subscription must be successful. Check network connectivity and configuration. Check POTS configuration.'
                            },
                    '9' => {
                             'Description' => 'A condition meaning number of SIP Message timeouts threshold has crossed for the POTS line.',
                             'Number' => 'ont-svc-pots-sip-mt-tc',
                             'Type' => 'ONT Services POTS',
                             'Repair' => 'The provisioned POTS SIP message timeout TCA crossed during a 15 minute interval. 1. Check network connectivity and configuration. 2. Check SIP server configuration. 3. Deprovision service if no longer required.'
                           },
                    '25' => {
                              'Number' => 'ont-svc-pots-http-auth',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'Repair' => 'To clear, an Authentication must be successful on a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS'
                            },
                    '5' => {
                             'Number' => 'ont-svc-pots-icnf-http',
                             'Description' => 'A condition meaning iConfig HTTP redirect failed for a POTS line.',
                             'Repair' => 'The provisioned POTS service HTTP redirect failed. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials. 4. Check HTTP server configuration. 5. Verify configuration document data is correct. 6. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS'
                           },
                    '30' => {
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, reduce the planned number of POTS ports.',
                              'Description' => 'The UNI is out of service because the planned number of POTS ports is more than the actual number of POTS ports of a plug-in ONT Card.',
                              'Number' => 'ont-svc-pots-poos'
                            },
                    '15' => {
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'Number' => 'ont-svc-pots-subs-auth',
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, Subscription must be successful or a non-401/407 error response is received. Check network connectivity and configuration. Check POTS configuration.'
                            },
                    '24' => {
                              'Number' => 'ont-svc-pots-http-tls',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TLS session could not be established.',
                              'Repair' => 'To clear, a TLS session must be established on a subsequent document retrieval attempt. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS'
                            },
                    '16' => {
                              'Repair' => 'To clear, Subscribe responses must be received. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Number' => 'ont-svc-pots-subs-to',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed out.'
                            },
                    '19' => {
                              'Number' => 'ont-svc-pots-notref-to',
                              'Description' => 'iConfig Notify response failed for a subscription refresh for VOIP profile because it was not received prior to timeout.',
                              'Repair' => 'To clear, Any Notify must be received for Subscription. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS'
                            },
                    '6' => {
                             'Type' => 'ONT Services POTS',
                             'Repair' => 'The provisioned POTS Service was rejected by the ONT during OMCI configuration requests. Verify POTS service capability of ONT. Restart ONT to see if problem persists, or deprovision unsupported POTS service port.',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the provisioned POTS service. One possible reason is that the POTS service is not physically supported by the ONT (e.g. POTS provisioned for port that does not support POTS, special version of 2GONT).',
                             'Number' => 'ont-svc-pots-sip-reg'
                           },
                    '21' => {
                              'Repair' => 'To clear, A valid Notify must be received. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS',
                              'Number' => 'ont-svc-pots-not-rej',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the subscription request was rejected by the configuration server.'
                            },
                    '29' => {
                              'Number' => 'ont-svc-pots-insuff',
                              'Description' => 'VOIP service cannot not be provided because insufficient configuration data was received. More or more of these parameters has not been configured: registrar_uri, registrar_route, outbound_proxy, address_of_record, contact_uri_user, or digit_map.',
                              'Repair' => 'To clear, a Subsequent document retrieval which provides sufficient data must occur. Check POTS configuration document.',
                              'Type' => 'ONT Services POTS'
                            },
                    '18' => {
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, Any Notify must be received for Subscription. Check network connectivity and configuration. Check POTS configuration.',
                              'Description' => 'iConfig Notify response for a new subscription failed for VOIP profile because it was not received prior to timeout.',
                              'Number' => 'ont-svc-pots-not-to'
                            },
                    '28' => {
                              'Repair' => 'To clear, a Subsequent document retrieval attempt must be successful. Check POTS configuration document.',
                              'Type' => 'ONT Services POTS',
                              'Number' => 'ont-svc-pots-http-mal',
                              'Description' => 'VOIP client cannot use configuration document for VOIP profile because the configuration document is malformed.'
                            },
                    '26' => {
                              'Number' => 'ont-svc-pots-http-to',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because all attempted retransmissions timed out.',
                              'Repair' => 'To clear, a Subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check POTS configuration.',
                              'Type' => 'ONT Services POTS'
                            },
                    '7' => {
                             'Number' => 'ont-svc-pots-sip-inv',
                             'Description' => 'A condition meaning SIP INVITE request for the POTS line failed.',
                             'Repair' => 'The provisioned POTS service SIP invite failed. 1. Check network connectivity and configuration 2. Verify domain name. 3. Verify security authentication credentials. 4. Check SIP server configuration.  (Note: 480 and 486 responses are not considered failures for this alarm.) 5. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS'
                           },
                    '20' => {
                              'Type' => 'ONT Services POTS',
                              'Repair' => 'To clear, A valid Notify must be received. Check network connectivity and configuration. Check POTS configuration.',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the Notify was malformed.',
                              'Number' => 'ont-svc-pots-not-mal'
                            },
                    '2' => {
                             'Description' => 'A condition meaning that the POTS Realtime Transport Control Protocol packet stream was lost during an active voice call The RTCP stream is used for collecting statistics and quality data on a voice call.',
                             'Number' => 'ont-svc-pots-rtcp-lost',
                             'Type' => 'ONT Services POTS',
                             'Repair' => 'An active Voice call RTCP packets stream was lost. 1. Check connectivity with remote POTS interface (statistics and QOS data for a call). 2. Check network configuration.'
                           },
                    '4' => {
                             'Number' => 'ont-svc-pots-icnf-ntfy',
                             'Description' => 'A condition meaning iConfig NOTIFY failed for a POTS line.',
                             'Repair' => 'The provisioned POTS service NOTIFY request failed. This request is sent after the subscription SUBSCRIBE request. 1. Check network connectivity and configuration. 2. Check iConfig configuration. 3. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS'
                           },
                    '8' => {
                             'Repair' => 'The provisioned POTS service SIP subscribe failed. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check SIP server configuration. 5. Deprovision service if no longer required.',
                             'Type' => 'ONT Services POTS',
                             'Number' => 'ont-svc-pots-sip-subsc',
                             'Description' => 'A condition meaning SIP SUBSCRIBE failed for the POTS line.'
                           }
                  },
          '52' => {
                    '1' => {
                             'Number' => 'eth-link-down',
                             'Description' => 'Ethernet Link Down alarm. Index2 = not used.',
                             'Repair' => 'Check the Ethernet link.',
                             'Type' => 'ethLanx'
                           },
                    '3' => {
                             'Type' => 'ethLanx',
                             'Repair' => 'No special repair action. The conflicted MAC address can be manually prohibited/permitted if needed.',
                             'Description' => 'Duplicate MAC address from Ethernet port of LAN switch. Index2 = VLAN ID. Here index1 means the port with the later coming MAC address that causes conflict. Index2 means the VLAN domain on which the conflict happened.',
                             'Number' => 'mac-conflict'
                           },
                    '10' => {
                              'Number' => 'oper-speed-mismatch',
                              'Description' => 'There is mismatch in administrative and operational speed. Index 1 = Logical Port Number. Index 2 = not used.',
                              'Repair' => 'Check the configuration mode of the port and change the administrative speed based on the port capability, SFP/XFP/RJ45 interfaces used, such that operational speed matches with the administrative speed.',
                              'Type' => 'ethLanx'
                            }
                  },
          '94' => {
                    '2' => {
                             'Type' => 'OLT PON TC TCA',
                             'Repair' => '1 Check ONT upstream bandwidth configurations. 2 Reassign some subscribers to other PON ports.',
                             'Description' => 'The alarm is raised when upstream traffic rate exceed the configured threshold in one interval. The alarm is cleared when the upstream traffic rate go below the configured threshold in another interval.',
                             'Number' => 'olt-pon-up-bw-tca'
                           },
                    '3' => {
                             'Description' => 'The alarm is raised when downstream traffic rate exceed the configured threshold in one interval. The alarm is cleared when the downstream traffic rate go below the configured threshold in another interval.',
                             'Number' => 'olt-pon-down-bw-tca',
                             'Type' => 'OLT PON TC TCA',
                             'Repair' => '1. Check ONT downstream bandwidth configurations. 2. Reassign some subscribers to other PON ports.'
                           },
                    '1' => {
                             'Number' => 'olt-pon-tc-err-frag-tc',
                             'Description' => 'OLT Near End (receive at OLT) number of a PON\'s unforwarded GEM Fragments due to Header Errors or Unavailable Resources Threshold Crossing Alert.',
                             'Repair' => '1. Check Receive PON signal at OLT. 2. Check Transmit PON signal at ONT. 3. Check ONT for ONT TC ERRFRAGS and isolate at ONT level if ONT counts exist. 4. Reset LT. 5. Replace associated LT at OLT if PM counts persist.',
                             'Type' => 'OLT PON TC TCA'
                           }
                  },
          '90' => {
                    '3' => {
                             'Type' => 'ONT TC TCA',
                             'Repair' => '1. Check Receive PON signal at ONT. 2. Check Transmit PON signal at OLT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.',
                             'Description' => 'ONT Near End (receive at ONT) BAD GEM Headers Threshold Crossing Alert. Note: aggregate ONT count across all GEM ports, except OMCI and Multicast GEM ports.',
                             'Number' => 'ont-tc-bad-gem-hd-tc'
                           },
                    '2' => {
                             'Number' => 'ont-tc-tx-los-frag-tc',
                             'Description' => 'ONT Near End (transmit at ONT) Lost GEM Fragment Threshold Crossing Alert. Note: aggregate ONT count across all GEM ports, except OMCI and Multicast GEM ports.',
                             'Repair' => '1. Check PON signal at ONT. 2. Reset ONT. 3. If PM counts persist, replace ONT.',
                             'Type' => 'ONT TC TCA'
                           },
                    '1' => {
                             'Description' => 'ONT Near End (receive at ONT) Lost GEM Fragment Threshold Crossing Alert. Note: aggregate ONT count across all GEM ports, except OMCI and Multicast GEM ports.',
                             'Number' => 'ont-tc-rx-los-frag-tc',
                             'Type' => 'ONT TC TCA',
                             'Repair' => '1. Check Receive PON signal at ONT. 2. Check Transmit PON signal at OLT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.'
                           }
                  },
          '237' => {
                     '25' => {
                               'Number' => 'cust-alm25',
                               'Description' => 'HGU TR069 customized alarm 25.',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '31' => {
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Number' => 'cust-alm31',
                               'Description' => 'HGU TR069 customized alarm 31.'
                             },
                     '5' => {
                              'Number' => 'cust-alm5',
                              'Description' => 'HGU TR069 customized alarm 5.',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm'
                            },
                     '30' => {
                               'Description' => 'HGU TR069 customized alarm 30.',
                               'Number' => 'cust-alm30',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                             },
                     '15' => {
                               'Description' => 'HGU TR069 customized alarm 15.',
                               'Number' => 'cust-alm15',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                             },
                     '24' => {
                               'Number' => 'cust-alm24',
                               'Description' => 'HGU TR069 customized alarm 24.',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '16' => {
                               'Number' => 'cust-alm16',
                               'Description' => 'HGU TR069 customized alarm 16.',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '19' => {
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Number' => 'cust-alm19',
                               'Description' => 'HGU TR069 customized alarm 19.'
                             },
                     '6' => {
                              'Number' => 'cust-alm6',
                              'Description' => 'HGU TR069 customized alarm 6.',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm'
                            },
                     '22' => {
                               'Number' => 'cust-alm22',
                               'Description' => 'HGU TR069 customized alarm 22.',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '13' => {
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Number' => 'cust-alm13',
                               'Description' => 'HGU TR069 customized alarm 13.'
                             },
                     '1' => {
                              'Number' => 'cust-alm1',
                              'Description' => 'HGU TR069 customized alarm 1.',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm'
                            },
                     '3' => {
                              'Description' => 'HGU TR069 customized alarm 3.',
                              'Number' => 'cust-alm3',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                            },
                     '27' => {
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Number' => 'cust-alm27',
                               'Description' => 'HGU TR069 customized alarm 27.'
                             },
                     '14' => {
                               'Description' => 'HGU TR069 customized alarm 14.',
                               'Number' => 'cust-alm14',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                             },
                     '10' => {
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Description' => 'HGU TR069 customized alarm 10.',
                               'Number' => 'cust-alm10'
                             },
                     '23' => {
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Description' => 'HGU TR069 customized alarm 23.',
                               'Number' => 'cust-alm23'
                             },
                     '11' => {
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Description' => 'HGU TR069 customized alarm 11.',
                               'Number' => 'cust-alm11'
                             },
                     '12' => {
                               'Number' => 'cust-alm12',
                               'Description' => 'HGU TR069 customized alarm 12.',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '9' => {
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Number' => 'cust-alm9',
                              'Description' => 'HGU TR069 customized alarm 9.'
                            },
                     '17' => {
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Number' => 'cust-alm17',
                               'Description' => 'HGU TR069 customized alarm 17.'
                             },
                     '7' => {
                              'Description' => 'HGU TR069 customized alarm 7.',
                              'Number' => 'cust-alm7',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                            },
                     '20' => {
                               'Number' => 'cust-alm20',
                               'Description' => 'HGU TR069 customized alarm 20.',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '2' => {
                              'Description' => 'HGU TR069 customized alarm 2.',
                              'Number' => 'cust-alm2',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                            },
                     '4' => {
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                              'Description' => 'HGU TR069 customized alarm 4.',
                              'Number' => 'cust-alm1'
                            },
                     '8' => {
                              'Description' => 'HGU TR069 customized alarm 8.',
                              'Number' => 'cust-alm8',
                              'Type' => 'HGU TR069 CUST Alarm',
                              'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                            },
                     '21' => {
                               'Description' => 'HGU TR069 customized alarm 21.',
                               'Number' => 'cust-alm21',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                             },
                     '29' => {
                               'Description' => 'HGU TR069 customized alarm 29.',
                               'Number' => 'cust-alm29',
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.'
                             },
                     '18' => {
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Description' => 'HGU TR069 customized alarm 18.',
                               'Number' => 'cust-alm18'
                             },
                     '28' => {
                               'Number' => 'cust-alm28',
                               'Description' => 'HGU TR069 customized alarm 28.',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Type' => 'HGU TR069 CUST Alarm'
                             },
                     '26' => {
                               'Type' => 'HGU TR069 CUST Alarm',
                               'Repair' => 'Check the configuration according to the alarm definition to see why failed.',
                               'Description' => 'HGU TR069 customized alarm 26.',
                               'Number' => 'cust-alm26'
                             }
                   },
          '213' => {
                     '1' => {
                              'Repair' => 'Chenk ONT LAN link and figure out which ports are looped',
                              'Type' => 'ONT Diagnostics',
                              'Number' => 'ont-loopdetect',
                              'Description' => 'Port loop happened at ONT side  index2=logical number of ONT LAN port'
                            }
                   },
          '240' => {
                     '2' => {
                              'Type' => 'Ethernet Ring',
                              'Repair' => 'Check for the connectivity break down of the reported path on the Eth-Ring.',
                              'Description' => 'Raised when an eth-ring node does not receive any R-APS messages for 3.5 times the interval.',
                              'Number' => 'ethernet-ring-fop-to'
                            },
                     '3' => {
                              'Type' => 'Ethernet Ring',
                              'Repair' => 'Check configurations, two or more nodes are configured as an RPL owner in a ring, make the owner unique in an ERPS Ring Instance.',
                              'Description' => 'Raised when a node configured as an RPL owner in an ERPS Ring receives an NR-RB with a node ID different from its own node ID and cleared when the node is not receiving any NR-RB packets for a period of (k * RAPS Frame Interval) sec, where 3.25 is smaller or equal then k and k is smaller or equal then 3.5.',
                              'Number' => 'ethernet-ring-fop-pm'
                            },
                     '1' => {
                              'Type' => 'Ethernet Ring',
                              'Repair' => 'Check for the connectivity break down of the reported path on the Eth-Ring.',
                              'Description' => 'Raised when the Ring Path state is blocked and Cleared when the ring path state is forward or shutdown of Ring instance or path.',
                              'Number' => 'ethernet-ring-pthfwst'
                            }
                   },
          '180' => {
                     '3' => {
                              'Repair' => 'SIPUA register connect  - Cannot connect to registration server (due to bad credentials or other fault after the port responded) Possible reasons are: Invalid user login and password. Possible solutions are: Verify configuration.',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Number' => 'ont-sipa-reg-con-fail',
                              'Description' => 'SIPUA register connect  - Cannot connect to registration server (due to bad credentials or other fault after the port responded)'
                            },
                     '2' => {
                              'Repair' => 'SIPUA register reach\\"" \\""Cannot reach registration server (the port cannot be reached, ICMP errors). Possible reasons are: Connectivity lost. Possible solutions are: Check network connectivity and configuration.  Check for network alarms. Perform PING to ONT.',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Number' => 'ont-sipa-reg-rec-fail',
                              'Description' => 'SIPUA register reach  - Cannot reach registration server (the port cannot be reached, ICMP errors)'
                            },
                     '1' => {
                              'Description' => 'SIPUA register name  - Failed to resolve the registration server name',
                              'Number' => 'ont-sipa-reg-nm-fail',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Repair' => 'SIPUA register name\\"" \\""Failed to resolve the registration server name.  Possible reasons are: Domain name of SIP server not resolvable. Possible solutions are: Verify registration server name. Check DNS server IP address.'
                            },
                     '5' => {
                              'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned SIPUA (SIP User Attribute). Possible reasons are:         1.  The service is not supported by the ONT.         2.  Setup problem. Possible solutions are to restart ONT or to deprovision the SIPUA since not supported.',
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Number' => 'ont-sipa-reg-mis',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned SIPUA (SIP User Attribute).'
                            },
                     '4' => {
                              'Type' => 'ONT Services VoIP SIP Agent Config',
                              'Repair' => 'SIPUA register validate\\"" \\""Cannot validate registration server Possible solutions are: Verify configuration.',
                              'Description' => 'SIPUA register validate - Cannot validate registration server',
                              'Number' => 'ont-sipa-reg-val-fail'
                            }
                   },
          '104' => {
                     '1' => {
                              'Type' => 'Externaldev',
                              'Repair' => 'Check existence of Environment Box.',
                              'Description' => 'The environment box doesn\'t exist or is not alive.',
                              'Number' => 'loss-env-mon'
                            }
                   },
          '129' => {
                     '20' => {
                               'Repair' => '-',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-gen-tod-out-sync',
                               'Description' => 'ONU lost the TOD sync from OLT.'
                             },
                     '2' => {
                              'Description' => 'Fan Failure at the ONT/ONU.',
                              'Number' => 'ont-gen-fan-fail',
                              'Type' => 'ONT General Supplemental',
                              'Repair' => '1. Check Fan. 2. Check Ambient Temperature.'
                            },
                     '7' => {
                              'Type' => 'ONT General Supplemental',
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table. Note: only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO. Possible reasons for alarm are: 1. if PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table; 2. if DLVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match. Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table. Note: only valid when ENT-ONT PLANVER or DLVER is provisioned as AUTO .',
                              'Number' => 'ont-gen-sw-version'
                            },
                     '8' => {
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output.',
                              'Type' => 'ONT General Supplemental',
                              'Number' => 'ont-poe-exceed-max',
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU.'
                            },
                     '4' => {
                              'Number' => 'ont-gen-high-temp-ex',
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.',
                              'Repair' => '1. Check Fan. 2. Check Ambient Temperature.',
                              'Type' => 'ONT General Supplemental'
                            },
                     '18' => {
                               'Number' => 'ont-olt-rx-pw-warnlo',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module.',
                               'Type' => 'ONT General Supplemental'
                             },
                     '21' => {
                               'Repair' => 'Check OLT and/or ONT to see why failed to tune.',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-gen-tune-fail',
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT. Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair and Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2. Note: this alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1).'
                             },
                     '15' => {
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support loop detection.',
                               'Description' => 'ONT loop detection configuration mismatch.',
                               'Number' => 'ont-loopdetect-mis'
                             },
                     '5' => {
                              'Type' => 'ONT General Supplemental',
                              'Repair' => 'Indication that an emergency phone call is active. Wait for the call to terminate. Note: during an emergency call, no upgrade or modification to the system should be performed which could cause call termination.',
                              'Description' => 'Emergency Call active on ONT.',
                              'Number' => 'ont-gen-emergency-call'
                            },
                     '25' => {
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-opti-malfunc',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.'
                             },
                     '19' => {
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.',
                               'Number' => 'ont-olt-rx-pw-warnhig',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module.'
                             },
                     '16' => {
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module,',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-olt-rx-pw-lo',
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (decrease the number of ONT or remove optical attenuator).'
                             },
                     '24' => {
                               'Repair' => 'Check the Power of PDs under the ONT.',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-poe-overload-yell',
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.'
                             },
                     '23' => {
                               'Number' => 'ont-gen-tod-mismatch',
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.',
                               'Repair' => 'Check whether multiple PTP Port Profiles are supported by ONT.',
                               'Type' => 'ONT General Supplemental'
                             },
                     '3' => {
                              'Number' => 'ont-gen-high-temp',
                              'Description' => 'Abnormally high temperature at the ONT/ONU.',
                              'Repair' => '1. Check Fan. 2. Check Ambient Temperature.',
                              'Type' => 'ONT General Supplemental'
                            },
                     '10' => {
                               'Repair' => 'Check ONT capability and whether support this function or parameter.',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-gen-rssi-mis',
                               'Description' => 'ONT RSSI configuration mismatch.'
                             },
                     '14' => {
                               'Number' => 'ont-gen-bias-high',
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold.',
                               'Repair' => 'Check and decrease ONT SFP bias current.',
                               'Type' => 'ONT General Supplemental'
                             },
                     '1' => {
                              'Number' => 'ont-gen-sw-dnload-file',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT. 2. Retry the download again. 3. Reload the ONT image on the OLT. Call Nokia customer service.',
                              'Type' => 'ONT General Supplemental'
                            },
                     '22' => {
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.',
                               'Number' => 'hgu-tr069-parm-fail',
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check HGU TR069 parameters to see why failed to be provisioned.'
                             },
                     '13' => {
                               'Number' => 'ont-gen-volt-high',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold.',
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Type' => 'ONT General Supplemental'
                             },
                     '17' => {
                               'Repair' => '1. Check optical attenuator or the line problem. 2. Check SFP module.',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-olt-rx-pw-hig',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit.'
                             },
                     '9' => {
                              'Type' => 'ONT General Supplemental',
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok. 3. Retry the download again.',
                              'Description' => 'Download of voice xml file to ONT failed (for OMCI download method).',
                              'Number' => 'ont-gen-cfgdld-fail'
                            },
                     '11' => {
                               'Type' => 'ONT General Supplemental',
                               'Repair' => 'Check and increase ONT Tx power.',
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold.',
                               'Number' => 'ont-gen-tx-pwr-low'
                             },
                     '12' => {
                               'Repair' => 'Check and decrease ONT SFP temperature.',
                               'Type' => 'ONT General Supplemental',
                               'Number' => 'ont-gen-temp-high',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold.'
                             }
                   },
          '242' => {
                     '15' => {
                               'Description' => 'SIP subscribe failure, because of failure response from server. Additional info: secondary SIP termination.',
                               'Number' => 'subs-srvfailresp-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check SIP server'
                             },
                     '7' => {
                              'Type' => 'SIP Secondary Termination',
                              'Repair' => 'Check domain name',
                              'Description' => 'SIP registration failure, because of resolve domain name failure. Additional info: secondary SIP termination.',
                              'Number' => 'reg-domainname-sec'
                            },
                     '20' => {
                               'Repair' => 'When emergency call finish, it will be cleared',
                               'Type' => 'SIP Secondary Termination',
                               'Number' => 'emergency-call-sec',
                               'Description' => 'Emergency call is ongoing. Additional info: secondary SIP termination. When emergency call finish, it will be cleared.'
                             },
                     '8' => {
                              'Repair' => 'Check auth element',
                              'Type' => 'SIP Secondary Termination',
                              'Number' => 'reg-auth-sec',
                              'Description' => 'SIP registration failure, because of authenticate failure. Additional info: secondary SIP termination.'
                            },
                     '16' => {
                               'Description' => 'SIP subscribe failure, because of resolve domain name failure. Additional info: secondary SIP termination.',
                               'Number' => 'subs-domainname-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check domain name'
                             },
                     '19' => {
                               'Description' => 'SIP subscribe initial failure, because of message timeout. Additional info: secondary SIP termination.',
                               'Number' => 'subs-inittimeout-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check network'
                             },
                     '18' => {
                               'Description' => 'SIP subscribe refresh failure, because of message timeout. Additional info: secondary SIP termination.',
                               'Number' => 'subs-refreshfail-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check network'
                             },
                     '13' => {
                               'Description' => 'SIP invite failure, because of message timeout. Additional info: secondary SIP termination.',
                               'Number' => 'inv-timeout-sec',
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check network'
                             },
                     '14' => {
                               'Type' => 'SIP Secondary Termination',
                               'Repair' => 'Check SIP server',
                               'Description' => 'SIP invite failure, because of failure response from server. Additional info: secondary SIP termination.',
                               'Number' => 'inv-srvfailresp-sec'
                             },
                     '10' => {
                               'Repair' => 'Check SIP server',
                               'Type' => 'SIP Secondary Termination',
                               'Number' => 'reg-srvfailresp-sec',
                               'Description' => 'SIP registration failure, because of failure response from server. Additional Info: secondary SIP termination: SIP error response received from the registrar server.'
                             },
                     '12' => {
                               'Repair' => 'Check auth element',
                               'Type' => 'SIP Secondary Termination',
                               'Number' => 'inv-auth-sec',
                               'Description' => 'SIP invite failure, because of authenticate failure. Additional info: secondary SIP termination.'
                             },
                     '11' => {
                               'Number' => 'inv-domainname-sec',
                               'Description' => 'SIP invite failure, because of resolve domain name failure. Additional info: secondary SIP termination.',
                               'Repair' => 'Check domain name',
                               'Type' => 'SIP Secondary Termination'
                             },
                     '9' => {
                              'Type' => 'SIP Secondary Termination',
                              'Repair' => 'Check network',
                              'Description' => 'SIP registration failure, because of message timeout. Additional info: secondary SIP termination.',
                              'Number' => 'reg-timeout-sec'
                            },
                     '17' => {
                               'Repair' => 'Check auth element',
                               'Type' => 'SIP Secondary Termination',
                               'Number' => 'subs-auth-sec',
                               'Description' => 'SIP subscribe failure, because of authenticate failure. Additional info: secondary SIP termination.'
                             }
                   },
          '86' => {
                    '4' => {
                             'Description' => '1550nm Video Optical signal level is too LOW.',
                             'Number' => 'ont-svc-v-ani-lv-low',
                             'Type' => 'ONT Services Video Ani',
                             'Repair' => 'Check RF video signal (1550nm) and increase signal level.'
                           },
                    '1' => {
                             'Number' => 'ont-svc-v-ani-conf-mis',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the Video ANI service.',
                             'Repair' => 'The provisioned VIDEO ANI Service was rejected by the ONT during OMCI configuration requests. Verify RF Video Overlay service capability of ONT. Restart ONT to see if problem persists, or delete unsupported Video port.',
                             'Type' => 'ONT Services Video Ani'
                           },
                    '3' => {
                             'Description' => '1550nm Video Optical signal level is too HIGH.',
                             'Number' => 'ont-svc-v-ani-lv-high',
                             'Type' => 'ONT Services Video Ani',
                             'Repair' => 'Check RF video signal (1550nm) and decrease signal level.'
                           },
                    '2' => {
                             'Type' => 'ONT Services Video Ani',
                             'Repair' => '1. Determine why ONT has lost RF video input signal. 2. Check video signal.',
                             'Description' => 'Loss of signal on the RF Video overlay port interface. This is actually the OMCI Video loss of signal alarm on the PPTP Video ANI Managed Entity.',
                             'Number' => 'ont-svc-v-ani-loss-sig'
                           }
                  },
          '95' => {
                    '1' => {
                             'Number' => 'olt-ont-tc-err-frag-tc',
                             'Description' => 'OLT Near End (receive at OLT) number of an ONT\'s unforwarded GEM Fragments due to Header Errors or Unavailable Resources Threshold Crossing Alert.',
                             'Repair' => '1. Check Receive PON signal at OLT. 2. Check Transmit PON signal at ONT. 3. Reset ONT. 4. Replace ONT if PM counts persist. 5. Replace associated LT at OLT if PM counts persist.',
                             'Type' => 'OLT ONT TC TCA'
                           }
                  },
          '60' => {
                    '3' => {
                             'Description' => 'ONT Card removed without being deprovisioned. (Improper Removal). (Non-integrated).',
                             'Number' => 'ont-sbscr-lim-removal',
                             'Type' => 'ONT Subscriber Card',
                             'Repair' => '1. Install Missing ONT card. 2. Or deprovision ONT card and services if no longer supported.'
                           },
                    '2' => {
                             'Description' => 'Plug-In ONT Card is wrong type. (Non-integrated and integrated).',
                             'Number' => 'ont-sbscr-lim-type-mis',
                             'Type' => 'ONT Subscriber Card',
                             'Repair' => 'Install correct type ONT card.'
                           },
                    '7' => {
                             'Description' => 'The actual number of ports of a plug-in ONT Card is different then the planned number of ports. (Non-integrated and integrated).',
                             'Number' => 'ont-sbscr-lim-port-mis',
                             'Type' => 'ONT Subscriber Card',
                             'Repair' => '1. Install ONT card with correct number of ports. 2. Reprovision the ONT card with the correct number of ports.'
                           },
                    '1' => {
                             'Repair' => '1. Install Missing ONT card. 2. Or deprovision ONT card and services if no longer supported.',
                             'Type' => 'ONT Subscriber Card',
                             'Number' => 'ont-sbscr-lim-missing',
                             'Description' => 'Provisioned ONT Card Missing. (Non-integrated).'
                           },
                    '4' => {
                             'Number' => 'ont-sbscr-lim-fail',
                             'Description' => 'ONT Card failure detected or failed self test. (Non-integrated).',
                             'Repair' => 'Replace Failed ONT card.',
                             'Type' => 'ONT Subscriber Card'
                           },
                    '6' => {
                             'Type' => 'ONT Subscriber Card',
                             'Repair' => 'The provisioned card was rejected by the ONT during OMCI configuration requests. Restart ONT to see if problem persists or delete unsupported card.',
                             'Description' => 'A condition meaning that the ONT did not accept the OMCI configuration requests for the provisioned ONU card.',
                             'Number' => 'ont-sbscr-lim-svc-mis'
                           }
                  },
          '225' => {
                     '17' => {
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'pon-t-txmcdropfrmmd',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.'
                             },
                     '9' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'Number' => 'pon-t-rxtotutillo',
                              'Description' => 'Upstream Total Utilization has exceeded Low TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '12' => {
                               'Number' => 'pon-t-dbacongperiodlo',
                               'Description' => 'DBA Congestion Period has exceeded Low TCA setting.',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Type' => 'PON BW Utilization TCAs'
                             },
                     '11' => {
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Description' => 'DBA Congestion Period has exceeded Medium TCA setting.',
                               'Number' => 'pon-t-dbacongperiodmd'
                             },
                     '3' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'Number' => 'pon-t-txmcutillo',
                              'Description' => 'Downstream Multicast Utilization has exceeded Low TCA setting.'
                            },
                     '10' => {
                               'Number' => 'pon-t-dbacongperiodhi',
                               'Description' => 'DBA Congestion Period has exceeded High TCA setting.',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Type' => 'PON BW Utilization TCAs'
                             },
                     '14' => {
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs',
                               'Number' => 'pon-t-txucdropfrmmd',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Medium TCA setting.'
                             },
                     '22' => {
                               'Number' => 'pon-t-rxtotdropfrmhi',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded High TCA setting.',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs'
                             },
                     '13' => {
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'pon-t-txucdropfrmhi',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.'
                             },
                     '1' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'Number' => 'pon-t-txmcutilhi',
                              'Description' => 'Downstream Multicast Utilization has exceeded High TCA setting.'
                            },
                     '23' => {
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'pon-t-rxtotdropfrmmd'
                             },
                     '6' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'Number' => 'pon-t-txtotutillo',
                              'Description' => 'Downstream Total Utilization has exceeded Low TCA setting.  a Index2 = 1 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '19' => {
                               'Number' => 'pon-t-txbcdropfrmhi',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded High TCA setting.',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs'
                             },
                     '16' => {
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'pon-t-txmcdropfrmhi'
                             },
                     '24' => {
                               'Number' => 'pon-t-rxtotdropfrmlo',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Low TCA setting.',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs'
                             },
                     '15' => {
                               'Number' => 'pon-t-txucdropfrmlo',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Low TCA setting.',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs'
                             },
                     '5' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'Number' => 'pon-t-txtotutilmd',
                              'Description' => 'Downstream Total Utilization has exceeded Medium TCA setting a Index2 = 1 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '21' => {
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'pon-t-txbcdropfrmlo',
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.'
                             },
                     '18' => {
                               'Type' => 'PON BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'pon-t-txmcdropfrmlo'
                             },
                     '4' => {
                              'Number' => 'pon-t-txtotutilhi',
                              'Description' => 'Downstream Total Utilization has exceeded High TCA setting a Index2 = 1 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding  utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs'
                            },
                     '8' => {
                              'Type' => 'PON BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Description' => 'Upstream Total Utilization has exceeded Medium TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'pon-t-rxtotutilmd'
                            },
                     '20' => {
                               'Number' => 'pon-t-txbcdropfrmmd',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Medium TCA setting.',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'PON BW Utilization TCAs'
                             },
                     '2' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs',
                              'Number' => 'pon-t-txmcutilmd',
                              'Description' => 'Downstream Multicast Utilization has exceeded Medium TCA setting.'
                            },
                     '7' => {
                              'Number' => 'pon-t-rxtotutilhi',
                              'Description' => 'Upstream Total Utilization has exceeded High TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'PON BW Utilization TCAs'
                            }
                   },
          '29' => {
                    '4' => {
                             'Type' => 'SwMgnt',
                             'Repair' => 'Download the desired database again. Restore the desired database.',
                             'Description' => 'Alarm raised by NT in case of a Xvps experiences a database corruption, the Xvps board starts with a default database. Index1 = lowest eqptSlotId of the Xvps pair.',
                             'Number' => 'xvps-inv-dbase'
                           },
                    '9' => {
                             'Number' => 'low-disk-space',
                             'Description' => 'Alarm raised by NT when there is insufficient space for Sw download. A cleanup and re-download is required.',
                             'Repair' => 'Cleanup the software storage and re-download.',
                             'Type' => 'SwMgnt'
                           },
                    '6' => {
                             'Repair' => 'Download the desired CDE file again. Activate the downloaded CDE file.',
                             'Type' => 'SwMgnt',
                             'Number' => 'miss-cde-file',
                             'Description' => 'When a LSM request to download a CDE file from the NT, but the NT does not find this type of CDE file, the NT shall raise this alarm.'
                           },
                    '8' => {
                             'Repair' => 'Download a new CDE profile with valid hash key. Activate the downloaded CDE profile.',
                             'Type' => 'SwMgnt',
                             'Number' => 'cde-hash-error',
                             'Description' => 'Alarm raised by NT when activation of a new CDE profile failed because the CDE profile hash key is wrong.'
                           },
                    '1' => {
                             'Number' => 'sw-rollback',
                             'Description' => 'The system is not able to make the NotActive OSWP and linked database operational (although no error in database is detected). The system performs an implicit rollback to the previous active OSWP (and linked database). Index1 = eqptSlotId of the NT.',
                             'Repair' => 'Remove the corrupted OSWP (ABORT operation). Download the desired OSWP again. Activate the downloaded OSWP.',
                             'Type' => 'SwMgnt'
                           },
                    '2' => {
                             'Repair' => 'Download the desired database again.',
                             'Type' => 'SwMgnt',
                             'Number' => 'db-rollback',
                             'Description' => 'The system is not able to make the selected OSWP and linked database operational (error detected in the linked database). The system comes up with the selected OSWP and the previous linked database (if possible). Index1 = eqptSlotId of the NT.'
                           },
                    '5' => {
                             'Type' => 'SwMgnt',
                             'Repair' => 'Download the desired CDE file again. Activate the downloaded CDE file.',
                             'Description' => 'Alarm raised by NT in case of an Xvps experiences a Customer Dependent Engineering file corruption, the Xvps board will start with default CDE values. Index1 = lowest eqptSlotId of the Xvps pair.',
                             'Number' => 'inv-cde-file'
                           }
                  },
          '152' => {
                     '4' => {
                              'Repair' => 'For Static LAG and Dynamic LAG: - The alarm will be raised, when all ports in the lag are used by the link-map-profile and if any of them have failure mode set to per-link-hash - This would be considered as mis-configuration and might result in packet discards when failure-mode is in effect. And alarm will be raised when No free ports in parent lag and one of the link map profile\'s failure mode is configured as per-link-hash : Configuration needs to be changed by adding free port in parent lag to resume traffic. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. If there are no free ports in that lag, the v-vpls lag sap configuration will be allowed and alarm will be raised : Configuration needs to be changed by either adding free port in parent lag or remove existing link-map-profile to resume traffic. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. When configuring of any new link-map-profile creation in the lag will use all the free port in that lag, then the link-map-profile configuration will be allowed and an alarm will be raised : Configuration needs to be changed by either adding free port in parent lag or remove newly created link-map-profile. - If a lag sap is having pinning and non-pinned port configuration. If the non-pinned port is going down or removed from lag then there is no free port available in parent lag to carry the non-pinned traffic, then an alarm will be raised : Either the down port should become UP or configuration needs to be changed by adding free port in parent lag.',
                              'Type' => 'IHUB LAG',
                              'Number' => 'no-unpinned-free-ports',
                              'Description' => 'Raise Conditions: For Static LAG and Dynamic LAG - The alarm will be raised, when all ports in the lag are used by the link-map-profile and if any of them have failure mode set to per-link-hash and there is a parent lag sap or per-link-hash-lmp sap present in the system - This would be considered as mis-configuration and might result in packet discards when failure-mode is in effect. And alarm will be raised when No free ports in parent lag and one of the link map profile\'s failure mode is configured as per-link-hash. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. If there are no free ports in that lag, the v-vpls lag sap configuration will be allowed and alarm will be raised. - If any v-vpls service is mapped to parent LAG directly and if the LAG is having link-map-profiles, the service can use only the free ports in the parent LAG that is not part of any link-map-profile. When configuring of any new link-map-profile creation in the lag will use all the free port in that lag, then the link-map-profile configuration will be allowed and an alarm will be raised. - If a lag sap is having pinning and non-pinned port configuration. If the non-pinned port is going down or removed from lag then there is no free port available in parent lag to carry the non-pinned traffic, then an alarm will be raised. Clear Conditions: For Static LAG and Dynamic LAG - The alarm will be cleared, when Failure mode is set to discard or on removing the per-link-map profile configuration and When new lag port is configured/available for non pinned traffic. - The alarm will be cleared, when new lag port is configured/available for non pinned traffic and when the mapped LAG sap is removed from that service. - The alarm will be cleared, when new lag port is configured/available for non pinned traffic and On removing the new link-map-profile creation in the lag. - The alarm will be cleared, when new lag port is configured/available for non pinned traffic and On non-pinned port is operationally up.'
                            },
                     '3' => {
                              'Description' => 'Raise Conditions For Static LAG and Dynamic LAG  The alarm will be raised, when switchover cannot happen to a subgroup because there are no ports available in the candidate subgroup (not configured)   The alarm will be raised, when switchover cannot happen because there are no operational ports available in the candidate subgroup For Dynamic LAG  When switchover cannot happen because the number of operational ports in the candidate subgroup is below threshold (peer LACP sync bit FALSE)   Clear Conditions  For static LAG and Dynamic LAG  When Lag is made  admin down   When force-switchover is done to a subgroup in which the alarm is currently present.   When a subgroup becomes the active sub-group For Dynamic LAG   When the number of operational ports in the subgroup to which switchover was attempted  becomes more than its sub-group threshold and the subgroup is made as the active subgroup  Index2-Subgroup identifier',
                              'Number' => 'lagsubgrp-switch-fail',
                              'Type' => 'IHUB LAG',
                              'Repair' => 'Check the number of physical links that are up in the  lag subgroup to which switchover failed. It should be made greater than the configured threshold value for the subgroup. Once it is done, the switchover will happen and the alarm will be cleared'
                            },
                     '2' => {
                              'Description' => 'Raise Conditions For Static LAG and Dynamic LAG When the number of operational ports in a subgroup falls and reaches the configured subgroup threshold  Clear Conditions For Static LAG and Dynamic LAG When Lag is made  admin down  When the operator re-configures the threshold of the subgroup to a value below the number of operational ports in that subgroup When the number of operational ports in a subgroup goes above the configured subgroup threshold   When there are no ports in a subgroup AND if the threshold for the subgroup is zero then subgroup threshold reached alarm for that subgroup should be cleared When the preference for a subgroup is set to zero Index2-Subgroup identifier',
                              'Number' => 'lagsubgrp-thresh-reach',
                              'Type' => 'IHUB LAG',
                              'Repair' => 'Check the number of physical links that are up in the lag subgroup for which the alarm has occurred. It should be made greater than the configured threshold value for the subgroup'
                            },
                     '1' => {
                              'Repair' => 'Check the physical Ethernet links associated for LAG negotiation or timeout problems.',
                              'Type' => 'IHUB LAG',
                              'Number' => 'lag-down',
                              'Description' => 'The alarm is raised when the ethernet LAG is down. Declared when all the ports in a LAG are operationally down or when the number of operational ports in a LAG drops below the configured port threshold.  Cleared when one or more ports of a LAG are operationally up or when the number of operational ports in a LAG is equal or exceeds the configured port threshold. The alarm is also cleared when the LAG is shutdown.'
                            }
                   },
          '208' => {
                     '2' => {
                              'Number' => 'prot-switchover-fail',
                              'Description' => 'Switchover to standby PON failed',
                              'Repair' => 'NoRepairAction',
                              'Type' => 'Protection Group'
                            },
                     '1' => {
                              'Description' => 'There is no protection available within the Protection Group',
                              'Number' => 'prot-not-available',
                              'Type' => 'Protection Group',
                              'Repair' => 'Check availability of protection equipment'
                            }
                   },
          '109' => {
                     '1' => {
                              'Repair' => 'Check the corresponding queue Load.',
                              'Type' => 'L2Forward',
                              'Number' => 'mac-conflict',
                              'Description' => 'The number of packets dropped by queue exceed threshold.'
                            },
                     '2' => {
                              'Number' => 'vmac-full',
                              'Description' => 'The queue load exceed threshold.',
                              'Repair' => 'Check the corresponding queue Load.',
                              'Type' => 'L2Forward'
                            }
                   },
          '161' => {
                     '15' => {
                               'Type' => 'ONT Services POTS Supplemental',
                               'Repair' => 'To clear, an iConfig configuration must complete successfully.  Check network connectivity and configuration.  Check POTS configuration.',
                               'Description' => 'iConfig VOIP service can not be provided because there was a configuration error that does not map to any specific POTS iConfig alarms.',
                               'Number' => 'ont-svc-pots-icfg-err'
                             },
                     '5' => {
                              'Number' => 'ont-sip-reg-timeout',
                              'Description' => 'SIP Registration failed because all attempted retransmissions timed out.',
                              'Repair' => 'The provisioned POTS service SIP registration failed because all attempted retransmissions timed out.  1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                              'Type' => 'ONT Services POTS Supplemental'
                            },
                     '7' => {
                              'Repair' => 'The provisioned POTS service SIP INVITE failed because domain could not be resolved. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                              'Type' => 'ONT Services POTS Supplemental',
                              'Number' => 'ont-sip-inv-dns',
                              'Description' => 'SIP Invite failed because the domain name could not be resolved.'
                            },
                     '6' => {
                              'Description' => 'SIP Registration failed because there was an error response from the registration server.',
                              'Number' => 'ont-sip-reg-err-resps',
                              'Type' => 'ONT Services POTS Supplemental',
                              'Repair' => 'The provisioned POTS service SIP registration failed because there was an error response from the registration server. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required'
                            },
                     '4' => {
                              'Description' => 'SIP Registration failed because authentication failed between the ONT and the registration server.',
                              'Number' => 'ont-sip-reg-fail',
                              'Type' => 'ONT Services POTS Supplemental',
                              'Repair' => 'The provisioned POTS service SIP registration failed because authentication failed between the ONT and the registration server.  1. Verify security authentication credentials 2. Check SIP server configuration 3. Deprovision service if no longer required'
                            },
                     '14' => {
                               'Number' => 'ont-svc-pots-not-refr',
                               'Description' => 'iConfig Notify response for refresh subscribe failed for VOIP profile because of one of the following conditions:iConfig Notify response for refresh subscribe failed for VOIP profile because the Notify was malformedRefresh subscription request was rejected by the configuration server',
                               'Repair' => 'To clear, A valid Notify response for refresh must be received for Subscription.  Check network connectivity and configuration.  Check POTS configuration.',
                               'Type' => 'ONT Services POTS Supplemental'
                             },
                     '10' => {
                               'Number' => 'ont-sip-inv-auth',
                               'Description' => 'SIP Invite failed because authentication failed between the ONT and the call server.',
                               'Repair' => 'The provisioned POTS service SIP INVITE failed because authentication failed between the ONT and the registration server.  1. Verify security authentication credentials 2. Check SIP server configuration 3. Deprovision service if no longer required',
                               'Type' => 'ONT Services POTS Supplemental'
                             },
                     '13' => {
                               'Repair' => 'To clear, Any refresh must be received for Subscription.  Check network connectivity and configuration.  Check POTS configuration.',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Number' => 'ont-svc-pots-subs-refr',
                               'Description' => 'iConfig subscription could not refreshed because of one of the following conditions:Refresh subscribe could not be sent to the configuration server for VOIP profile because domain name could not be resolvedRefresh subscribe could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration serverRefresh subscribe could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed outRefresh subscribe could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server'
                             },
                     '1' => {
                              'Number' => 'ont-sip-reg-dns',
                              'Description' => 'SIP Registration failed because the domain name could not be resolved.',
                              'Repair' => 'The provisioned POTS service SIP registration failed because domain could not be resolved. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                              'Type' => 'ONT Services POTS Supplemental'
                            },
                     '11' => {
                               'Repair' => 'The provisioned POTS service SIP INVITE failed because all attempted retransmissions timed out.  1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                               'Type' => 'ONT Services POTS Supplemental',
                               'Number' => 'ont-sip-inv-timeout',
                               'Description' => 'SIP Invite failed because all attempted retransmissions timed out.'
                             },
                     '12' => {
                               'Number' => 'ont-sip-inv-err',
                               'Description' => 'SIP Invite failed because there was an error response from the call server.',
                               'Repair' => 'The provisioned POTS service SIP INVITE failed because there was an error response from the registration server. 1. Check network connectivity and configuration 2. Verify domain name 3. Verify security authentication credentials 4. Check SIP server configuration 5. Deprovision service if no longer required',
                               'Type' => 'ONT Services POTS Supplemental'
                             }
                   },
          '232' => {
                     '1' => {
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP temperature.',
                              'Description' => 'Temperature is lower than low threshold.',
                              'Number' => 'soho-sup2-temp-low'
                            },
                     '13' => {
                               'Description' => 'Bias is higher than warn threshold.',
                               'Number' => 'soho-sup2-bias-hwarn',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP bias.'
                             },
                     '14' => {
                               'Description' => 'Bias is lower than warn threshold.',
                               'Number' => 'soho-sup2-bias-lwarn',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP bias.'
                             },
                     '3' => {
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Description' => 'Tx power is higher than high threshold.',
                              'Number' => 'soho-sup2-tx-high'
                            },
                     '10' => {
                               'Description' => 'Temperature is lower than warn threshold.',
                               'Number' => 'soho-sup2-temp-lwarn',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP temperature.'
                             },
                     '11' => {
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Description' => 'Voltage is higher than warn threshold.',
                               'Number' => 'soho-sup2-volt-hwarn'
                             },
                     '12' => {
                               'Repair' => 'Check and increase ONT SFP voltage.',
                               'Type' => 'SOHO ONT General Supplemental 2',
                               'Number' => 'soho-sup2-volt-lwarn',
                               'Description' => 'Voltage is lower than warn threshold.'
                             },
                     '9' => {
                              'Repair' => 'Check and decrease ONT SFP temperature.',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Number' => 'soho-sup2-temp-hwarn',
                              'Description' => 'Temperature is higher than warn threshold.'
                            },
                     '5' => {
                              'Repair' => 'Check and decrease ONT SFP Rx power.',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Number' => 'soho-sup2-rx-hwarn',
                              'Description' => 'Rx power is higher than warn threshold.'
                            },
                     '7' => {
                              'Description' => 'Tx power is higher than warn threshold.',
                              'Number' => 'soho-sup2-tx-hwarn',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.'
                            },
                     '2' => {
                              'Description' => 'Voltage is lower than low threshold.',
                              'Number' => 'soho-sup2-volt-low',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP voltage.'
                            },
                     '8' => {
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'Description' => 'Tx power is lower than warn threshold.',
                              'Number' => 'soho-sup2-tx-lwarn'
                            },
                     '6' => {
                              'Description' => 'Rx power is lower than warn threshold.',
                              'Number' => 'soho-sup2-rx-lwarn',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Rx power.'
                            },
                     '4' => {
                              'Description' => 'Bias is lower than lower threshold.',
                              'Number' => 'soho-sup2-bias-low',
                              'Type' => 'SOHO ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP bias.'
                            }
                   },
          '20' => {
                    '1' => {
                             'Repair' => 'Check link on standby NT.  Check standby boards. Wait for Quench time-out.',
                             'Type' => 'Redundancy',
                             'Number' => 'loss-over-cap',
                             'Description' => 'Switchover capability in a redundant system has been lost.'
                           },
                    '3' => {
                             'Type' => 'Redundancy',
                             'Repair' => 'Check the Tx fiber. Check the default Gateway configuration. Check if the configured IP address of ping connectivity check is correct.',
                             'Description' => 'Notification alarm raised by NT in order to inform the operator that the ping connectivity check to the specific destination IP address has failed.',
                             'Number' => 'ping-check-fail'
                           }
                  },
          '197' => {
                     '2' => {
                              'Number' => 'bfd-max-resource',
                              'Description' => 'The alarm is raised when: Case 1: More than 95%of Max supported sessions reached  Case 2:  Tx / Rx rate exceeded above 95% of the maximum  Index1=not used, Index2=not used  Additional Info Contains: ,,,,,MaxResourceReason,MaxResourceValue,  The MaxResourceReason will have values 0,1 or 2 for exceeding the 95% limits of max number of sessions, Tx rate and Rx rate as per mib definitions below: #define VAL_vRtrBfdMaxSessionReason_maxRxPacketRate 2 #define VAL_vRtrBfdMaxSessionReason_maxTxPacketRate 1 #define VAL_vRtrBfdMaxSessionReason_maxSessionsPerSlot 0  The MaxResourceValue will have the value of number of sessions, Tx rate or Rx rate depending on the MaxResourceReason.',
                              'Repair' => '1. Deletes sessions so that the number of sessions go below 90% of the maximum supported sessions. 2. Increases the receive / transmit interval in interface bfd configuration or deletes sessions so that the Tx / Rx rate goes below 90% of the maximum.',
                              'Type' => 'IHUB BFD'
                            },
                     '3' => {
                              'Description' => 'The alarm is raised when an operator configures a BFD Session which fails due to following reasons: 1. crossing of 100% of BFD Max Resources 2. due to other/environment issues.  Index1: VPRN Service Identifier (svcId in the svcBaseInfoTable) or Base Router (value 0 indicates Base Router) Index2: unique identification for the alarm  Additional Info Contains: IPInterfaceName,RemoteIpAddressType,RemoteIpAddress,LocalIpaddressType,LocalIpaddress,,,Protocol vRtrId,vRtrIfIndex  The RemoteIpAddress refers to the BFD Session Remote Ip Address and the LocalIpAddress refers to the BFD Session Local Ip Address. RemoteIpAddressType and LocalIpaddressType can be either 1 or 2 for IPv4 or IPv6 respectively.  Protocol will have one of the below protocol values in string as defined in MIB:  vRtrIfBfdSessionProtocols  OBJECT-TYPE  SYNTAX  BITS { ospfv2 (0), pim (1), isis (2), staticRoute (3), mcRing (4), rsvp (5), bgp (6), vrrp (7), srrp (8), mcep (9), ldp (10), ipsecTunnel(11) } The strings used will be ospf2, pim, isis, static, mc-ring, rsvp, bgp, vrrp, srrp, mcep, ldp and ipsecTun respectively to align with the CLI display format.',
                              'Number' => 'bfd-stale-entry',
                              'Type' => 'IHUB BFD',
                              'Repair' => 'Remove the bfd-enable configuration from the session for which this alarm is raised. The raised alarm can also be cleared by the following ways:  For static route:  1. When the operator succeeds in configuring the BFD Session by deleting few BFD Sessions or by manipulating Tx / Rx rates and then recreating the failed session. 2. When the static route is disabled 3. When the interface is shutdown 4. When the interface goes operationally down   For OSPF: 1. When the OSPF Neighbor state becomes not FULL or 2way. 2. When VPRN service or the OSPF protocol or the OSPF interface or the IP interface is shutdown or when the OSPF configuration is deleted.  For ISIS: 1. When the ISIS state with the adjacency  (isisISAdjState) becomes failed or down.   2. When the ISIS protocol or the ISIS interface or the ISIS interface for a level or the IP interface is shutdown or when the ISIS configuration is deleted.  For PIM: 1. When the PIM Neighbor adjacency goes down 2. PIM interface is made admin down 3. PIM node is made admin down 4. Interface is removed  For BGP: 1. When the BGP peer goes to an operational state other than Up.   2. When the VPRN service is shutdown or when the BGP protocol or BGP group or BGP peer is shutdown.   For T-LDP: 1. When the TCP session goes down. 2. When the explicit configured peer is removed.  3. When the LDP instance is stopped or when the LDP configuration is deleted. 4. When the operational state of the SDP goes down 5. When the SDP is shutdown. 6. When the SDP binding is shutdown. 7. When the service is shutdown.  For OSPF, ISIS, PIM, BGP: 1. These protocols have a retry mechanism to add the failed BFD sessions. Retry will happen for every 30 seconds interval. 2. When the operator deletes few BFD Sessions or by manipulating tx / rx rates and while retrying, existing failed session succeeds in configuring the new BFD Session.'
                            },
                     '1' => {
                              'Number' => 'bfd-session-down',
                              'Description' => 'The alarm is raised when BFD session goes down.  Index1 : VPRN Service Identifier (svcId in the svcBaseInfoTable) or Base Router (value 0 indicates Base Router) Index2: unique identification for the alarm  Additional Info Contains: IPInterfaceName,RemoteIpAddressType,RemoteIpAddress,LocalIpaddressType,LocalIpaddress,,,vRtrId,vRtrIfIndex  The RemoteIpAddress refers to the BFD Session Remote Ip Address and the LocalIpAddress refers to the BFD Session Local Ip Address. RemoteIpAddressType and LocalIpaddressType can be either 1 or 2 for IPv4 or IPv6 respectively.',
                              'Repair' => '1. Bring the BFD session UP. 2. Delete the BFD session by disabling bfd-enable on the routing protocol(s). 3. Remove the session by disabling bfd on the interface using no bfd. 4. Shutdown the interface on which bfd is enabled. 5. Remove all the associated protocols on which bfd is enabled corresponding to that interface. 6. Shutdown the protocol/s for which bfd is enabled.',
                              'Type' => 'IHUB BFD'
                            }
                   },
          '35' => {
                    '6' => {
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa6'
                           },
                    '19' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa19',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '16' => {
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa16',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                            },
                    '24' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa24',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '15' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa15',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '30' => {
                              'Number' => 'der-spa30',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter'
                            },
                    '31' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa31',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '5' => {
                             'Number' => 'der-spa5',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter'
                           },
                    '25' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa25',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '17' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa17',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '9' => {
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter',
                             'Number' => 'der-spa9',
                             'Description' => 'Derived Alarm for Spatial Filter.'
                           },
                    '11' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa11'
                            },
                    '12' => {
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa12',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                            },
                    '23' => {
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa23',
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                            },
                    '27' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa27'
                            },
                    '14' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa14',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '3' => {
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa3'
                           },
                    '10' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa10',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '22' => {
                              'Number' => 'der-spa22',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter'
                            },
                    '1' => {
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter',
                             'Number' => 'der-spa1',
                             'Description' => 'Derived Alarm for Spatial Filter.'
                           },
                    '13' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa13',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '8' => {
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa8',
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                           },
                    '4' => {
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Number' => 'der-spa4',
                             'Type' => 'spaFilter',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.'
                           },
                    '20' => {
                              'Number' => 'der-spa20',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter'
                            },
                    '2' => {
                             'Number' => 'der-spa2',
                             'Description' => 'Derived Alarm for Spatial Filter.',
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter'
                           },
                    '7' => {
                             'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                             'Type' => 'spaFilter',
                             'Number' => 'der-spa7',
                             'Description' => 'Derived Alarm for Spatial Filter.'
                           },
                    '26' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa26'
                            },
                    '28' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa28'
                            },
                    '18' => {
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Type' => 'spaFilter',
                              'Number' => 'der-spa18',
                              'Description' => 'Derived Alarm for Spatial Filter.'
                            },
                    '29' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa29'
                            },
                    '21' => {
                              'Type' => 'spaFilter',
                              'Repair' => '1. Check the cause of related basic alarm. 2. Check the setting of related spatial filter.',
                              'Description' => 'Derived Alarm for Spatial Filter.',
                              'Number' => 'der-spa21'
                            }
                  },
          '193' => {
                     '1' => {
                              'Repair' => 'Check the configured digitmap.',
                              'Type' => 'SIP DialPlan',
                              'Number' => 'bad-digitmap',
                              'Description' => 'The configured digitmap is unusable.'
                            }
                   },
          '179' => {
                     '1' => {
                              'Type' => 'IHUB LI',
                              'Repair' => 'Enable traffic interception.',
                              'Description' => 'The alarm is raised when interception of traffic is disabled. Operator does this to change online some system settings (e.g  to modify ports used for LI, NTIO planning ,...)  The alarm is cleared when: Disabling intercept session access  Enabling interception of traffic',
                              'Number' => 'li-traffic-disabled'
                            },
                     '2' => {
                              'Type' => 'IHUB LI',
                              'Repair' => 'Lower the number of targets to be intercepted Decrement the number of sessions, traffic to be intercepted by -Attaching a filter to the target. -specifying a more specific target key ( e.g use circuit-id iso remote-id , specify VRF,..)',
                              'Description' => 'The alarm is raised when the sum of all intercepted traffic flows is above 95 % of the maximum. The maximum is 2,5 Gb/s  for NANT-D and 10Gb/s for NANT-E.   The alarm is cleared when the traffic flows go below 90% of the maximum. Next actions causes traffic to diminish or stop: By operator: disabling intercept session access disabling interception of traffic disabling the mediation device disabling all sessions removing a specific target disabling a specific target modifying a target key ( i.e add vlan ) modifying a filter attached to a target ( i.e more specific) removing a filter attached to a target. By system: DHCP lease timeout Target refersh timer timeout By target: Sending/receiving less data Sending DHCP release',
                              'Number' => 'li-bandwidth-limit'
                            },
                     '3' => {
                              'Repair' => 'Lower the number of targets to be intercepted Decrement the number of used resources by -removing/simplifying filters attached to a target -making the target key more specific ( e.g use circuit-id , specify VRF) so less DHCP sessions ( I.e IP addresses ) to be intercepted',
                              'Type' => 'IHUB LI',
                              'Number' => 'li-out-of-res',
                              'Description' => 'The alarm is raised from the moment the hardware is out of resources, i.e to intercept a user filter entries need to be installed for all DHCP session (attached to a given circuit-id or given remote-id)  or per configured static IP. The alarm is cleared when all targets under intercept and their associated flow filters can be installed in HW.  Next actions cause resources to be freed: By operator: 1. disabling lawful intercept session access 2. disabling the mediation device 3. disabling all sessions 4. removing a specific target 5. disabling a specific target 6. modifying a target key ( i.e add vlan ) 7. modifying a filter attached to a target.( i.e less specific) 8. removing a filter attached to a target. By system: 1. DHCP lease timeout 2. Target refersh timer timeout By target: Sending DHCP release'
                            }
                   },
          '3' => {
                   '28' => {
                             'Repair' => 'Check power to the external power supply.',
                             'Type' => 'PlugInUnit',
                             'Number' => 'sem-power-fail',
                             'Description' => 'Applicable for SEM only. Power to the external power source failed. SEM is running battery powered. Applicable to -48V powered variants of SEMS only.'
                           },
                   '12' => {
                             'Number' => 'temp-shutdown',
                             'Description' => 'Board has powered itself off due to too high temperature. This alarm is applicable for LSMs and NTIO (NCNC-G/F, FNIO-D).',
                             'Repair' => 'Check ambient temperature. Check operation of fans. Check board.',
                             'Type' => 'PlugInUnit'
                           },
                   '3' => {
                            'Repair' => 'NoRepairAction',
                            'Type' => 'PlugInUnit',
                            'Number' => 'board-mismatch',
                            'Description' => 'Board detected, but its actual board-type is either unknown or it differs from the planned board-type. This alarm is applicable for all board-types: NT, NTIO, LSM, ACU board.'
                          },
                   '14' => {
                             'Number' => 'board-missing',
                             'Description' => 'Board is planned, no board is detected, but a board has been detected at least once since it is planned. This alarm is applicable for all board types: NT, NTIO, LSM, ACU board, EDSE, SATU.',
                             'Repair' => 'Check board presence.',
                             'Type' => 'PlugInUnit'
                           },
                   '29' => {
                             'Description' => 'Applicable for SEMs only. External power supply voltage has fallen to a dangerously low level.',
                             'Number' => 'sem-ups-fail',
                             'Type' => 'PlugInUnit',
                             'Repair' => 'Check for excessive voltage drop on RFT-V power feed.'
                           },
                   '4' => {
                            'Repair' => 'Check configuration. Download software. Wait for the SW download from the server to be completed.',
                            'Type' => 'PlugInUnit',
                            'Number' => 'waiting-for-sw',
                            'Description' => 'This alarm will be raised when the system is not able to download all the applicable SW files (supported by the active OSWP) towards the board. This alarm is applicable to LSM, NTIO and ITSC boards. The following situations can be distinguished. 1. The board belongs to a board type that is not supported by the active OSWP. 2. The detected board belongs to a board type that is supported by the active OSWP but one or more of the applicable SW files are not available anymore on the file disk of the NT.'
                          },
                   '16' => {
                             'Repair' => 'Force Cold reset of the board and if this fails again, repair the board',
                             'Type' => 'PlugInUnit',
                             'Number' => 'board-init',
                             'Description' => 'A board initialization failure has been detected. This alarm is applicable for LSM and ITSC boards.'
                           },
                   '8' => {
                            'Type' => 'PlugInUnit',
                            'Repair' => 'Check fans and restart board.  In remote boxes, check the fan dust filter as well.',
                            'Description' => 'Temperature threshold on board exceeded. This alarm is applicable for NT, LSM and NTIO (NCNC-G/F, FNIO-D) boards.  In remote boxes, the cause might be a dirty fan dust filter.',
                            'Number' => 'temp-exceeded'
                          },
                   '30' => {
                             'Repair' => 'Check cabling if alarm is persistent. If alarm toggles frequently the board will go in Board Reset Protection mode (alarm 3,17) and will be powered down.',
                             'Type' => 'PlugInUnit',
                             'Number' => 'board-reset-cf',
                             'Description' => 'The LT board or NTIO (FNIO-D) board has reset (Alarm ON followed by an Alarm OFF) or there is a communication failure (Alarm ON).'
                           },
                   '15' => {
                             'Number' => 'board-instl-missing',
                             'Description' => 'Board is planned, no board is detected, and no board has been detected since it is planned. This alarm is applicable for all board types: NT, LSM, ACU board.',
                             'Repair' => 'Insert board.',
                             'Type' => 'PlugInUnit'
                           },
                   '31' => {
                             'Type' => 'PlugInUnit',
                             'Repair' => 'Check SHUB uplink cable for any removal or for any loose contacts.',
                             'Description' => 'This alarm is generated when the SHUB uplink is broken, and it will be forwarded to the NT and further to the ACU.',
                             'Number' => 'shub-uplink'
                           }
                 },
          '233' => {
                     '3' => {
                              'Description' => 'Tx power is higher than high threshold.',
                              'Number' => 'mdu-sup2-tx-high',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.'
                            },
                     '14' => {
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP bias.',
                               'Description' => 'Bias is lower than warn threshold.',
                               'Number' => 'mdu-sup2-bias-lwarn'
                             },
                     '10' => {
                               'Description' => 'Temperature is lower than warn threshold.',
                               'Number' => 'mdu-sup2-temp-lwarn',
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP temperature.'
                             },
                     '13' => {
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP bias.',
                               'Description' => 'Bias is higher than warn threshold.',
                               'Number' => 'mdu-sup2-bias-hwarn'
                             },
                     '1' => {
                              'Repair' => 'Check and increase ONT SFP temperature.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Number' => 'mdu-sup2-temp-low',
                              'Description' => 'Temperature is lower than low threshold.'
                            },
                     '9' => {
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP temperature.',
                              'Description' => 'Temperature is higher than warn threshold.',
                              'Number' => 'mdu-sup2-temp-hwarn'
                            },
                     '12' => {
                               'Description' => 'Voltage is lower than warn threshold.',
                               'Number' => 'mdu-sup2-volt-lwarn',
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP voltage.'
                             },
                     '11' => {
                               'Description' => 'Voltage is higher than warn threshold.',
                               'Number' => 'mdu-sup2-volt-hwarn',
                               'Type' => 'MDU ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP voltage.'
                             },
                     '5' => {
                              'Description' => 'Rx power is higher than warn threshold.',
                              'Number' => 'mdu-sup2-rx-hwarn',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Rx power.'
                            },
                     '2' => {
                              'Repair' => 'Check and increase ONT SFP voltage.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Number' => 'mdu-sup2-volt-low',
                              'Description' => 'Voltage is lower than low threshold.'
                            },
                     '7' => {
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Number' => 'mdu-sup2-tx-hwarn',
                              'Description' => 'Tx power is higher than warn threshold.'
                            },
                     '8' => {
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'Description' => 'Tx power is lower than warn threshold.',
                              'Number' => 'mdu-sup2-tx-lwarn'
                            },
                     '6' => {
                              'Repair' => 'Check and increase ONT SFP Rx power.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Number' => 'mdu-sup2-rx-lwarn',
                              'Description' => 'Rx power is lower than warn threshold.'
                            },
                     '4' => {
                              'Repair' => 'Check and increase ONT SFP bias.',
                              'Type' => 'MDU ONT General Supplemental 2',
                              'Number' => 'mdu-sup2-bias-low',
                              'Description' => 'Bias is lower than lower threshold.'
                            }
                   },
          '107' => {
                     '3' => {
                              'Description' => 'The number of Loss Of Signal errors encountered by the Ethernet interface in the current one-day interval has reached its threshold value.',
                              'Number' => 'etca-day-los',
                              'Type' => 'EthTca',
                              'Repair' => 'Check physical line. Check modem equipment.'
                            },
                     '1' => {
                              'Repair' => 'Check physical line. Check modem equipment.',
                              'Type' => 'EthTca',
                              'Number' => 'etca-los',
                              'Description' => 'The number of Loss Of Signal errors encountered by the Ethernet interface in the current 15 minutes interval has reached its threshold value.'
                            },
                     '2' => {
                              'Description' => 'The number of Frame Check Sequence errors encountered by the Ethernet interface in the current 15 minutes interval has reached its threshold value.',
                              'Number' => 'etca-fcs',
                              'Type' => 'EthTca',
                              'Repair' => 'Check physical line. Check modem equipment.'
                            },
                     '7' => {
                              'Description' => 'The number of received octets by the Ethernet interface in the current one-day interval has reached its threshold value.',
                              'Number' => 'etca-day-rx-octets',
                              'Type' => 'EthTca',
                              'Repair' => 'Add extra lines in the LAG.'
                            },
                     '5' => {
                              'Repair' => 'Add extra lines in the LAG.',
                              'Type' => 'EthTca',
                              'Number' => 'etca-rx-octets',
                              'Description' => 'The number of received octets by the Ethernet interface in the current 15 minutes interval has reached its threshold value.'
                            },
                     '4' => {
                              'Description' => 'The number of Frame Check Sequence errors encountered by the Ethernet interface in the current one-day interval has reached its threshold value.',
                              'Number' => 'etca-day-fcs',
                              'Type' => 'EthTca',
                              'Repair' => 'Check physical line. Check modem equipment.'
                            },
                     '6' => {
                              'Number' => 'etca-tx-octets',
                              'Description' => 'The number of transmitted octets by the Ethernet interface in the current 15 minutes interval has reached its threshold value.',
                              'Repair' => 'Add extra lines in the LAG.',
                              'Type' => 'EthTca'
                            },
                     '8' => {
                              'Type' => 'EthTca',
                              'Repair' => 'Add extra lines in the LAG.',
                              'Description' => 'The number of transmitted octets by the Ethernet interface in the current one-day interval has reached its threshold value.',
                              'Number' => 'etca-day-tx-octets'
                            }
                   },
          '228' => {
                     '4' => {
                              'Description' => 'A condition meaning that the Planned Config File version does not equal the Active Config File version.',
                              'Number' => 'cfg-ver-mismatch',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => '1. Make the Active version equal Planned version via successful activation or 2. Make the Planned version equal Active version via operator update.'
                            },
                     '6' => {
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => 'A condition meaning no Config File match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Description' => 'ONT Config File version control error. Occurs when no match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'Number' => 'cfg-verctrl-err'
                            },
                     '5' => {
                              'Description' => 'Download of Config File to ONT has failed because the file is missing or has an error.',
                              'Number' => 'cfg-file-missing',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => '1. Ensure that Planned Config File version is physically present on the OLT. 2. Retry the download again. 3. Reload the config file on the OLT.  Call Nokia customer service.'
                            },
                     '7' => {
                              'Description' => 'ONT Does Not Support Config File Download Functionality (CFGDLNSUPP)',
                              'Number' => 'cfg-not-supported',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => '1. Set PLNDCFGFILE and DLCFGFILE attribute to DISABLED, or change with an ONT that supports the config file download function. 2. Call ALU customer service'
                            },
                     '1' => {
                              'Number' => 'cfg-dld-fail',
                              'Description' => 'Download of Config File to ONT has failed',
                              'Repair' => '1. Retry the download again. 2. If it fails again, manually clear the alarm. Call Nokia customer service.',
                              'Type' => 'ONT Configuration File Download'
                            },
                     '2' => {
                              'Description' => 'ONT failed to activate the selected Config File.',
                              'Number' => 'cfg-act-fail',
                              'Type' => 'ONT Configuration File Download',
                              'Repair' => '1. Retry another activation . 2. If it fails again, manually clear the alarm. Call Nokia customer service.'
                            },
                     '3' => {
                              'Number' => 'cfg-dld-ip',
                              'Description' => 'A condition meaning that a transfer of Config File from the OLT to the ONT is pending or is actually being transmitted.',
                              'Repair' => 'Not a problem.  This is a transient condition that self clears once download activity ceases.',
                              'Type' => 'ONT Configuration File Download'
                            }
                   },
          '76' => {
                    '16' => {
                              'Number' => 'exp-sfp-1-los',
                              'Description' => 'Expansion shelf SFP1 Loss Of Signal (for FD REM and FD SEM).',
                              'Repair' => 'Check physical line (is optical link from host to remote unit too highly attenuated, is SFP still OK in the host/remote, is optical cable properly connected).',
                              'Type' => 'SFP'
                            },
                    '6' => {
                             'Description' => 'The Host-side SFP module is not assigned with any remote LT but a remote LT is detected to be cabled to it.',
                             'Number' => 'host-sfp-rmtlt',
                             'Type' => 'SFP',
                             'Repair' => 'Check for missing Host-side SFP assignment configuration or whether the remote LT is cabled to the wrong Host-side SFP module.'
                           },
                    '4' => {
                             'Repair' => 'Check Host-side SFP module ID.',
                             'Type' => 'SFP',
                             'Number' => 'host-sfp-inv-id',
                             'Description' => 'Host downlink SFP does not have valid Nokia ID.'
                           },
                    '8' => {
                             'Type' => 'SFP',
                             'Repair' => 'Check for cabling error, shelf type planning error or assignment configuration error.',
                             'Description' => 'The actual shelf type of the remote LT that is cabled to the Host-side SFP module does not match the planned shelf type of the assigned remote LT configured for the Host-side SFP module.',
                             'Number' => 'host-sfp-incompt'
                           },
                    '7' => {
                             'Description' => 'The detected slot ID of the remote LT that is cabled to the Host-side SFP module does not match the assigned remote LT slot ID that is configured for the Host-side SFP module.',
                             'Number' => 'host-sfp-mismatch',
                             'Type' => 'SFP',
                             'Repair' => 'Check for cabling error or Host-side SFP assignment configuration error.'
                           },
                    '2' => {
                             'Number' => 'host-sfp-tx-fail',
                             'Description' => 'Host downlink SFP Tx failure.',
                             'Repair' => 'Check Host-side SFP module.',
                             'Type' => 'SFP'
                           },
                    '5' => {
                             'Description' => 'Host downlink SFP control failure.',
                             'Number' => 'host-sfp-ctrl-fail',
                             'Type' => 'SFP',
                             'Repair' => 'Check Host-side SFP module or I2C bus. If control of all host-side SFPs fails, check the GENC board.'
                           },
                    '15' => {
                              'Type' => 'SFP',
                              'Repair' => 'Check expansion-side module or I2C bus.',
                              'Description' => 'Expansion shelf SFP control failure.',
                              'Number' => 'exp-sfp-ctrl-fail'
                            },
                    '12' => {
                              'Repair' => 'Check the expansion-side SFP module.',
                              'Type' => 'SFP',
                              'Number' => 'exp-sfp-tx-fail',
                              'Description' => 'Expansion shelf SFP Tx failure.'
                            },
                    '11' => {
                              'Number' => 'exp-sfp-los',
                              'Description' => 'Expansion shelf SFP Loss Of Signal.',
                              'Repair' => 'Check physical line.',
                              'Type' => 'SFP'
                            },
                    '17' => {
                              'Number' => 'exp-sfp-2-los',
                              'Description' => 'Expansion shelf SFP2 Loss Of Signal (for FD REM).',
                              'Repair' => 'Check physical line (is optical link from host to remote unit too highly attenuated, is SFP still OK in the host/remote, is optical cable properly connected).',
                              'Type' => 'SFP'
                            },
                    '1' => {
                             'Type' => 'SFP',
                             'Repair' => 'Check physical line.',
                             'Description' => 'Host downlink SFP Loss Of Signal.',
                             'Number' => 'host-sfp-los'
                           },
                    '13' => {
                              'Number' => 'exp-sfp-not-prst',
                              'Description' => 'Expansion shelf SFP is not detected.',
                              'Repair' => 'Check expansion-side SFP presence.',
                              'Type' => 'SFP'
                            },
                    '14' => {
                              'Repair' => 'Check expansion-side SFP module ID.',
                              'Type' => 'SFP',
                              'Number' => 'exp-sfp-inv-id',
                              'Description' => 'Expansion shelf SFP does not have valid Nokia ID.'
                            },
                    '3' => {
                             'Number' => 'host-sfp-not-prst',
                             'Description' => 'Host downlink SFP is not detected.',
                             'Repair' => 'Check Host-side SFP presence.',
                             'Type' => 'SFP'
                           }
                  },
          '144' => {
                     '3' => {
                              'Number' => 'ospf-neighbor-down',
                              'Description' => 'The alarm is raised when the OSPF Neighbor state is not FULL or 2way.  It is cleared when neighbor state is 2way or FULL (up). The alarm is also cleared when VPRN service or the OSPF protocol or the OSPF interface or the IP interface is shutdown or when the OSPF configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = Neighbor Index (non zero value in which the Virtual Index can not overlap between alarms; to be used as Index2 when manually clearing the alarm) Additional Info contains:  IPInterfaceName,NeighborRouterID   vRtrId,tmnxOspfNbrIfIndex,tmnxOspfNbrIfInstId  Note: May require MANUAL clearing.',
                              'Repair' => 'Check status of peer nodes, if belonging to same operator domain. Then do corrective actions on peer node. Change network topology if peer nodes can not be corrected. Check OSPF configurations to see if there is any mismatch (e.g. area type, id, link type, timer intervals,  )',
                              'Type' => 'IHUB OSPF'
                            },
                     '1' => {
                              'Number' => 'ospf-lsa-limit',
                              'Description' => 'The alarm is raised when the number of received external LSAs exceeds the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the overload timer expires, this timer is configured along with the Lsdb limit for external LSA\'s. The alarm is also cleared when the VPRN service or the OSPF protocol is shutdown or when the OSPF configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId',
                              'Repair' => 'Redimensioning of the network is required.',
                              'Type' => 'IHUB OSPF'
                            },
                     '5' => {
                              'Description' => 'The alarm is raised when the number of received external LSAs exceeds the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the overload timer expires, this timer is configured along with the Lsdb limit for external LSA\'s. The alarm is also cleared when the OSPFv3 protocol is shutdown or when the OSPFv3 configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId,tmnxOspfVersion',
                              'Number' => 'ospf3-lsa-limit',
                              'Type' => 'IHUB OSPF',
                              'Repair' => 'Redimensioning of the network is required.'
                            },
                     '2' => {
                              'Description' => 'The alarm is raised when the number of received external LSAs approaches 90% of the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the number of received external LSA\'s drops below 80% or when the VPRN service or the OSPF protocol is shutdown or when the OSPF configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId',
                              'Number' => 'ospf-lsa-mid-limit',
                              'Type' => 'IHUB OSPF',
                              'Repair' => 'Redimensioning of the network is required.'
                            },
                     '7' => {
                              'Number' => 'ospf3-neighbor-down',
                              'Description' => 'The alarm is raised when the OSPFv3 Neighbor state is not FULL or 2way.  It is cleared when neighbor state is 2way or FULL (up). The alarm is also cleared when the OSPFv3 protocol or the OSPFv3 interface or the IP interface is shutdown or when the OSPFv3 configuration is deleted. Otherwise it needs manual clearing by the operator. Index2 = Neighbor Index  (non zero value in which the Virtual Index can not overlap between alarms; to be used as Index2 when manually clearing the alarm) Additional Info contains:  IPInterfaceName,NeighborRouterID   vRtrId,tmnxOspfNbrIfIndex,tmnxOspfNbrIfInstId,tmnxOspfVersion     Note: May require MANUAL clearing.',
                              'Repair' => 'Check status of peer nodes, if belonging to same operator domain. Then do corrective actions on peer node. Change network topology if peer nodes can not be corrected. Check OSPFv3 configurations to see if there is any mismatch (e.g. area type, id, link type, timer intervals,  )',
                              'Type' => 'IHUB OSPF'
                            },
                     '8' => {
                              'Number' => 'ospf3-instance-down',
                              'Description' => 'The alarm is raised when the OSPFv3 protocol goes down. The alarm is cleared when the OSPF protocol is restarted or when the OSPFv3 configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId,tmnxOspfVersion',
                              'Repair' => 'Check OSPFv3 configuration.',
                              'Type' => 'IHUB OSPF'
                            },
                     '6' => {
                              'Description' => 'The alarm is raised when the number of received external LSAs approaches 90% of the configured number of allowed external LSAs (by default there is no limit). The alarm is cleared when the number of received external LSA\'s drops below 80% or when the  OSPFv3 protocol is shutdown or when the OSPFv3 configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId,tmnxOspfVersion',
                              'Number' => 'ospf3-lsa-mid-limit',
                              'Type' => 'IHUB OSPF',
                              'Repair' => 'Redimensioning of the network is required.'
                            },
                     '4' => {
                              'Repair' => 'Check OSPF configuration.',
                              'Type' => 'IHUB OSPF',
                              'Number' => 'ospf-instance-down',
                              'Description' => 'The alarm is raised when the OSPF protocol goes down, possible reason is IHUB learns more routes than the maximum amount that it can handle or a memory allocation failure occurred for any of the OSPF objects. The alarm is cleared when the OSPF protocol is restarted or when the VPRN service is shutdown or when the OSPF configuration is deleted. Index2 = 0 Additional Info contains:    vRtrId'
                            }
                   },
          '202' => {
                     '5' => {
                              'Repair' => 'Check MAID configuration. Check service configuration',
                              'Type' => 'CFM-IACM',
                              'Number' => 'cfm-defxconccm',
                              'Description' => 'This MA is receiving CCMs that could be from some other MA. Mismerge condition.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex'
                            },
                     '1' => {
                              'Description' => 'The last CCM received in this MA from some remote MEP contained the RDI bit.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndext,,dot1agCfmMepIfIndex',
                              'Number' => 'cfm-defrdiccm',
                              'Type' => 'CFM-IACM',
                              'Repair' => 'Check for MEPS in MA with the CCIEnabled flag.  Check operational status of links needed for the CCM transmission towards peer'
                            },
                     '3' => {
                              'Repair' => 'Check CCM misconfigurations (peer MEP list), device failures, link failures',
                              'Type' => 'CFM-IACM',
                              'Number' => 'cfm-defremoteccm',
                              'Description' => 'This MA is not receiving CCMs from some remote MEP in its configured list. Loss of continuity (LOC).  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex'
                            },
                     '2' => {
                              'Type' => 'CFM-IACM',
                              'Repair' => 'Check for failed bridge or aggregated ports in the remote MEPs in the MA',
                              'Description' => 'The last CCM received in this MA from some remote MEP indicated that the transmitting MEP s associated MAC is reporting an error status via the Port Status TLV or Interface Status TLV.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex.',
                              'Number' => 'cfm-defmacstatus'
                            },
                     '6' => {
                              'Description' => 'This MA is receiving AIS. Additional Info contains : dot1agCfmMdIndex, dot1agCfmMaIndex,,dot1agCfmMepIfIndex.',
                              'Number' => 'cfm-defais',
                              'Type' => 'CFM-IACM',
                              'Repair' => 'Remote MEP found in dot1agCfmMepDbTable, check device failures or physical links on that MEP.'
                            },
                     '4' => {
                              'Repair' => 'Check MA configuration: peer MEP list, MEPIDs, CCM transmission periods',
                              'Type' => 'CFM-IACM',
                              'Number' => 'cfm-deferrorccm',
                              'Description' => 'This MA is receiving invalid CCMs.  Additional Info contains: dot1agCfmMdIndex,dot1agCfmMaIndex,,dot1agCfmMepIfIndex'
                            }
                   },
          '192' => {
                     '1' => {
                              'Repair' => 'Generated due to successful login attempt via Management Access. Check for security measures.',
                              'Type' => 'MGMT Security Access',
                              'Number' => 'login-successful',
                              'Description' => 'A user attempted successful login via Management Access. The Session Number will have the range of 1  13 for CLI and 0...17 for TL1 Note: This alarm shall be cleared automatically, when the same user logsoff from the same user session.Additional Info contains:  Login/Logout Timestamp, OperatorName, Type.  Index2 = Management Type [upper 16 bits: CLI (0), TL1 (1)] + Session Number [lower 16 bits  Note: Management Type will have value 0 for CLI and value 1 for TL1.  It means the upper 16 bits will represent value  0  for CLI and value 1 for TL1. Note 2: this alarm is only supported on netwerk elements with IHUB-based NT\'s and 7363 MX netwerk elements!'
                            },
                     '2' => {
                              'Description' => 'Too many invalid attempts to login alarm via Management Access.The Session number Will have the range of  [100 65535],This alarm will be reported after a certain period of its previous occurrence.Note: This alarm shall be cleared manually.Additional Info contains:  Login Timestamp, OperatorName, Type, Session Number. Index2 = Session Number',
                              'Number' => 'login-failure',
                              'Type' => 'MGMT Security Access',
                              'Repair' => 'Generated due to too many invalid attempts to login via Management Access. Check for security measures.'
                            }
                   },
          '187' => {
                     '1' => {
                              'Number' => 'ont-mgc-mis',
                              'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned MGC (Media Gateway Controller).',
                              'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned MGC (Media Gateway Controller).  Possible reasons are:         1.  The interface is not supported by the ONT.         2.  LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the MGC since not supported.',
                              'Type' => 'ONT MGC'
                            },
                     '2' => {
                              'Type' => 'ONT MGC',
                              'Repair' => 'A condition meaning that the association with the MGC timed out. Possible solutions are: Check the MGC configuration at both the MGC and ONT (i.e., IP address, message ID) Verify MGC server configuration. Check network alarms.',
                              'Description' => 'MGC timeout - A condition meaning that the association with the MGC timed out.',
                              'Number' => 'ont-mgc-timeout'
                            }
                   },
          '181' => {
                     '8' => {
                              'Repair' => 'VCD config file error\\"" \\""Configuration file received has an error  Possible reasons are: XML file received but contains invalid data. Possible solutions are: Replace the XML file on the server. Correct contents of XML file.',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Number' => 'ont-vcd-cfg-file-err',
                              'Description' => 'VCD config file error - Configuration file received has an error'
                            },
                     '4' => {
                              'Description' => 'VCD config server validate  - Cannot validate configuration server',
                              'Number' => 'ont-vcd-cfg-vali-fail',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD config server validate  - Cannot validate configuration server Possible solutions are: Verify config server configuration. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.'
                            },
                     '2' => {
                              'Repair' => 'VCD config server reach\\"" \\""Cannot reach configuration server (the port cannot be reached, ICMP errors) Possible reasons are: Connectivity lost. Possible solutions are: Check network connectivity and configuration.  Check for network alarms. Perform PING to ONT. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Number' => 'ont-vcd-cfg-rech-fail',
                              'Description' => 'VCD config server reach - Cannot reach configuration server (the port cannot be reached, ICMP errors)'
                            },
                     '7' => {
                              'Description' => 'VCD config server fail - Failure response received from configuration server',
                              'Number' => 'ont-vcd-cfg-resp-err',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD config server fail\\"" \\""Failure response received from configuration server Possible reasons: File not found. Possible solutions are: Verify config server configuration. Check for presence of configuration file on server. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.'
                            },
                     '17' => {
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned VCD (VoIP Config Data). Possible reasons are:         1.  The service is not supported by the ONT.         2.  Setup problem. Possible solutions are to restart ONT or to deprovision the VCD since not supported.',
                               'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned VCD (VoIP Config Data).',
                               'Number' => 'ont-vcd-mis'
                             },
                     '9' => {
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD subscription name\\"" \\""Failed to resolve the subscription server name.  Possible reasons are: Domain name of subscription server not resolvable. Possible solutions are: Verify subscription server name. Check DNS server IP address.',
                              'Description' => 'VCD subscription name - Failed to resolve the subscription server name.',
                              'Number' => 'ont-vcd-sub-nm-fail'
                            },
                     '12' => {
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'VCD subscription validate\\"" \\""Cannot validate subscription server Possible solutions are: Verify subscription server configuration.',
                               'Description' => 'VCD subscription validate - Cannot validate subscription server',
                               'Number' => 'ont-vcd-sub-vali-fail'
                             },
                     '11' => {
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'VCD subscription connect\\"" \\""Cannot connect to subscription server (due to bad credentials or other fault after the port responded) Possible reasons are: Invalid user login and password. Possible solutions are: Verify subscription server configuration.',
                               'Description' => 'VCD subscription connect - Cannot connect to subscription server (due to bad credentials or other fault after the port responded)',
                               'Number' => 'ont-vcd-sub-conn-fail'
                             },
                     '14' => {
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'VCD subscription timeout  - Timeout waiting for response from subscription server Possible solutions are: Verify subscription server configuration. Check network alarms.',
                               'Description' => 'VCD subscription timeout  - Timeout waiting for response from subscription server',
                               'Number' => 'ont-vcd-sub-resp-tmout'
                             },
                     '10' => {
                               'Number' => 'ont-vcd-sub-rech-fail',
                               'Description' => 'VCD subscription reach - Cannot reach subscription server (the port cannot be reached, ICMP errors)',
                               'Repair' => 'VCD subscription reach\\"" \\""Cannot reach subscription server (the port cannot be reached, ICMP errors) Possible reasons are: Connectivity lost. Possible solutions are: Check network connectivity and configuration.  Check for network alarms. Perform PING to ONT.',
                               'Type' => 'ONT Services VoIP CONFIG'
                             },
                     '3' => {
                              'Repair' => 'VCD config server connect  - Cannot connect to configuration server (due to bad credentials or other fault after the port responded) Possible reasons are: Invalid user login and password. Possible solutions are: Verify config server configuration. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Number' => 'ont-vcd-cfg-conn-fail',
                              'Description' => 'VCD config server connect  - Cannot connect to configuration server (due to bad credentials or other fault after the port responded)'
                            },
                     '1' => {
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD config server name\\"" \\""Failed to resolve the configuration server name. Possible reasons are: Domain name of FTP server not resolvable. Possible solutions are: Verify config server name. Check DNS server IP address. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Description' => 'VCD config server name - Failed to resolve the configuration server name.',
                              'Number' => 'ont-vcd-cfg-nm-fail'
                            },
                     '13' => {
                               'Repair' => 'VCD subscription auth  - Cannot authenticate subscription session (eg missing credentials) Possible reasons are: Invalid user login and password. Possible solutions are: Verify subscription server configuration.',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Number' => 'ont-vcd-sub-auth-fail',
                               'Description' => 'VCD subscription auth  - Cannot authenticate subscription session (eg missing credentials)'
                             },
                     '6' => {
                              'Number' => 'ont-vcd-cfg-resp-tmout',
                              'Description' => 'VCD config server timeout  - Timeout waiting for response from configuration server',
                              'Repair' => 'VCD config server timeout  - Timeout waiting for response from configuration server Possible solutions are: Verify config server configuration. Check network alarms. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.',
                              'Type' => 'ONT Services VoIP CONFIG'
                            },
                     '16' => {
                               'Description' => 'VCD reboot request - A non-OMCI management interface has requested a reboot of the ONU. Note This alarm is used only to indicate the request and not to indicate that a reboot has actually taken place.',
                               'Number' => 'ont-vcd-reb-requ',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Repair' => 'VCD reboot request\\"" \\""A non-OMCI management interface has requested a reboot of the ONU. Note\\"" \\""This alarm is used only to indicate the request and not to indicate that a reboot has actually taken place. Possible solutions are: This alarm is for information only.'
                             },
                     '15' => {
                               'Repair' => 'VCD subscription fail\\"" \\""Failure response received from subscription server Possible solutions are: Verify subscription server configuration. Check network alarms.',
                               'Type' => 'ONT Services VoIP CONFIG',
                               'Number' => 'ont-vcd-sub-resp-err',
                               'Description' => 'VCD subscription fail - Failure response received from subscription server'
                             },
                     '5' => {
                              'Description' => 'VCD config server auth - Cannot authenticate configuration session (eg missing credentials)',
                              'Number' => 'ont-vcd-cfg-auth-fail',
                              'Type' => 'ONT Services VoIP CONFIG',
                              'Repair' => 'VCD config server auth\\"" \\""Cannot authenticate configuration session (eg missing credentials) Possible reasons are: Invalid user login and password. Possible solutions are: Verify config server configuration. Try FTP from a different network source, if not pass, check FTP server operation, configuration and credentials.'
                            }
                   },
          '67' => {
                    '28' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a subsequent document retrieval attempt must be successful. Check Voice Client configuration document.',
                              'Description' => 'VOIP client cannot use configuration document for VOIP profile because the configuration document is malformed.',
                              'Number' => 'ont-svc-voip-http-mal'
                            },
                    '26' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because all attempted retransmissions timed out.',
                              'Number' => 'ont-svc-voip-http-to'
                            },
                    '21' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a valid Notify must be received. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the subscription request was rejected by the configuration server.',
                              'Number' => 'ont-svc-voip-not-rej'
                            },
                    '29' => {
                              'Description' => 'iConfig subscription could not refreshed because of one of the following conditions: refresh subscribe could not be sent to the configuration server for VOIP profile because domain name could not be resolved; refresh subscribe could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration server; refresh subscribe could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed out; refresh subscribe could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server.',
                              'Number' => 'ont-svc-voip-subs-refr',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, any refresh must be received for subscription. Check network connectivity and configuration. Check Voice Client configuration.'
                            },
                    '18' => {
                              'Number' => 'ont-svc-voip-not-to',
                              'Description' => 'iConfig Notify response for a new subscription failed for VOIP profile because it was not received prior to timeout.',
                              'Repair' => 'To clear, any Notify must be received for Subscription. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP'
                            },
                    '4' => {
                             'Number' => 'ont-svc-voip-dhcp-fail',
                             'Description' => 'A condition meaning a PPPoE Session/PPP/IPCP failure occurred when configured for PPPoE mode. As a result, the Voice Client failed to obtain its required IP addresses from the server.',
                             'Repair' => 'The Voice DHCP Server can not be reached by the ONT Voice Client Software, or there is a problem with the Server. Check network connectivity and server configuration. Note: for FGU4.2, this alarm shall also include DHCP Option 90 Failure to authenticate.',
                             'Type' => 'ONT Services VoIP'
                           },
                    '8' => {
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.',
                             'Description' => 'Unable to obtain address from DHCP Server because all attempted retransmissions timed out. This is declared when supporting IPoE.',
                             'Number' => 'ont-svc-voip-dhcp-to'
                           },
                    '7' => {
                             'Number' => 'ont-svc-voip-icnf-http',
                             'Description' => 'A condition meaning that the VOIP Client iConfig HTTP redirect request failed.',
                             'Repair' => 'The provisioned voice client HTTP redirect failed. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check HTTP server configuration. 5. Verify configuration document data is correct. 6. Deprovision service if no longer required.',
                             'Type' => 'ONT Services VoIP'
                           },
                    '20' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a valid Notify must be received. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Description' => 'iConfig Notify response failed for VOIP profile because the Notify was malformed.',
                              'Number' => 'ont-svc-voip-not-mal'
                            },
                    '2' => {
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'A condition meaning that either the ONT or LT did not accept the configuration requests for the provisioned Voice Client service. Possible reasons are: 1. the service is not supported by the ONT or 2. LT configuration or setup problem. Possible solutions are to restart ONT, restart LT, or to deprovision the Voice Client service since not supported.',
                             'Description' => 'A condition meaning that either the LT or ONT did not accept the configuration requests for the provisioned Voice Client service.',
                             'Number' => 'ont-svc-voip-svc-mis'
                           },
                    '12' => {
                              'Repair' => '1. Domain name is resolved, or SIPPING address reconfigured to not use a Domain name.',
                              'Type' => 'ONT Services VoIP',
                              'Number' => 'ont-svc-voip-subs-dns',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because the domain name could not be resolved.'
                            },
                    '11' => {
                              'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Number' => 'ont-svc-voip-dhcp-leas',
                              'Description' => 'Unable to renew lease with DHCP Server because the server did not respond. (Note: Service is not lost when this occurs).'
                            },
                    '17' => {
                              'Number' => 'ont-svc-voip-subs-err',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because there was an error response from the configuration server.',
                              'Repair' => 'To clear, Subscription must be successful. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP'
                            },
                    '9' => {
                             'Description' => 'Unable to obtain address from DHCP Server because DHCP response was malformed.',
                             'Number' => 'ont-svc-voip-dhcp-mal',
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.'
                           },
                    '22' => {
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because the domain name could not be resolved.',
                              'Number' => 'ont-svc-voip-http-dns',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, domain name must be resolved or not used in a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.'
                            },
                    '13' => {
                              'Repair' => 'To clear, TCP socket must open successfully. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Number' => 'ont-svc-voip-subs-tcp',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TCP socket could not be opened.'
                            },
                    '1' => {
                             'Number' => 'ont-svc-voip-cnf-file',
                             'Description' => 'A condition meaning, voice configuration file error.',
                             'Repair' => 'The Voice provisioning file failed to be downloaded to the ONT. 1. Check connection to FTP server. 2. Check format of file. 3. Check (verify) the specified filename.',
                             'Type' => 'ONT Services VoIP'
                           },
                    '14' => {
                              'Repair' => 'To clear, TLS session must be established successfully. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Number' => 'ont-svc-voip-subs-tls',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because a TLS session could not be established.'
                            },
                    '27' => {
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because there was a failure response from the configuration server.',
                              'Number' => 'ont-svc-voip-http-err',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a subsequent document retrieval attempt must be successful. Check network connectivity and configuration. Check Voice Client configuration.'
                            },
                    '3' => {
                             'Number' => 'ont-svc-voip-gw-comm',
                             'Description' => 'A condition meaning the voice gateway is unreachable for this Voice Client. For FGU4.2, this alarm shall also include HTTP Digest Failure.',
                             'Repair' => 'The Voice Gateway can not be reached by the ONT Voice Client Software or there is a registration problem. Check network connectivity and configuration. Note: for FGU4.2, this alarm shall also include HTTP Digest Failure.',
                             'Type' => 'ONT Services VoIP'
                           },
                    '10' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'This alarm indicates misprovisioning, a network connectivity issue, or there is a problem with the Server. Check provisioning, network connectivity, and server configuration.',
                              'Description' => 'Unable to obtain address from DHCP Server because the DHCP server failed to issue the required parameters to support IP connectivity. This alarm will occur for the following failures: - DHCP server returned an error response, - addresses received conflict with ONT reserved addresses, - an expected address needed for Voice is not received. This includes voice gateway softswitch address (when expected), Default Gateway and IP Subnet mask. Missing FT server and DNS server addresses are not alarmed here.',
                              'Number' => 'ont-svc-voip-dhcp-noad'
                            },
                    '23' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, a TCP socket must be opened on a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TCP socket could be opened.',
                              'Number' => 'ont-svc-voip-http-tcp'
                            },
                    '16' => {
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because all attempted retransmissions timed out.',
                              'Number' => 'ont-svc-voip-subs-to',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, Subscription responses must be received. Check network connectivity and configuration. Check Voice Client configuration.'
                            },
                    '24' => {
                              'Repair' => 'To clear, a TLS session must be established on a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Number' => 'ont-svc-voip-http-tls',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because a TLS session could not be established.'
                            },
                    '6' => {
                             'Description' => 'A condition meaning that the VOIP Client iConfig NOTIFY request failed.',
                             'Number' => 'ont-svc-voip-icnf-ntfy',
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'The provisioned voice client NOTIFY request failed. This request is sent after the subscription SUBSCRIBE request. 1. Check network connectivity and configuration. 2. Check iConfig configuration. 3. Deprovision service if no longer required.'
                           },
                    '19' => {
                              'Description' => 'iConfig Notify response failed for a subscription refresh for VOIP profile because it was not received prior to timeout.',
                              'Number' => 'ont-svc-voip-notref-to',
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, any Notify must be received for Subscription. Check network connectivity and configuration. Check Voice Client configuration.'
                            },
                    '25' => {
                              'Number' => 'ont-svc-voip-http-auth',
                              'Description' => 'VOIP client cannot retrieve configuration document for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'Repair' => 'To clear, an authentication must be successful on a subsequent document retrieval attempt. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP'
                            },
                    '31' => {
                              'Number' => 'ont-svc-voip-icfg-err',
                              'Description' => 'iConfig VOIP service can not be provided because there was a configuration error that does not map to any specific iConfig VOIP service alarms.',
                              'Repair' => 'To clear, an iConfig configuration must complete successfully. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP'
                            },
                    '5' => {
                             'Type' => 'ONT Services VoIP',
                             'Repair' => 'The provisioned voice client cannot establish iConfig subscription. 1. Check network connectivity and configuration. 2. Verify domain name. 3. Verify security authentication credentials. 4. Check iConfig configuration. 5. Deprovision service if no longer required.',
                             'Description' => 'A condition meaning that the VOIP Client iConfig Subscription request failed.',
                             'Number' => 'ont-svc-voip-icnf-subs'
                           },
                    '15' => {
                              'Type' => 'ONT Services VoIP',
                              'Repair' => 'To clear, Subscription must be successful or a non-401/407 error response is received. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Description' => 'iConfig subscription could not be sent to the configuration server for VOIP profile because authentication failed between the ONT and the configuration server.',
                              'Number' => 'ont-svc-voip-subs-auth'
                            },
                    '30' => {
                              'Repair' => 'To clear, a valid Notify response for receive must be received for subscription. Check network connectivity and configuration. Check Voice Client configuration.',
                              'Type' => 'ONT Services VoIP',
                              'Number' => 'ont-svc-voip-not-refr',
                              'Description' => 'iConfig Notify response for refresh subscribe failed for VOIP profile because of one of the following conditions: iConfig Notify response for refresh subscribe failed for VOIP profile because the Notify was malformed or refresh subscription request was rejected by the configuration server.'
                            }
                  },
          '24' => {
                    '2' => {
                             'Description' => 'Ethernet Link Down alarm. Index2 = not used.',
                             'Number' => 'eth-link-down',
                             'Type' => 'EthIf',
                             'Repair' => 'Check the Ethernet link.'
                           }
                  },
          '176' => {
                     '1' => {
                              'Number' => 'pim-neighbor-down',
                              'Description' => 'The alarm is raised when: Hold timer expires Error in processing hello message   The alarm is cleared when: The PIM neighbour is re-established (correct hello message received) PIM interface is admin down PIM node is admin down Interface is removed  Manual Clearing must be foreseen.  Index2 = neighbor idx  Additional Info contains:  ItfName,NeighborIpAddress   vRtrId,vrtrIfIndex,vrtrPimNgIfNeighborAddressType,vrtrPimNgIfNeighborAddress',
                              'Repair' => 'Check status of peer nodes, if belonging to same operator domain. Then do corrective actions on peer node. Change network topology if peer nodes can not be corrected. Check PIM configurations to see if there is any mismatch',
                              'Type' => 'IHUB PIM'
                            },
                     '2' => {
                              'Repair' => 'Check the number of (S,G),(*,G) joins received from the network and user side. Consider creating at network side a join policy to restrict accepted joins. Consider to restrict the allowed groups from the user.  Increase the number of maximum routes, but take into account that replication resources are limited to 4K and shared with next L2 services: one per VPLS for flooding and one per (S,G)/(*,G) for VPLS/V-VPLS igmp snooping.',
                              'Type' => 'IHUB PIM',
                              'Number' => 'pim-max-mcroutes',
                              'Description' => 'The alarm is raised when: - the number of multicast routes for this virtual router has reached or exceeded the maximum configured number   The alarm is cleared when: - the number of multicast routes for this virtual router has dropped below the mid threshold - the number of multicast routes for this virtual router has dropped below the maximum ( no mid configured ) - PIM service is shutdown. Mid threshold when configured at CLI = Max Routes * Max Routes Threshold Percentage.  Mid threshold when using SNMP is set directly using vRtrMcastMidRouteThreshold.  After clearing, the alarm can only be regenerated after a time-out.  This time-out is 10 minutes (i.e. default value of vRtrRouteThresholdSoakTime). After the timeout, the alarm is raised immediately in case the condition to raise the alarm is met. Index2 = not applicable Additional Info contains: vRtrId'
                            }
                   },
          '194' => {
                     '12' => {
                               'Number' => 'ssp-missing',
                               'Description' => 'The SIP Service profile in the configured SSP to Service Gateway association is not found in the activated CDE file.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                               'Repair' => 'The alarm shall be cleared upon the occurrence of one of the following cases: - the configured SSP to SG association is removed (the system autonomously assigns the SSP with lowest SSP ID to the SG)  - a new CDE file is downloaded an activated that includes the configured SSP - the SSP to SG association is modified as to contain an SSP that is present in the activated CDE file.',
                               'Type' => 'SIP VSP(Voice Service Provider)'
                             },
                     '11' => {
                               'Repair' => 'The alarm inform the operator Deliberate Update behavior happened. If DU finished, the alarm will be reset automatically.',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Number' => 'du-trigger',
                               'Description' => 'ISAM-V/7363 found that Deliberate Update (SIP server level) happened.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3'
                             },
                     '9' => {
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Repair' => 'The alarm inform the operator Fail-Over behavior happened. If FO finished, the alarm will be reset automatically.',
                              'Description' => 'ISAM-V/7363 found that Fail Over (SIP server level) happened.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Number' => 'fo-trigger'
                            },
                     '13' => {
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Repair' => 'The number of different SG associated DNS pools is exceeding max 5. How to repair: - To unify the DNS pools across all Service Gateways - To remove the configured DNS pool that caused the alarm and replace by manual IP configuration.',
                               'Description' => 'The number of different SG associated DNS pools is exceeding max 5.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                               'Number' => 'dns-pool-exceed'
                             },
                     '10' => {
                               'Repair' => 'The alarm inform the operator Fial-Back behavior happened. If FB finished, the alarm will be reset automatically.',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Number' => 'fb-trigger',
                               'Description' => 'ISAM-V/7363 found that Fail Back (SIP server level) happened.      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3'
                             },
                     '14' => {
                               'Repair' => 'Primary server has broken down, please check. This alarm is cleared when the last termination fail back to normal SIP server.',
                               'Type' => 'SIP VSP(Voice Service Provider)',
                               'Number' => 'lsa-fo-trigger',
                               'Description' => 'SIP voice service degraded - fail over to LSA server. Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3.'
                             },
                     '3' => {
                              'Repair' => 'Check the configuration of DNS servers in ISAM-V',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Number' => 'no-dns-srv',
                              'Description' => 'No DNS servers are configured when send a SIP request which need DNS server      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3'
                            },
                     '6' => {
                              'Number' => 'reg-srv-unreach',
                              'Description' => 'ISAM-V found that no register servers are actually give reply to SIP register even though there are register servers configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Repair' => 'Check configuration of the register servers of ISAM-V and those allowed to SIP servers ISAM-V should connected',
                              'Type' => 'SIP VSP(Voice Service Provider)'
                            },
                     '4' => {
                              'Number' => 'none-srv',
                              'Description' => 'ISAM-V found that no SIP first hops are actually give reply to SIP request even though there are servers configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Repair' => 'Check the configuration of SIP servers in ISAM-V',
                              'Type' => 'SIP VSP(Voice Service Provider)'
                            },
                     '7' => {
                              'Repair' => 'Check configuration of the proxy servers of ISAM-V and those allowed to SIP servers ISAM-V should connected',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Number' => 'proxy-srv-unreach',
                              'Description' => 'ISAM-V found that no proxy servers are actually give reply to SIP request even though there are proxy servers configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3'
                            },
                     '2' => {
                              'Repair' => 'Check the configuration or connection of DNS servers in ISAM-V',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Number' => 'none-dns-srv',
                              'Description' => 'No dns server give reply though there is dns server configured      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3'
                            },
                     '5' => {
                              'Description' => 'No SIP first hops are configured when send SIP request      Additional Info contains: Service Gatewayname on which alarm occurred, such as: vsp3',
                              'Number' => 'no-srv',
                              'Type' => 'SIP VSP(Voice Service Provider)',
                              'Repair' => 'Check the configuration of SIP servers in ISAM-V'
                            }
                   },
          '226' => {
                     '7' => {
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'No repair necessary.',
                              'Description' => 'An ONT has been discovered on the Channel Pair (Index 2 = 1 to 128). But its LOID is already in use.This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number,SLID and LOID of the discovered ONT.',
                              'Number' => 'chpr-loid-conflict'
                            },
                     '2' => {
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'Check OLT laser',
                              'Description' => 'Transmitter Failure on OLT Port',
                              'Number' => 'chpr-tx-fail'
                            },
                     '4' => {
                              'Number' => 'chpr-prov-mismatch',
                              'Description' => 'Channel Pair failed to be provisioned.  Mismatch between Channel Pair Equipment and Channel Pair provisioning attributes;  Index2 not used',
                              'Repair' => 'Provisioned attributes failed to be provisioned for Channel Pair.  Reprovision the Channel Pair.',
                              'Type' => 'Channel Pair Miscellaneous'
                            },
                     '8' => {
                              'Number' => 'chpr-loid-pwd-err',
                              'Description' => 'An ONT has been discovered on the Channel Pair (Index 2 = 1 to 128). But its LOID Password is not correct.This Index 2 points to a SNMP table (bponPonDiscovOntTable) entry that contains the Serial Number,SLID and LOID of the discovered ONT.',
                              'Repair' => 'No repair necessary.',
                              'Type' => 'Channel Pair Miscellaneous'
                            },
                     '13' => {
                               'Repair' => 'This alarm indicates that there is at least one alien (non Channel Pair) ONU detected on the Channel Pair. Alien ONTs interrupt the ranging and re-ranging of other ONTs. Investigate the operating environment as soon as possible and disconnect these alien ONTs. The alarm clears when the alien ONT is disconnected and a next alien test does not detect an alien ONT anymore.',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Number' => 'chpr-alien-detect',
                               'Description' => 'An alien (non Channel Pair) ONT is detected on the Channel Pair. This alarm is used to notify the operator but doesn\'t affect the Channel Pair status. Index 2 not used.'
                             },
                     '1' => {
                              'Number' => 'chpr-com-fail',
                              'Description' => 'Channel Pair Communication Failure on OLT Port',
                              'Repair' => 'Restart the Channel Pair',
                              'Type' => 'Channel Pair Miscellaneous'
                            },
                     '10' => {
                               'Description' => 'This alarm indicates that their is a mismatch between the channel-pair provisioned SFP laser characteristics and actual SFP laser transceive that is plugge in. Only applicable for NG-Channel Pair2',
                               'Number' => 'chpr-sfp-mismatch',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'This alarm indicates that their is a mismatch between the channel-pair provisioned SFP laser characteristics and actual SFP laser transceive that is plugged in.  Either re-provision the channel-pair to match the SFP. Or plug in a new SFP that matches the provisioning, or do both.'
                             },
                     '14' => {
                               'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the high threshold. Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number, % is the percent).',
                               'Number' => 'chpr-deact-hightca',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'Check the reason that the ONUs under the channel pair are deactivated.'
                             },
                     '3' => {
                              'Repair' => 'No repair necessary\\"" \\""indication to operator that further provisioning should commence -\\"" \\""(Index 2 = 1 to 64)',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Number' => 'chpr-unprov-ont',
                              'Description' => 'New ONT Detected. An unprovisioned ONT has been discovered on the Channel Pair (Index 2 = 1 to 128) .  This Index 2 points to a SNMP table entry (bponPonDiscovOntTable) that contains the Serial Number, SLID, LOID and UsRate of the discovered ONT. Additional Info contains the values for Serial Number, SLID, LOID and UsRate of the discovered ONT e.g. SERNUM = ALCL00000001, SLID = SLIDabcd0001, LOID = admin1, USRATE = 10g.'
                            },
                     '11' => {
                               'Number' => 'chpr-rng-mismatch',
                               'Description' => 'Max ranging ONTs number configured on the Channel Pair is less than the actual number of connected ONT on Channel Pair.',
                               'Repair' => 'Configure max ranging onts number, connect more onts than this number in the Channel Pair, under this condition, will raise this alarm. 12 hours later the alarm will be cleared. If the operator clears the alarm manually by command, the alarm will be cleared. The alarm will be raised again if condition still exist.',
                               'Type' => 'Channel Pair Miscellaneous'
                             },
                     '12' => {
                               'Description' => 'A diagnostic test is currently active on the Channel Pair to discover alien (non Channel Pair) ONTs. Index 2 not used.',
                               'Number' => 'chpr-alien-test',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'An alien (non Channel Pair) ONT discovery test is currently active. Wait for the test to complete or abort/stop the test. Once the test ends, check for CPALIENDETECTED alarm.'
                             },
                     '9' => {
                              'Description' => 'This alarm indicates that due to \'rogue ONT testing\' an \'unranged ONT\' on the Channel Pair may have been DISABLED via OLT broadcast',
                              'Number' => 'chpr-stk-laser-dis',
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => undef
                            },
                     '5' => {
                              'Type' => 'Channel Pair Miscellaneous',
                              'Repair' => 'Check receive Channel Pair Fiber input at OLT.',
                              'Description' => 'Channel Pair Loss of Signal.  OLT is not receiving any upstream transmissions.',
                              'Number' => 'chpr-loss-sig'
                            },
                     '15' => {
                               'Description' => 'Deactivated ONU (refers to ONU that is admin up and oper status down) amount has crossed the low threshold. Additional info : percent/number mode, # and % of adminup ONU, # and % of active ONU, # and % of deactivated ONU, # and % of dying gasp ONU (# is the number, % is the percent).',
                               'Number' => 'chpr-deact-lowtca',
                               'Type' => 'Channel Pair Miscellaneous',
                               'Repair' => 'Check the reason that the ONUs under the channel pair are deactivated.'
                             },
                     '16' => {
                               'Number' => 'chpr-dp-integ',
                               'Description' => 'This alarm is raised when the number of ONTs associated with the channelpair, provisioned with SIP lines and having SIPREGTO alarm, has crossed the data path integrity threshold.',
                               'Repair' => 'Check the reason for SIP Registration Timeout alarms on POTS lines associated with this Channel-Pair.',
                               'Type' => 'Channel Pair Miscellaneous'
                             },
                     '6' => {
                              'Number' => 'chpr-diagnostic',
                              'Description' => 'A diagnostics is currently active on the Channel Pair looking for misbehaviing ONTs',
                              'Repair' => undef,
                              'Type' => 'Channel Pair Miscellaneous'
                            }
                   },
          '177' => {
                     '1' => {
                              'Repair' => 'Check admin status of all BGP components, e.g. interfaces, group and neighbor should be \'no shutdown.\' Check operational status of any interfaces needed for peer connections. If admin and operational states are up, then BGP config commands must be reviewed for misconfiguration, e.g. verify autonomous system ids of peers are correct. Check BGP prefix limit if memory resources are available.  If memory is not available, modify policies to reduce BGP route importation.',
                              'Type' => 'IHUB BGP NG',
                              'Number' => 'bgp-peer-down',
                              'Description' => 'The alarm is raised when the BGP peer has an operational state other than Up.  It is cleared when the operational state is Up or when the VPRN service is shutdown or when the BGP protocol or BGP group or BGP peer is shutdown. It applies to v4 as well as to v6. Index2 = BGP neighbor index (non zero value, unique across all alarms within this type): it identifies a BGP neighbor; the neighbor is an IPv4 or IPv6 Peer and is identified through additional info (tBgpPeerNgAddress in the tBgpPeerNgTable).  Additional Info contains: tBgpPeerNgAddress>  vRtrId,tBgpPeerNgAddressType'
                            },
                     '2' => {
                              'Repair' => 'Increase prefix limit if memory resources are available. If memory is not available, modify policies to reduce BGP route importation.',
                              'Type' => 'IHUB BGP NG',
                              'Number' => 'bgp-routes-mid-limit',
                              'Description' => 'The prefix limit is the maximum number of routes BGP can learn from a peer. The alarm is raised when 90% of the maximum allowed peer routes are learned. The alarm is cleared when the number of peer routes learned drop to or below 80% of the maximum allowed or when the VPRN service is shutdown or when the BGP protocol or the BGP group or BGP peer is shutdown. The alarm is also cleared when the maximum number of routes for this BGP peer is reached and BGP with peer goes down. It applies to v4 as well as to v6. Index2 = BGP neighbor index (non zero value, unique across all alarms within this type): it identifies a BGP neighbor; the neighbor is an IPv4 or IPv6 Peer and is identified through additional info (tBgpPeerNgAddress in the tBgpPeerNgTable).  Additional Info contains: tBgpPeerNgAddress>  vRtrId,tBgpPeerNgAddressType'
                            }
                   },
          '231' => {
                     '9' => {
                              'Description' => 'Temperature is higher than warn threshold.',
                              'Number' => 'sfu-sup2-temp-hwarn',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP temperature.'
                            },
                     '11' => {
                               'Repair' => 'Check and decrease ONT SFP voltage.',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Number' => 'sfu-sup2-volt-hwarn',
                               'Description' => 'Voltage is higher than warn threshold.'
                             },
                     '12' => {
                               'Repair' => 'Check and increase ONT SFP voltage.',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Number' => 'sfu-sup2-volt-lwarn',
                               'Description' => 'Voltage is lower than warn threshold.'
                             },
                     '10' => {
                               'Description' => 'Temperature is lower than warn threshold.',
                               'Number' => 'sfu-sup2-temp-lwarn',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP temperature.'
                             },
                     '14' => {
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Repair' => 'Check and increase ONT SFP bias.',
                               'Description' => 'Bias is lower than warn threshold.',
                               'Number' => 'sfu-sup2-bias-lwarn'
                             },
                     '3' => {
                              'Description' => 'Tx power is higher than high threshold.',
                              'Number' => 'sfu-sup2-tx-high',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Repair' => 'Check and decrease ONT SFP Tx power.'
                            },
                     '1' => {
                              'Number' => 'sfu-sup2-temp-low',
                              'Description' => 'Temperature is lower than low threshold.',
                              'Repair' => 'Check and increase ONT SFP temperature.',
                              'Type' => 'SFU ONT General Supplemental 2'
                            },
                     '13' => {
                               'Description' => 'Bias is higher than warn threshold.',
                               'Number' => 'sfu-sup2-bias-hwarn',
                               'Type' => 'SFU ONT General Supplemental 2',
                               'Repair' => 'Check and decrease ONT SFP bias.'
                             },
                     '6' => {
                              'Number' => 'sfu-sup2-rx-lwarn',
                              'Description' => 'Rx power is lower than warn threshold.',
                              'Repair' => 'Check and increase ONT SFP Rx power.',
                              'Type' => 'SFU ONT General Supplemental 2'
                            },
                     '4' => {
                              'Number' => 'sfu-sup2-bias-low',
                              'Description' => 'Bias is lower than lower threshold.',
                              'Repair' => 'Check and increase ONT SFP bias.',
                              'Type' => 'SFU ONT General Supplemental 2'
                            },
                     '8' => {
                              'Number' => 'sfu-sup2-tx-lwarn',
                              'Description' => 'Tx power is lower than warn threshold.',
                              'Repair' => 'Check and increase ONT SFP Tx power.',
                              'Type' => 'SFU ONT General Supplemental 2'
                            },
                     '2' => {
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Repair' => 'Check and increase ONT SFP voltage.',
                              'Description' => 'Voltage is lower than low threshold.',
                              'Number' => 'sfu-sup2-volt-low'
                            },
                     '7' => {
                              'Number' => 'sfu-sup2-tx-hwarn',
                              'Description' => 'Tx power is higher than warn threshold.',
                              'Repair' => 'Check and decrease ONT SFP Tx power.',
                              'Type' => 'SFU ONT General Supplemental 2'
                            },
                     '5' => {
                              'Repair' => 'Check and decrease ONT SFP Rx power.',
                              'Type' => 'SFU ONT General Supplemental 2',
                              'Number' => 'sfu-sup2-rx-hwarn',
                              'Description' => 'Rx power is higher than warn threshold.'
                            }
                   },
          '100' => {
                     '12' => {
                               'Description' => 'SIP invite failure, because of authenticate failure.',
                               'Number' => 'inv-auth',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check auth element.'
                             },
                     '11' => {
                               'Repair' => 'Check domain name.',
                               'Type' => 'SIP Termination',
                               'Number' => 'inv-domainname',
                               'Description' => 'SIP invite failure, because of resolve domain name failure.'
                             },
                     '9' => {
                              'Description' => 'SIP registration failure, because of message timeout.',
                              'Number' => 'reg-timeout',
                              'Type' => 'SIP Termination',
                              'Repair' => 'Check network.'
                            },
                     '17' => {
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check authenticate element.',
                               'Description' => 'SIP subscribe failure, because of authenticate failure.',
                               'Number' => 'subs-auth'
                             },
                     '13' => {
                               'Repair' => 'Check network.',
                               'Type' => 'SIP Termination',
                               'Number' => 'inv-timeout',
                               'Description' => 'SIP invite failure, because of message timeout.'
                             },
                     '1' => {
                              'Number' => 'unknown-sub',
                              'Description' => 'The SIP subscriber information configured in the SIP termination doesn\'t exist in the SIP application server.',
                              'Repair' => 'Check if the directory number, user name or uri of the SIP termination is valid.',
                              'Type' => 'SIP Termination'
                            },
                     '14' => {
                               'Description' => 'SIP invite failure, because of failure response from server.',
                               'Number' => 'inv-srvfailresp',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check SIP server.'
                             },
                     '3' => {
                              'Repair' => 'Check ambient temperature. Check operation of FANs. Check port.',
                              'Type' => 'SIP Termination',
                              'Number' => 'port-hightemp',
                              'Description' => 'Temperature threshold on the physical PSTN port exceeded, the port will be automatically shutdown.'
                            },
                     '10' => {
                               'Repair' => 'Check SIP server.',
                               'Type' => 'SIP Termination',
                               'Number' => 'reg-srvfailresp',
                               'Description' => 'SIP registration failure, because of failure response from server. Additional Info contains a SIP error response from the registrar server such as: 403 Forbidden.'
                             },
                     '16' => {
                               'Number' => 'subs-domainname',
                               'Description' => 'SIP subscribe failure, because of resolve domain name failure.',
                               'Repair' => 'Check domain name.',
                               'Type' => 'SIP Termination'
                             },
                     '6' => {
                              'Description' => 'The Jitter Buffer fill level threshold on this physical PSTN port exceed.',
                              'Number' => 'port-jbfltca',
                              'Type' => 'SIP Termination',
                              'Repair' => 'Check JB fill level of the port.'
                            },
                     '19' => {
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check network.',
                               'Description' => 'SIP subscribe initial failure, because of message timeout.',
                               'Number' => 'subs-inittimeout'
                             },
                     '15' => {
                               'Description' => 'SIP subscribe failure, because of failure response from server.',
                               'Number' => 'subs-srvfailresp',
                               'Type' => 'SIP Termination',
                               'Repair' => 'Check SIP server.'
                             },
                     '18' => {
                               'Repair' => 'Check network.',
                               'Type' => 'SIP Termination',
                               'Number' => 'subs-refreshfail',
                               'Description' => 'SIP subscribe refresh failure, because of message timeout.'
                             },
                     '8' => {
                              'Number' => 'reg-auth',
                              'Description' => 'SIP registration failure, because of authenticate failure.',
                              'Repair' => 'Check auth element.',
                              'Type' => 'SIP Termination'
                            },
                     '7' => {
                              'Number' => 'reg-domainname',
                              'Description' => 'SIP registration failure, because of resolve domain name failure.',
                              'Repair' => 'Check domain name.',
                              'Type' => 'SIP Termination'
                            },
                     '20' => {
                               'Number' => 'emergency-call',
                               'Description' => 'Emergency call is ongoing.',
                               'Repair' => 'When emergency call finish, it will be cleared.',
                               'Type' => 'SIP Termination'
                             },
                     '2' => {
                              'Number' => 'ground-key',
                              'Description' => 'The current threshold of the physical line of the port exceeded. The usual root causes are as following: the tip is connected to AC source. The ring is connected to the source of high voltage or AC.',
                              'Repair' => 'Check the cabling of the port.',
                              'Type' => 'SIP Termination'
                            }
                   },
          '165' => {
                     '26' => {
                               'Number' => 'soho-ploam-rog-disa',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions and is thought to be a ROGUE ONT. This is actually a defense alarm so that the ONT doesn t affect the entire PON.',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS. If alarm occurs again, then ONT must likely be physically repaired or swapped.',
                               'Type' => 'SOHO ONT PLOAM'
                             },
                     '28' => {
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => '1. Power Cycle the ONT unit 2. If problem persists after a power cycle of the ONT unit, re-program registration ID into ONT unit 3. If problem persists after registration ID re-programming, replace the ONT unit.',
                               'Description' => 'Loss of OMCI Channel due to persistent MIC failure',
                               'Number' => 'soho-ploam-looc'
                             },
                     '18' => {
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'Restore power to ONT.  Dying gasp indication is due to loss of power input to ONT',
                               'Description' => 'Received Dying Gasp indication from ONT.',
                               'Number' => 'soho-ploam-dying-gasp'
                             },
                     '21' => {
                               'Number' => 'soho-ploam-win-drift',
                               'Description' => 'Drift of Window.  (GPON only)',
                               'Repair' => 'Check quality of line from ONT if condition persists.  OLT received a transmission from the ONT at an unexpected place within the upstream virtual frame.',
                               'Type' => 'SOHO ONT PLOAM'
                             },
                     '4' => {
                              'Type' => 'SOHO ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.',
                              'Description' => 'Loss of GEM/ATM Channel Delineation of ONT',
                              'Number' => 'soho-ploam-loss-cd'
                            },
                     '2' => {
                              'Type' => 'SOHO ONT PLOAM',
                              'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                              'Description' => 'Loss of Acknowledge from ONT',
                              'Number' => 'soho-ploam-loss-ack'
                            },
                     '20' => {
                               'Description' => 'Loss of PLOAM for ONT.',
                               'Number' => 'soho-ploam-oam',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => '1. Check receive signal at ONT.   2. Reset ONT. 3. If Loss of PLOAM alarm persists, replace ONT.'
                             },
                     '7' => {
                              'Description' => 'Startup Failure in Ranging of ONT',
                              'Number' => 'soho-ploam-startup-fai',
                              'Type' => 'SOHO ONT PLOAM',
                              'Repair' => 'Re-range the ONT.'
                            },
                     '17' => {
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'Check quality of line from ONT.  Signal Fail BER exceeded.',
                               'Description' => 'Signal Fail BER threshold exceeded from ONT',
                               'Number' => 'soho-ploam-sig-fail'
                             },
                     '9' => {
                              'Description' => 'Signal Degrade BER threshold exceeded from ONT.',
                              'Number' => 'soho-ploam-sig-degrade',
                              'Type' => 'SOHO ONT PLOAM',
                              'Repair' => 'Check quality of line from ONT.  Signal Degrade BER exceeded.'
                            },
                     '12' => {
                               'Number' => 'soho-ploam-disabled',
                               'Description' => 'ONT has been autonomously disabled because of misbehaving transmissions.  This is actually a defense alarm so that the ONT doesn t affect the entire PON.  This is also declared for ROGUE ONT detection.',
                               'Repair' => 'Reset ONT by administratively putting it OOS and then IS.  If alarm occurs again, then ONT must likely be physically repaired or swapped.  Note: This can occur due to detection of a ROGUE ONT.',
                               'Type' => 'SOHO ONT PLOAM'
                             },
                     '27' => {
                               'Description' => 'ONT has been deactivated because its location on the PON has exceeded its  differential reach capability.',
                               'Number' => 'soho-ploam-diff-reach',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'ONT has been deactivated because its location on the PON has exceeded its differential reach capability.  Alarm clears when ONT is disconnected from PON.'
                             },
                     '13' => {
                               'Repair' => 'See if isolated for specific ONT (if not, likely a software error).',
                               'Type' => 'SOHO ONT PLOAM',
                               'Number' => 'soho-ploam-err-msg',
                               'Description' => 'Message Error Message from ONT'
                             },
                     '1' => {
                              'Type' => 'SOHO ONT PLOAM',
                              'Repair' => 'Check receive signal at ONT.',
                              'Description' => 'Loss of Signal at ONT (2nd highest priority for any type of ONT alarm, following INACT alarm).',
                              'Number' => 'soho-ploam-loss-sig'
                            },
                     '22' => {
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'Check receive signal at ONT.  The OLT transmission was received with errors at the ONT.',
                               'Description' => 'Remote Defect Indication from ONT.',
                               'Number' => 'soho-ploam-rdi'
                             },
                     '6' => {
                              'Number' => 'soho-ploam-phy-eqpt-er',
                              'Description' => 'Physical Equipment Error of ONT',
                              'Repair' => 'Perform loop back tests.',
                              'Type' => 'SOHO ONT PLOAM'
                            },
                     '19' => {
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => '1. Reset ONT. 2. Replace ONT if Deactivate failure persists.',
                               'Description' => 'Deactivate Failure of ONT.',
                               'Number' => 'soho-ploam-deact-fail'
                             },
                     '24' => {
                               'Description' => 'Loss of Key synchronization between OLT and ONT.  This key is used for the AES encryption algorithm between OLT and ONT.',
                               'Number' => 'soho-ploam-loss-ks',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => '1. Check connectivity between OLT and ONT resulting in loss of key exchange PLOAM message between OLT and ONT. 2. Reset ONT.  If condition persists, replace ONT.'
                             },
                     '15' => {
                               'Description' => 'ONT is Inactive (1st highest priority of any type of ONT alarm).',
                               'Number' => 'soho-ploam-inactive',
                               'Type' => 'SOHO ONT PLOAM',
                               'Repair' => 'ONT needs to be ranged (made active).'
                             },
                     '25' => {
                               'Repair' => 'ONT power up error. Extraneous power bursts have been detected for this ONT.  ONT Power Up Error alarm clears automatically within 15 minutes. If issue, either replace ONT, or disable feature via SET-NE-ALL to Normal Soak Mode',
                               'Type' => 'SOHO ONT PLOAM',
                               'Number' => 'soho-ploam-pwr-burst',
                               'Description' => 'ONT Power up error.  Extraneous power bursts have been detected for this ONT.'
                             }
                   },
          '175' => {
                     '1' => {
                              'Number' => 'vlanport-svc-mismatch',
                              'Description' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned VLAN port.  For GPON and XG-PON1 a Additional  Info contain bridgeportIfIndex,VlanId   For NG-PON2 a Additional info instead contains AID of ONT UNI and VlanId in decimal format (Channel Group, SubChannel Group, ONT#, ONT Slot #, ONT Port#, VlanId) e.g. 1,1,1,1,1,VlanI  NOTE: VlanId is the decimal equivalent of a 32 bit number whose construction is detailed in Appendix A.',
                              'Repair' => 'A condition meaning that the ONT did not accept the configuration requests for the provisioned VLAN port.  Possible reasons are:         1.  The service is not supported by the ONT.         2.  Setup problem. Possible solutions are to restart ONT or to deprovision the service since not supported',
                              'Type' => 'VLANPort'
                            }
                   },
          '227' => {
                     '21' => {
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'chpr-t-txbcdropfrmlo',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.'
                             },
                     '18' => {
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Number' => 'chpr-t-txmcdropfrmlo',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Low TCA setting.'
                             },
                     '20' => {
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Number' => 'chpr-t-txbcdropfrmmd',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded Medium TCA setting.'
                             },
                     '2' => {
                              'Number' => 'chpr-t-txmcutilmd',
                              'Description' => 'Downstream Multicast Utilization has exceeded Medium TCA setting.',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs'
                            },
                     '7' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Number' => 'chpr-t-rxtotutilhi',
                              'Description' => 'Upstream Total Utilization has exceeded High TCA setting.  a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '4' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Number' => 'chpr-t-txtotutilhi',
                              'Description' => 'Downstream Total Utilization has exceeded High TCA setting.  a Index2 = 2 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '8' => {
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Description' => 'Upstream Total Utilization has exceeded Medium TCA setting.  a Index2 = 2 (i.e. Receive a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'chpr-t-rxtotutilmd'
                            },
                     '3' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Number' => 'chpr-t-txmcutillo',
                              'Description' => 'Downstream Multicast Utilization has exceeded Low TCA setting.'
                            },
                     '14' => {
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'chpr-t-txucdropfrmmd'
                             },
                     '10' => {
                               'Description' => 'DBA Congestion Period has exceeded High TCA setting.',
                               'Number' => 'chpr-t-dbacongperiodhi',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.'
                             },
                     '1' => {
                              'Number' => 'chpr-t-txmcutilhi',
                              'Description' => 'Downstream Multicast Utilization has exceeded High TCA setting.',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs'
                            },
                     '22' => {
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'chpr-t-rxtotdropfrmhi'
                             },
                     '13' => {
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'chpr-t-txucdropfrmhi',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.'
                             },
                     '23' => {
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Medium TCA setting.',
                               'Number' => 'chpr-t-rxtotdropfrmmd',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.'
                             },
                     '9' => {
                              'Description' => 'Upstream Total Utilization has exceeded Low TCA setting a Index2 = 2 (i.e. Receive)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Number' => 'chpr-t-rxtotutillo',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.'
                            },
                     '17' => {
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Number' => 'chpr-t-txmcdropfrmmd',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded Medium TCA setting.'
                             },
                     '11' => {
                               'Description' => 'DBA Congestion Period has exceeded Medium TCA setting.',
                               'Number' => 'chpr-t-dbacongperiodmd',
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.'
                             },
                     '12' => {
                               'Number' => 'chpr-t-dbacongperiodlo',
                               'Description' => 'DBA Congestion Period has exceeded Low TCA setting.',
                               'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                               'Type' => 'Channel Pair BW Utilization TCAs'
                             },
                     '15' => {
                               'Number' => 'chpr-t-txucdropfrmlo',
                               'Description' => 'Tx Downstream Unicast Dropped Frames has exceeded Low TCA setting.',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs'
                             },
                     '5' => {
                              'Number' => 'chpr-t-txtotutilmd',
                              'Description' => 'Downstream Total Utilization has exceeded Medium TCA setting a Index2 = 2 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1',
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs'
                            },
                     '19' => {
                               'Number' => 'chpr-t-txbcdropfrmhi',
                               'Description' => 'Tx Downstream Broadcast Dropped Frames has exceeded High TCA setting.',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Type' => 'Channel Pair BW Utilization TCAs'
                             },
                     '6' => {
                              'Repair' => 'None.  Just a warning that traffic has exceeded a set bandwidth threshold.',
                              'Type' => 'Channel Pair BW Utilization TCAs',
                              'Number' => 'chpr-t-txtotutillo',
                              'Description' => 'Downstream Total Utilization has exceeded Low TCA setting a Index2 = 2 (i.e. Transmit)  a Additional Info contains last part of the ONT AID for the top ONT contributors (1st to 5th) followed by their corresponding utilizations (given as 1/100s of a percent, that is the range is 0-10000).  E.G. a 1,2,3,4,5,5000,3333,222,10,1'
                            },
                     '16' => {
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Tx Downstream Multicast Dropped Frames has exceeded High TCA setting.',
                               'Number' => 'chpr-t-txmcdropfrmhi'
                             },
                     '24' => {
                               'Type' => 'Channel Pair BW Utilization TCAs',
                               'Repair' => 'None. A warning. If situation unacceptable, determine why frames are being dropped.',
                               'Description' => 'Rx Upstream Total Dropped Frames has exceeded Low TCA setting.',
                               'Number' => 'chpr-t-rxtotdropfrmlo'
                             }
                   },
          '207' => {
                     '4' => {
                              'Repair' => '-',
                              'Type' => 'Bulk Sync',
                              'Number' => 'bsf-vbridge',
                              'Description' => 'The bulk synchronization for application VLAN Bridge Management failed'
                            },
                     '6' => {
                              'Description' => 'The bulk synchronization for application IGMP failed (applicable from 4.4.01 onwards)',
                              'Number' => 'bsf-igmp',
                              'Type' => 'Bulk Sync',
                              'Repair' => '-'
                            },
                     '5' => {
                              'Type' => 'Bulk Sync',
                              'Repair' => '-',
                              'Description' => 'The bulk synchronization for application QOS failed',
                              'Number' => 'bsf-qos'
                            },
                     '1' => {
                              'Number' => 'bsf-dhcpv4',
                              'Description' => 'The bulk synchronization for application DHCPv4 failed',
                              'Repair' => '-',
                              'Type' => 'Bulk Sync'
                            },
                     '7' => {
                              'Description' => 'The bulk synchronization for application LXFWD failed.',
                              'Number' => 'bsf-lxfwd',
                              'Type' => 'Bulk Sync',
                              'Repair' => '-'
                            },
                     '3' => {
                              'Repair' => '-',
                              'Type' => 'Bulk Sync',
                              'Number' => 'bsf-pon',
                              'Description' => 'The bulk synchronization for application PON failed'
                            },
                     '2' => {
                              'Type' => 'Bulk Sync',
                              'Repair' => '-',
                              'Description' => 'The bulk synchronization for application DHCPv6 failed',
                              'Number' => 'bsf-dhcpv6'
                            }
                   },
          '219' => {
                     '7' => {
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => 'A condition meaning no ONT software match found in ONT SW version control table.  Note: Only valid when either ENT-ONT PLANVER or DLVER is provisioned as AUTO.  Possible reasons for alarm are: 1. If PLANVER attribute on ONT is AUTO, check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table.  2. If DLVER attribute on ONT is AUTO ,  check ACTHWVER/PLANSWVAR for match of provisioned AUTOHWVER/AUTOSWVAR values in the ONT SW version control table. If no match exists in ONT SW version control table, either update PLANSWVAR and/or add a new entry to the ONT SW version control table in a manner that causes the AUTO setting to have a match.  Otherwise disable feature by changing PLANVER and DLVER to not be AUTO.',
                              'Description' => 'ONT Software version control error. Occurs when no ONT software match found in ONT SW version control table.  Note: Only valid when ENT-ONT PLANVER or DLVER is provisioned as  AUTO .',
                              'Number' => 'sfu-sup-swverctrl-err'
                            },
                     '2' => {
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Description' => 'Fan Failure at the ONT/ONU',
                              'Number' => 'sfu-sup-fan-failure'
                            },
                     '20' => {
                               'Number' => 'sfu-sup-tod-out-sync',
                               'Description' => 'ONU lost the TOD sync from OLT',
                               'Repair' => '-',
                               'Type' => 'SFU ONT General Supplemental'
                             },
                     '4' => {
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Description' => 'Services disabled to prevent ONT/ONU HW damage due to excessively high temperature.',
                              'Number' => 'sfu-sup-temp-shutoff'
                            },
                     '8' => {
                              'Repair' => 'Adjust the feeding of each configured port to fit the ONT output',
                              'Type' => 'SFU ONT General Supplemental',
                              'Number' => 'sfu-sup-poe-exceed-max',
                              'Description' => 'Configured PoE feeding exceed the maximum output power of ONU'
                            },
                     '21' => {
                               'Number' => 'sfu-sup-ont-tune-fail',
                               'Description' => 'ONT failed to tune to wavelength commanded by OLT.  Additional info contains 2 comma delineated decimal format AIDs of Target Channel Pair  AND  Parked Channel Pair (TargetRack, TargetShelf, TargetLTSlot, TargetChannelPair, ParkedRack, ParkedShelf, ParkedLTSlot, ParkedChannelPair) e.g.  1,1,1,1,2,2,2,2 . NOTE:  This alarm is only relevant for NG-PON2 (i.e. not GPON or XG-PON1)',
                               'Repair' => 'Check OLT and/or ONT to see why failed to tune.',
                               'Type' => 'SFU ONT General Supplemental'
                             },
                     '18' => {
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower WARNING limit.',
                               'Number' => 'sfu-sup-olt-rx-lo-warn',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,'
                             },
                     '25' => {
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check the ONT\'s optical transceiver.',
                               'Description' => 'ONT detects the malfunction of its optical transceiver.',
                               'Number' => 'sfu-opti-malfunc'
                             },
                     '5' => {
                              'Description' => 'Emergency Call active on ONT.',
                              'Number' => 'sfu-sup-emergency-call',
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => 'Indication that an emergency phone call is active.  Wait for the call to terminate. Note: During an emergency call, no upgrade or modification to the system should be performed which could cause call termination.'
                            },
                     '15' => {
                               'Repair' => 'Check ONT capability and whether support loop detection',
                               'Type' => 'SFU ONT General Supplemental',
                               'Number' => 'sfu-sup-ld-cfg-mism',
                               'Description' => 'ONT loop detection configuration mismatch'
                             },
                     '16' => {
                               'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit (Decrease the number of ONT or remove optical attenuator)',
                               'Number' => 'sfu-sup-olt-rx-low',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => '1,check optical attenuator or the line problem 2,check SFP module,'
                             },
                     '24' => {
                               'Description' => 'ONU is nearing its maximum ability to supply the known PoE demand of the attached PDs.',
                               'Number' => 'sfu-sup-poe-overload-yell',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check the Power of PDs under the ONT.'
                             },
                     '19' => {
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SFU ONT General Supplemental',
                               'Number' => 'sfu-sup-olt-rx-hi-warn',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper WARNING limit.'
                             },
                     '1' => {
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => '1. Ensure that planned ONT software version is physically present on the OLT.  2. Retry the download again.  3. Reload the ONT image on the OLT.  Call Nokia customer service.',
                              'Description' => 'Download of software to ONT has failed because the image file is missing or has an error.',
                              'Number' => 'sfu-sup-sw-file-error'
                            },
                     '22' => {
                               'Repair' => 'check HGU TR069 parameters to see why failed to be provisioned.',
                               'Type' => 'SFU ONT General Supplemental',
                               'Number' => 'sfu-tr069-parm-fail',
                               'Description' => 'ONT did not accept the configuration for HGU TR069 parameters.'
                             },
                     '13' => {
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check and decrease ONT SFP voltage',
                               'Description' => 'ONT SFP Voltage is higher than configured Alarm high threshold',
                               'Number' => 'sfu-sup-sfp-volt-high'
                             },
                     '10' => {
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check ONT capability and whether support this function or parameter',
                               'Description' => 'ONT RSSI configuration mismatch',
                               'Number' => 'sfu-sup-rssi-cfg-mism'
                             },
                     '14' => {
                               'Repair' => 'Check and decrease ONT SFP bias current',
                               'Type' => 'SFU ONT General Supplemental',
                               'Number' => 'sfu-sup-sfp-bias-high',
                               'Description' => 'ONT SFP Bias is higher than configured Alarm high threshold'
                             },
                     '3' => {
                              'Number' => 'sfu-sup-temp-high-warn',
                              'Description' => 'Abnormally high temperature at the ONT/ONU',
                              'Repair' => '1. Check Fan 2. Check Ambient Temperature',
                              'Type' => 'SFU ONT General Supplemental'
                            },
                     '23' => {
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'check whether multiple PTP Port Profiles are supported by ONT.',
                               'Description' => 'ONT did not accept the configuration of multiple PTP Port Profiles.',
                               'Number' => 'sfu-sup-tod-mismatch'
                             },
                     '11' => {
                               'Description' => 'ONT SFP Tx Power is lower than configured Alarm low threshold',
                               'Number' => 'sfu-sup-sfp-tx-low',
                               'Type' => 'SFU ONT General Supplemental',
                               'Repair' => 'Check and increase ONT Tx power'
                             },
                     '12' => {
                               'Number' => 'sfu-sup-sfp-temp-high',
                               'Description' => 'ONT SFP Temperature is higher than configured Alarm high threshold',
                               'Repair' => 'Check and decrease ONT SFP temperrature',
                               'Type' => 'SFU ONT General Supplemental'
                             },
                     '9' => {
                              'Description' => 'Download of voice xml file to ONT failed (For OMCI download method)',
                              'Number' => 'sfu-sup-cfg-dnld-fail',
                              'Type' => 'SFU ONT General Supplemental',
                              'Repair' => '1. Ensure the voice configuration file is physically present on the OLT. If not, ensure the voice configuration file is on the ftp server and the ftp server is available. 2. Ensure the OMCI between OLT and ONT is ok 3. Retry the download again.'
                            },
                     '17' => {
                               'Repair' => '1,check optical attenuator  or the line problem 2,check SFP module,',
                               'Type' => 'SFU ONT General Supplemental',
                               'Number' => 'sfu-sup-olt-rx-high',
                               'Description' => 'Receive power from ONT at OLT side is higher than the sensor sensitivity upper limit'
                             }
                   },
          '173' => {
                     '1' => {
                              'Description' => 'The alarm is raised when the operational state of an EPIPE service is down. The alarm is cleared when the service is shutdown. The alarm is cleared when the service becomes operational up.',
                              'Number' => 'epipe-instance-down',
                              'Type' => 'IHUB EPIPE',
                              'Repair' => 'Verify the status of the attached SAP and the SDPbinding. Verify that the remote peer has been correctly configured or is still up.'
                            }
                   },
          '2' => {
                   '1' => {
                            'Repair' => 'Check power supplies.',
                            'Type' => 'EquipHolder',
                            'Number' => 'rack-power',
                            'Description' => 'Power fuse broken.'
                          },
                   '3' => {
                            'Number' => 'rack-fan-unit2',
                            'Description' => 'Fan Unit 2 in rack failing. This alarm is raised when one or more fans in the fan tray failed or the fan tray is removed.',
                            'Repair' => 'Check fan.',
                            'Type' => 'EquipHolder'
                          },
                   '10' => {
                             'Description' => 'Shelf is planned, no shelf is detected, and no shelf has been detected since it is planned.',
                             'Number' => 'shelf-install-missing',
                             'Type' => 'EquipHolder',
                             'Repair' => 'Check presence of extension board. Check cabling of the extension chain.'
                           },
                   '9' => {
                            'Type' => 'EquipHolder',
                            'Repair' => 'In case of extension via the IQ bus: check presence of extension board. Check cabling of the extension chain. In case of extension/expansion via optical fibre and SFP: check presence of shelf-expander unit on Host shelf. Check cabling to expansion shelf. Check presence of slave expander card on expansion shelf. Check presence of lineboard on expansion shelf. Check presence of general facilities card on expansion shelf. Check fan on expansion shelf. Check power cable on expansion shelf.',
                            'Description' => 'Shelf is planned, no shelf is detected, but a shelf has been detected at least once since it is planned.',
                            'Number' => 'shelf-missing'
                          },
                   '7' => {
                            'Repair' => 'Check equipment. Check configuration.',
                            'Type' => 'EquipHolder',
                            'Number' => 'shelf-mismatch',
                            'Description' => 'Shelf detected, but its actual shelf-type is either unknown or it differs from the planned shelf-type.'
                          },
                   '20' => {
                             'Type' => 'EquipHolder',
                             'Repair' => 'Check power installation.',
                             'Description' => 'Externally provided power alarm. As a result, the shelf that raises the alarm will shut down in 15 minutes.',
                             'Number' => 'ac-power-fail'
                           },
                   '2' => {
                            'Type' => 'EquipHolder',
                            'Repair' => 'Check fan.',
                            'Description' => 'Fan Unit 1 in rack failing. This alarm is raised when one or more fans in the fan tray failed or the fan tray is removed.',
                            'Number' => 'rack-fan-unit1'
                          },
                   '15' => {
                             'Description' => 'Open cabinet door on NEP. Supported on ARAM-D prior to R3.0 (see HECustomizableAlarm 6). Also used for opening AUX on CDES-C of 7367 SX VP (ANSI).',
                             'Number' => 'door',
                             'Type' => 'EquipHolder',
                             'Repair' => 'Close the door.'
                           }
                 },
          '212' => {
                     '4' => {
                              'Number' => 'eth-cfm-deferrorccm',
                              'Description' => 'The alarm is raised when the system receives at least one invalid CCM from remote mep whose CCM Interval has not yet timed out.  The alarm is cleared  . When the defect condition no longer holds for an interval which equal to 3.5 times the remote MEP\'s last CCM interval. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Repair' => 'Check MA configuration: peer MEP list, MEPIDs, CCM interval etc to see if there is any mis-configuration or mis-match between MEP peers.',
                              'Type' => 'IHUB ETHCFM'
                            },
                     '5' => {
                              'Number' => 'eth-cfm-defxconccm',
                              'Description' => 'The alarm is raised when the system receives at least one CCM from either another MAID or a lower MD Level or unsupported MD format whose CCM Interval has not yet timed out.   The alarm is cleared  . When the defect condition no longer holds for an interval which equal to 3.5 times the remote MEP\'s last CCM interval. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Repair' => 'Check MAID configuration. Check service configuration.',
                              'Type' => 'IHUB ETHCFM'
                            },
                     '2' => {
                              'Description' => 'The alarm is raised when the last CCM received in this MA from some remote MEP indicated that the transmitting MEP\'s associated MAC is reporting an error status via the port status TLV or interface status TLV.    The alarm is cleared  . When a CCM frame is received from the   remote MEP with reporting problem is cleared. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Number' => 'eth-cfm-defmacstatus',
                              'Type' => 'IHUB ETHCFM',
                              'Repair' => 'Remote MEP found in dot1agCfmMepDbTable, check operational status of physical links on that MEP.'
                            },
                     '3' => {
                              'Description' => 'The alarm is raised when this MAC address is not receiving CCMs from some remote MEP in its configured list. Loss of continuity (LOC).  The alarm is cleared . When a valid CCM frame is received from the remote MEP. . When remote MEP is removed. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Number' => 'eth-cfm-defremoteccm',
                              'Type' => 'IHUB ETHCFM',
                              'Repair' => 'Restore CCM misconfigurations (peer MEP list), device failures, link failures. Check for admin status of the ccm from peer MEP.'
                            },
                     '1' => {
                              'Description' => 'The alarm is raised when the last CCM received in this MA from some remote MEP contains the RDI bit.    The alarm is cleared . When a CCM frame is received from a remote MEP with RDI bit clear. . When eth-cfm is shutdown on local MEP. . When low-priority-defect is configured as greater than this defect.  Index1=MEPID, Index2=Unique Identifier  Additional Info contains: Domain index, Association index.',
                              'Number' => 'eth-cfm-defrdiccm',
                              'Type' => 'IHUB ETHCFM',
                              'Repair' => 'Check for MEPS in MA the CCIEnabled flag.  Check operational status of links needed for the CCM transmission towards peer.'
                            }
                   },
          '229' => {
                     '1' => {
                              'Number' => 'olt-chpr-tc-err-frag',
                              'Description' => 'OLT Near End (Receive at OLT) Number of a Channel Pair unforwarded GEM Fragments due to Header Errors or Unavailable Resources Threshold Crossing Alert.',
                              'Repair' => '1. Check Receive Channel Pair signal at OLT. 2. Check Transmit Channel Pair signal at ONT. 3. Check ONT for ONT TC ERRFRAGS and isolate at ONT level if    ONT counts exist. 4. Reset LT 5. Replace associated LT at OLT if PM counts persist.',
                              'Type' => 'OLT CHANNEL PAIR TC TCA'
                            },
                     '2' => {
                              'Description' => 'TCA for OLT Channel Pair upstream BW during specified interval',
                              'Number' => 'olt-chpr-up-bw-tca',
                              'Type' => 'OLT CHANNEL PAIR TC TCA',
                              'Repair' => 'None. A warning. If situation unacceptable, determine why Upstream BW is high.'
                            },
                     '3' => {
                              'Type' => 'OLT CHANNEL PAIR TC TCA',
                              'Repair' => 'None. A warning. If situation unacceptable, determine why Downstream BW is high.',
                              'Description' => 'TCA for OLT Channel Pair downstream BW during specified interval',
                              'Number' => 'olt-chpr-down-bw-tca'
                            }
                   },
          '160' => {
                     '4' => {
                              'Type' => 'OLT ONT TCA',
                              'Repair' => 'Check the Rx power  from ONT at OLT side',
                              'Description' => 'recieve power from ONU at OLT sidel is too high. than warning thresholdIt happens when receive power is higher than the configured warning threshold for this ONT.',
                              'Number' => 'none'
                            },
                     '2' => {
                              'Repair' => 'Check why Rx power  from ONT at OLT side  is hign',
                              'Type' => 'OLT ONT TCA',
                              'Number' => 'none',
                              'Description' => 'Receive power from ONT at OLT side is lower than the sensor sensitivity lower limit. Index2 = ifType'
                            },
                     '1' => {
                              'Number' => 'none',
                              'Description' => 'Receive power from ONTat OLT side is high than the sensor sensitivity upper limit. Index2 = ifType',
                              'Repair' => 'Check why Rx power  from ONT at OLT side  is low',
                              'Type' => 'OLT ONT TCA'
                            }
                   }
        };
