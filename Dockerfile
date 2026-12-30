FROM archlinux

WORKDIR /yavalinux

COPY mirrorlist /etc/pacman.d/mirrorlist

RUN pacman-key --init \
    && pacman-key --populate archlinux \
    && pacman -Syu --noconfirm archiso grub \
    && rm -f /var/cache/pacman/pkg/*

COPY build.sh /usr/local/bin/build-iso
CMD ["/usr/local/bin/build-iso"]
