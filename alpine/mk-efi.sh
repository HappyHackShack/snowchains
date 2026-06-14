#!/bin/sh
set -e

YELLOW="\033[33m"
BR_YELLOW="\033[93m"
END="\033[0m"

ROOTFS_DEST=$(mktemp -d)
echo -e "${YELLOW}Building a an Alpine Disk in $ROOTFS_DEST$END"
BUILD='../build'
mkdir -p $BUILD
chown $USER $BUILD

# Stop mkinitfs from running during apk install.
mkdir -p "$ROOTFS_DEST/etc/mkinitfs"
echo "disable_trigger=yes" > "$ROOTFS_DEST/etc/mkinitfs/mkinitfs.conf"
echo 'features="base ext4 scsi ata"' >> "$ROOTFS_DEST/etc/mkinitfs/mkinitfs.conf"

export ALPINE_BRANCH=v3.24
export SCRIPT_CHROOT=yes
export FS_SKEL_DIR=overlay
export FS_SKEL_CHOWN=root:root
PACKAGES="$(cat packages)"
export PACKAGES
./alpine-make-rootfs "$ROOTFS_DEST" setup.sh


### And now make the initramfs
echo -e "${YELLOW}Tidy up and MAKE NEW initramfs ...${END}"
cd $BUILD
ABS_BLD=$PWD
cd $ROOTFS_DEST
cp ./boot/vmlinuz-lts $ABS_BLD
rm -rf ./boot ./lib/modules/*/kernel/sound ./lib/modules/*/kernel/drivers/gpu
find . | cpio -o -H newc | gzip > $ABS_BLD/initramfs-lts

### Then create the EFI
echo -e "${YELLOW}Finally, run UKIFY ...$END"
cd $ABS_BLD
ukify build --linux=vmlinuz-lts --initrd=initramfs-lts --output=alpine.efi --cmdline="kexec_load_disabled=0"
