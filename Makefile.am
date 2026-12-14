#  Copyright (C) 2020 Tobias Oetiker

AUTOMAKE_OPTIONS =  foreign

SUBDIRS = bin lib thirdparty etc 

# PUB := $(shell find -L public -type d \( -name ".??*" -o -name transpiled \) -prune -o -not -name "*db.json" -a -not -name "*.map" -a -not -name "*~" -a -not -name transpiled -a -not -name "*.tmp"  -a -type f -print )
TEMPL := $(shell test -d templates && find -L templates -type f -name "*.ep")
SHARE := $(shell test -d share && find -L share -type d -name ".??*" -prune -o -not -name ".*" -a -not -name "*~" -a -not -name "*.tmp"  -a -type f -print)

PERLTESTS := $(shell find -L t -name "*.t")
PM := $(shell find -L lib -name "*.pm")

VENDOR_CACHE := $(shell find -L vendor -type f)

EXTRA_DIST = VERSION cpanfile COPYRIGHT LICENSE CHANGES.md AUTHORS bootstrap docs/manual.md build/man.mk build/man-deflist.lua $(PUB) $(wildcard t/*.t) $(BIN) $(POD) $(TEMPL) $(PERLTESTS) $(SHARE) $(VENDOR_CACHE)

YEAR := $(shell date +%Y)
DATE := $(shell date +%Y-%m-%d)

datadir = $(prefix)
nobase_data_DATA = $(PUB) $(TEMPL) $(SHARE)

COPYRIGHT: VERSION
	$(PERL) -i -p -e 's/(#VERSION#|\d+\.\d+\.\d+[^.\s]*)/$(PACKAGE_VERSION)/g;s/(#YEAR#|(?<=20[1-9]\d-)20[1-9]\d)/$(YEAR)/g;s/(#DATE#|20[1-9]\d-[01]\d-[0-3]\d)/$(DATE)/g;' $@

check-local:
	prove -w

test: check

MAN_NAME = isam-alarm-collector
include $(top_srcdir)/build/man.mk
