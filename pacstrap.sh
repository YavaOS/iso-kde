#!/bin/sh
set -eu

if [ ! -d /pacman-sync ]; then
    exec /usr/bin/pacstrap "$@"
fi

# mkarchiso passes the installation root immediately after its option separator.
for arg do
    if [ "${root_follows:-}" = yes ]; then
        sync_dir=$arg/var/lib/pacman/sync
        mkdir -p -- "${sync_dir%/*}"
        ln -sT /pacman-sync "$sync_dir"
        trap 'rm -- "$sync_dir"' EXIT
        flock /pacman-sync /usr/bin/pacstrap "$@"
        exit
    fi
    if [ "$arg" = -- ]; then
        root_follows=yes
    fi
done

exec /usr/bin/pacstrap "$@"
