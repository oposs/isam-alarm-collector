
ETC = isam-alarm-collector.cfg
EXTRA_DIST = isam-alarm-collector.cfg.dist
sysconf_DATA = $(ETC)

# A fresh clone or an unpacked tarball carries only the .dist file. The CI ran
# `cp etc/isam-alarm-collector.cfg.dist etc/isam-alarm-collector.cfg` by hand
# before every build, and t/basic.t fails without the file. An existing file
# is kept.
isam-alarm-collector.cfg:
	cp $(srcdir)/isam-alarm-collector.cfg.dist $@
