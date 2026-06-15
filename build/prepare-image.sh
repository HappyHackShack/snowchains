#!/bin/bash

mkdir -p cache rocky

losetup -D loop10
sfdisk --part-uuid my-rocky10.img 2 "12345678-abcd-1234-abcd-0123456789ab"

losetup -P loop10 my-rocky10.img

mount /dev/loop10p3 cache/
mount /dev/loop10p4 rocky/

echo "***** Cleaning ..."
rm -rf ./rocky/boot/{grub2,loader}
rm -rf ./rocky/usr/share/{doc,man}/*
rm -rf ./rocky/usr/lib/firmware/{intel,nvidia}
rm -rf ./rocky/usr/lib/firmware/*wifi
rm -rf ./rocky/usr/lib/firmware/8E*
rm -rf ./rocky/usr/lib/firmware/{amdgpu,arm,matrox,radeon}
rm -rf ./rocky/usr/lib/firmware/iwl*
rm -rf ./rocky/usr/lib/firmware/myri*
rm -rf ./rocky/usr/lib/firmware/TAS*

### Inject dummy runner
cp runner.service ./rocky/etc/systemd/system
ln -s /etc/systemd/system/runner.service ./rocky/etc/systemd/system/multi-user.target.wants

### Mk-Squash
mksquashfs rocky* cache/rocky000.sfs

echo "The cache is now:"
ls cache
umount cache rocky
