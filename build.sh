#!/bin/sh
# Maintainer: Hamed Mahmoudkhani <ainyava+distro@gmail.com>
set -eu

work_dir=$(mktemp -d /tmp/yavalinux-iso.XXXXXX)/work
exec mkarchiso -v -r -w "$work_dir" -o /output /yavalinux
