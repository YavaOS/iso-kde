#!/bin/sh
# Maintainer: Hamed Mahmoudkhani <ainyava+distro@gmail.com>
set -eu

temporary=$(mktemp -d /tmp/yavaos-iso.XXXXXX)
trap 'rm -rf -- "$temporary"' EXIT
sh /iso-common/prepare.sh /yavaos "$temporary/profile"
mkarchiso -v -r -w "$temporary/work" -o /output "$temporary/profile"
