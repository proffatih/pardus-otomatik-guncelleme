#!/bin/sh
# Paketi derler: sh derle.sh
set -e
cd "$(dirname "$0")"
mkdir -p paket/usr/share/doc/pardus-otomatik-guncelleme
find paket -type d -exec chmod 755 {} +
find paket -type f -exec chmod 644 {} +
chmod 755 paket/DEBIAN/postinst
V=$(sed -n 's/^Version: //p' paket/DEBIAN/control)
dpkg-deb --root-owner-group --build paket "pardus-otomatik-guncelleme_${V}_all.deb"
