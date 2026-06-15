#!/bin/bash

BUILD='../build'

image-builder build qcow2 --distro="rocky-10.2" --blueprint=my-rocky10.toml

echo "Converting to RAW Image ..."
qemu-img convert rocky*/rocky*qcow2 $BUILD/my-rocky10.img
