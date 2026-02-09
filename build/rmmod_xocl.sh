echo -n "0000:d8:00.1" | sudo tee /sys/bus/pci/drivers/xocl/unbind
rmmod xocl
