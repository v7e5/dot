#!/usr/bin/zsh
set -euo pipefail

rm -fv *.conf || :

ln -sfv /usr/share/fontconfig/conf.avail/66-noto-serif.conf .
ln -sfv /usr/share/fontconfig/conf.avail/48-spacing.conf .
ln -sfv /usr/share/fontconfig/conf.avail/46-noto-sans.conf .
ln -sfv /usr/share/fontconfig/conf.avail/46-noto-mono.conf .
ln -sfv /usr/share/fontconfig/conf.avail/66-noto-sans.conf .
ln -sfv /usr/share/fontconfig/conf.avail/75-yes-terminus.conf .
ln -sfv /usr/share/fontconfig/conf.avail/71-ubuntulegacy.conf .
ln -sfv /usr/share/fontconfig/conf.avail/10-hinting-slight.conf .
ln -sfv /usr/share/fontconfig/conf.avail/66-noto-mono.conf .
ln -sfv /usr/share/fontconfig/conf.avail/10-yes-antialias.conf .
ln -sfv /usr/share/fontconfig/conf.avail/46-noto-serif.conf .
ln -sfv /usr/share/fontconfig/conf.avail/11-lcdfilter-default.conf .
ln -sfv /usr/share/fontconfig/conf.avail/49-sansserif.conf .
