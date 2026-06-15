#!/bin/bash

losetup -D loop10
losetup -P loop10 my-rocky10.img
mkdir -p efi

echo "***** Injecting EFI ..."
mount /dev/loop10p2 efi/
rm -rf efi/{EFI,alpine.efi}
cp -v alpine.efi efi
ls efi
umount efi

echo "***** Injecting cache ..."
#[ -f hello.tgz ] || docker save hello-world:latest | gzip > hello.tgz
mount /dev/loop10p3 cache/
#rm -f tgt/h*tgz
cp -v runner cache
ls cache
umount cache

