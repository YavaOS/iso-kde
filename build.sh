#!/bin/sh
# Maintainer: Hamed Mahmoudkhani <ainyava+distro@gmail.com>
set -eu

temporary=$(mktemp -d /tmp/yavalinux-iso.XXXXXX)
trap 'rm -rf -- "$temporary"' EXIT
sh /iso-common/prepare.sh /yavalinux "$temporary/profile"
mkarchiso -v -r -w "$temporary/work" -o /output "$temporary/profile"
