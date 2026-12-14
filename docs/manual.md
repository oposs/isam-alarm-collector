---
title: ISAM-ALARM-COLLECTOR
section: 8
header: isam-alarm-collector manual
footer: isam-alarm-collector
date: 2026-11-14
---

# NAME

isam-alarm-collector - collect the alarms of ISAM GPON switches for Checkmk

# SYNOPSIS

**isam-alarm-collector.pl collect** [**--trapPort**=*port*] [**--listen**=*url*]

**isam-alarm-collector.pl gettable** [**--community**=*community*] *host* *table*

# CONFIGURATION

The program reads *etc/isam-alarm-collector.cfg* below its installation directory at start.
The file holds one Perl hash with these keys:

- `secrets`: List of strings for signing session cookies.
- `community`: SNMP community used for a device that has not sent a trap yet.
- `alarmFilter`: The alarms reported to Checkmk, as `{ <alarm type id> => [ <alarm number>, ... ], ... }`. Each listed alarm becomes one Checkmk service; an alarm that is not listed is not reported. An empty hash reports no alarm.

An example:

```perl
{
    secrets => ['change-me'],
    community => 'public',
    alarmFilter => { 1 => [1, 2] },
}
```

*make install* installs *etc/isam-alarm-collector.cfg.dist* and keeps an *etc/isam-alarm-collector.cfg* that is already installed. Where none is installed yet, it installs the one of the build tree, which the build copies from the *.dist* file when it is missing.

# DESCRIPTION

**isam-alarm-collector** sits between Nokia ISAM GPON switches and Checkmk.

The **collect** command receives SNMP traps from the switches.
On each trap it reads the alarm table and the active alarm table of the sending device over SNMP, with the community the trap carried.
It answers HTTP queries from the Checkmk special agent of the cmk-oposs_isam_alarm plugin.

A query for */<ip>* returns the alarm status of the device with that address, in the Checkmk agent format.
The output opens with the section header `<<<isam_alarm_status:sep(0)>>>` and holds one JSON line per alarm of `alarmFilter`.
An active alarm has status 2 and lists each occurrence, newest first; any other has status 0 and the text "No active alarms".
A query for a device the collector has not read yet reads it first, with the community of its last trap or with `community` from the configuration.
When reading fails, the answer is HTTP 500 with the reason in the status line, for example "Reading alarms from 192.0.2.21 failed: No response from remote host".
A query without an address gets HTTP 404.

The **gettable** command reads one table from *host* and prints it as a text table.
*table* is `asamActiveAlarmTable` or `asamAlarmTable`.

# OPTIONS

Options of **collect**:

- `--trapPort=<port>`: UDP port for SNMP traps. The default is 162.
- `--listen=<url>`: Address for Checkmk queries. The default is `http://*:6559`.

Options of **gettable**:

- `--community=<community>`: SNMP community for *host*. The default is `public`.

# FILES

- `etc/isam-alarm-collector.cfg`: The configuration, below the installation directory.
- `/var/tmp/isam-contacts.<uid>.json`: The community each device used in its last trap, kept across restarts.

# EXAMPLES

Start the collector on the default ports:

```console
isam-alarm-collector.pl collect
```

Print the active alarms of one switch:

```console
isam-alarm-collector.pl gettable --community=public 192.0.2.21 asamActiveAlarmTable
```

# AUTHORS

Tobias Oetiker <tobi@oetiker.ch>,
Claude (Anthropic).

# REPORTING BUGS

<https://github.com/oposs/isam-alarm-collector/issues>

# COPYRIGHT

Copyright (c) 2020 OETIKER+PARTNER AG.
Released under the MIT licence, see
<https://github.com/oposs/isam-alarm-collector/blob/main/LICENSE>.

# SEE ALSO

Project home: <https://github.com/oposs/isam-alarm-collector>
