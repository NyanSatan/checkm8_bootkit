#!/bin/bash

ARMV7_XCODE="/Volumes/Miscellaneous/Xcode-armv7/Xcode.app"

set -e

if [ ! -f .tag ]; then
    echo "no tag file!"
    exit -1
fi

TAG=$(cat .tag)

mkdir -p package

echo "Cleaning"
make clean

echo "Building for Mac OS X"
TAG=$TAG make mac

echo "Building for iPhone OS"
DEVELOPER_DIR=$ARMV7_XCODE WITH_ARMV7=1 TAG=$TAG make ios

echo "Packing"
tar -cvf package/$TAG.tar -C build checkm8_bootkit checkm8_bootkit_ios

echo "Done!"
