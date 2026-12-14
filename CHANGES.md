# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
except that the first subsection is called `New` rather than `Added`. The release
workflow matches on `### New`; renaming it silently drops the section from the
release notes.

This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### New

### Changed

### Fixed

## 0.4.0 - 2026-12-14

### New

- Each release is published on GitHub with its source tarball
  `isam-alarm-collector-<version>.tar.gz`.
- The manual `docs/manual.md` describes the commands, their options, the keys
  of `etc/isam-alarm-collector.cfg` and the answers Checkmk gets. `make man`
  builds the man page `isam-alarm-collector(8)` from it.

### Changed

- On a fresh clone `make dist` and `make install` stopped with "No rule to
  make target 'isam-alarm-collector.cfg'". `make` now creates
  `etc/isam-alarm-collector.cfg` from `etc/isam-alarm-collector.cfg.dist` when
  it is missing and keeps an existing one; the source tarball carries only the
  `.dist` file.
- `make check` runs the tests; `make test` still does the same.
- The old Checkmk integration in `share/check_mk` (special agent, check,
  man page and WATO rule for the Python 2 Checkmk versions) is no longer
  shipped. Use the cmk-oposs_isam_alarm plugin for Checkmk 2.3 instead; it
  reads the same `{collector_url}/{host_ip}` address from the collector.

### Fixed

- The collector delivered no alarms: each Checkmk query hung until the
  special agent timed out, and each trap printed `Unhandled rejected
  promise: Can't locate object method "path" via package "File"`. The
  collector now stores the community a device used in its last trap.
- When the collector could not read a device over SNMP, Checkmk showed
  every alarm service of that device as OK with "No active alarms". The
  collector now answers such a query with HTTP 500 and the reason in the
  status line, for example `Reading alarms from 192.0.2.21 failed: No
  response from remote host`, so the special agent of the host fails
  visibly. Other errors during a query get the same answer, where before
  the request stayed open until the special agent timed out.
- The help text of `collect` gave `--listen=http://*:9983` and
  `--trapPort=3893`; the collector listens on port 6559 and receives traps
  on port 162 unless told otherwise. The help text and the README now name
  these defaults.
- The first line of an active alarm in the Checkmk output showed the time of
  an arbitrary occurrence of that alarm instead of the newest one.
- `make install` replaced an installed `etc/isam-alarm-collector.cfg` with the
  copy of the build tree, so local settings were lost on every upgrade. It now
  keeps an installed file and installs `isam-alarm-collector.cfg.dist` next to
  it.
- The comment on `alarmFilter` in `etc/isam-alarm-collector.cfg.dist` said the
  key lists the alarms to leave out. It lists the alarms to report; an empty
  `alarmFilter` reports nothing to Checkmk.
- A release changed the year in `COPYRIGHT` to the build year and dropped the
  first year. The file now reads `2020-<build year>`.
- `./bootstrap` warned that `AC_HELP_STRING` is obsolete.
- `make -j2` on a fresh clone stopped with "Can't open perl script
  .../thirdparty/carton/bin/carton". A parallel build now works.

## 0.3.6 - 2020-09-17
### New
- Fallback community support.

## 0.0.0 - 2020-06-23
### New
- Started the project.
