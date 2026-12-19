FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    live-build \
    debootstrap \
    xorriso \
    isolinux \
    syslinux-common \
    grub-efi-amd64-bin \
    grub-pc-bin \
    mtools \
    dosfstools \
    ca-certificates \
    squashfs-tools \
    && rm -rf /var/lib/apt/lists/* \
    && mv /usr/bin/mksquashfs /usr/bin/mksquashfs.real \
    && printf "#!/bin/sh\nargs=\"\"\nwhile [ \$# -gt 0 ]; do\n  if [ \"\$1\" = \"-comp\" ]; then shift 2; continue; fi\n  args=\"\$args \\"\$1\\"\"\n  shift\ndone\neval exec /usr/bin/mksquashfs.real \$args -comp zstd -Xcompression-level 15\n" > /usr/bin/mksquashfs \
    && chmod +x /usr/bin/mksquashfs

WORKDIR /build
