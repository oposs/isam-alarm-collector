#!/bin/sh
 
set -e
echo `cat VERSION` `date +"%Y-%m-%d %H:%M:%S %z"` `git config user.name` '<'`git config user.email`'>' >> CHANGES.new
echo >> CHANGES.new
echo ' -' >> CHANGES.new
echo >> CHANGES.new
cat CHANGES >> CHANGES.new && mv CHANGES.new CHANGES
$EDITOR CHANGES
export VERSION=$(cat VERSION)
rm -f config.status
./bootstrap
for x in 5.30.1; do
  test thirdparty/cpanfile-$x.snapshot -nt cpanfile && continue
  echo "Building dependencies for perl $x"  
  ./configure PERL=$PERLBREW_ROOT/perls/perl-$x/bin/perl
  cd thirdparty
  mv lib .lib-off
  make clean
  if [ -d .lib-$x ]; then
     mv .lib-$x lib
  fi
  make
  mv lib .lib-$x
  make clean
  mv .lib-off lib
  cd ..
done
./configure
make
make dist
scp *$VERSION.tar.gz* lcvm-nokia-adm:/tmp
ssh lcvm-nokia-adm "tar xf /tmp/*$VERSION.tar.gz; cd *$VERSION;./configure --prefix=/opt/isam-alarm-collector;make;sudo make install; sudo service isam-alarm-collector restart; sudo journalctl -f"
