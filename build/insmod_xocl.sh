#!/bin/bash

XRT_PATH=./Debug/opt/xilinx/xrt/bin

./build.sh -ccache -driver -dbg

echo -n "0000:d8:00.1" | sudo tee /sys/bus/pci/drivers/xocl/unbind
rmmod xocl

pushd /home/csl/yeop/XRT/build/Debug/usr/src/xrt-2.13.0/driver/xocl/userpf
make -j 4
insmod xocl.ko
popd

pushd /home/csl/heejae/huge_page_alloc
insmod huge_page_alloc.ko
popd

sudo $XRT_PATH/xbutil configure --host-mem disable --device d8:00.1
sudo $XRT_PATH/xbutil configure --host-mem enable --device d8:00.1 --size 8M

