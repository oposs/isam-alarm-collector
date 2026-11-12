IsamAlarmCollector
===========
Version: #VERSION#
Date: #DATE#

The IsamAlarmCollector helps to make alarms from the ISAM GPON switches
available in Checkmk.

It is a daemon which listens for traps and reads the alarms table from the
ISAM device. The Checkmk side is the
[cmk-oposs_isam_alarm](https://github.com/oposs/cmk-oposs_isam_alarm) plugin,
whose special agent fetches `{collector_url}/{host_ip}` from this daemon.

It comes complete with a classic "configure - make - install" setup.

Setup
-----
In your app source directory and start building.

```console
./configure --prefix=$HOME/opt/isam-alarm-collector
make
```

Configure will check if all requirements are met and give
hints on how to fix the situation if something is missing.

Any missing perl modules will be built.

Installation
------------

To install the application, just run

```console
make install
```

The bin/isam-alarm-collector.pl script has two commands: `gettable` to read the alarm tables of the ISAM device and `collect` to start collecting alarms to provide input to the Checkmk special agent.

```console
./isam-alarm-collector.pl gettable --community=x <host> asamActiveAlarmTable
```

```console
./isam-alarm-collector.pl collect --trapPort=162 --listen=http://*:6559
```

Both values shown are the defaults.

On the Checkmk site, install the
[cmk-oposs_isam_alarm](https://github.com/oposs/cmk-oposs_isam_alarm) MKP and
set the **Collector URL** in its rule to the address the collector listens on,
for example `http://collector.example.com:6559`.

Packaging
---------

Before releasing, make sure to update `CHANGES`, `VERSION` and run
`./bootstrap`.

You can also package the application as a tar.gz file. It uses carton to
install the dependent modules. To pin the module versions for a perl release,
for example 5.30, set the `PERL` environment variable to a perl 5.30
interpreter, delete any `PERL5LIB` environment variable, and run
`make clean && make`. This writes `thirdparty/cpanfile-5.30.snapshot`, which
goes into the tar ball; a build with that perl release installs the module
versions it lists. The repository ships snapshots for perl 5.26 and 5.30.

```console
make dist
```

Enjoy!

Tobias Oetiker <tobi@oetiker.ch>
