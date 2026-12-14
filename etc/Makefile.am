
ETC = isam-alarm-collector.cfg
EXTRA_DIST = $(ETC).dist
sysconf_DATA = $(ETC).dist

all-local: $(ETC)

# A fresh clone or an unpacked tarball carries only the .dist file. The CI ran
# `cp etc/isam-alarm-collector.cfg.dist etc/isam-alarm-collector.cfg` by hand
# before every build, and t/basic.t fails without the file. An existing file
# is kept.
$(ETC):
	cp $(srcdir)/$(ETC).dist $@

# The installed configuration belongs to the operator: install it only where
# none exists yet. The .dist file is always installed, to compare against.
install-data-local: $(ETC)
	$(MKDIR_P) '$(DESTDIR)$(sysconfdir)'
	test -f '$(DESTDIR)$(sysconfdir)/$(ETC)' || $(INSTALL_DATA) $(ETC) '$(DESTDIR)$(sysconfdir)/$(ETC)'
