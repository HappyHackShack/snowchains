#!/bin/sh
set -e

### Let's use the openrc init process
ln -s /sbin/openrc-init /init

rc-update add devfs sysinit
rc-update add dmesg sysinit
rc-update add mdev sysinit

rc-update add modules boot
rc-update add sysctl boot
rc-update add bootmisc boot

rc-update add acpid default
rc-update add local default

#rc-update add hostname boot
#rc-update add mount-ro shutdown
#rc-update add killprocs shutdown
#rc-update add hwclock boot
#rc-update add networking boot
#rc-update add seedrng boot
#rc-update add syslog boot
#rc-update add klogd boot

### A Debug terminal
ln -s /etc/init.d/agetty /etc/init.d/agetty.tty5
rc-update add agetty.tty5 default

### USERS
chpasswd -e <<'EOF'
root:$6$vfx1hZY3xQBEJbQj$mr1Y9KsnMwkId0pN8yI1wt.jEs6t.W/EbBxSMNwl3T6bUYvL3lRPN2wCoeA2a0Nu9dEPKb9QMEcNadfiVJEO2.
EOF

adduser builder -D -s /bin/sh
chpasswd -e <<'EOF'
builder:$6$1TJQIgtYDW7ujndA$FPS4J5n34iSIgj7SVp6GDnZdtUftBQnU0f.5OYSA3NGOS9wTarKwfcCBieLxw9Zkw09qMKiv9sRr1axaLKvcZ1
EOF

### MODULES
# af_packet virtio_pci virtio_net tpm-crb tpm-tis

### FileSystems
echo "/dev/sda2   /mnt/efi    vfat   rw   0 0" >> /etc/fstab
echo "/dev/sda3   /mnt/cache  xfs    rw   0 0" >> /etc/fstab
echo "/dev/sda4   /mnt/rocky  xfs    rw   0 0" >> /etc/fstab

