IsamAlarmCollector
==================

[![CI](https://github.com/oposs/isam-alarm-collector/actions/workflows/ci.yml/badge.svg)](https://github.com/oposs/isam-alarm-collector/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/oposs/isam-alarm-collector)](https://github.com/oposs/isam-alarm-collector/releases/latest)

The IsamAlarmCollector makes the alarms of Nokia ISAM GPON switches available
in Checkmk. It is a daemon that receives SNMP traps from the switches, reads
their alarm tables, and answers the queries of the special agent of the
[cmk-oposs_isam_alarm](https://github.com/oposs/cmk-oposs_isam_alarm) Checkmk
plugin.

The manual is in [docs/manual.md](docs/manual.md).

Install
-------

Download the source tarball of the
[latest release](https://github.com/oposs/isam-alarm-collector/releases/latest),
then build and install it:

```console
tar xf isam-alarm-collector-*.tar.gz
cd isam-alarm-collector-*/
./configure --prefix=/opt/isam-alarm-collector
make
make install
```

`configure` checks the requirements (Perl 5.22 or newer, a C compiler for the
Perl modules that need one, curl or wget, openssl, GNU make) and says what is
missing. `make` builds the Perl modules the program needs into `thirdparty/`.

Edit `/opt/isam-alarm-collector/etc/isam-alarm-collector.cfg`; the manual
describes its keys.

Usage
-----

`collect` starts the collector. It receives traps on port 162 and answers
Checkmk on port 6559 unless told otherwise:

```console
./bin/isam-alarm-collector.pl collect --trapPort=162 --listen=http://*:6559
```

`gettable` reads one alarm table of a switch:

```console
./bin/isam-alarm-collector.pl gettable --community=x <host> asamActiveAlarmTable
```

The Checkmk side is the cmk-oposs_isam_alarm plugin for Checkmk 2.3. It
queries `{collector_url}/{host_ip}`.

Development
-----------

```console
./bootstrap
./configure --prefix=$HOME/opt/isam-alarm-collector
make
make check
```

Releases are made with the "Create release PR" workflow on GitHub; add each
change to the `[Unreleased]` section of `CHANGES.md`.
