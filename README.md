# br2base
Base project for br2external
```
sudo dd if=br_external/output/bbb/images/sdcard.img of=/dev/sdf bs=1M conv=fsync
```
from root directory:
```
source br_external/env_setup.sh
```
```
set_target raspberrypi3_ya_p1
```
```
m all

# справка
m help

# список целей
m list-defconfigs

# настроить конфигурацию сборки
m menuconfig

m savedefconfig

# пересобрать всё
m clean all
```
```
m linux-menuconfig
```
```
m linux-update-defconfig
```
make 2>&1 | tee build.log
make clean all 2>&1 | tee build.log

## work with SD-card
### windows side (powershel as admin)
usbipd list
usbipd bind --busid 1-1
usbipd attach --wsl --busid 1-1
### WSL side
lsblk
cat /proc/partitions
df -h

sudo dd if=/dev/zero of=/dev/sde bs=1M count=16
sudo cfdisk /dev/sde
sudo mkfs.vfat -a -F 32 -n boot /dev/sde1
sudo mkfs.ext4 -L rootfs -E nodiscard /dev/sde2

sudo mkdir /mnt/boot
sudo mkdir /mnt/rootfs
sudo mount /dev/sde1 /mnt/boot
sudo mount /dev/sde2 /mnt/rootfs
sudo rm -rf /mnt/rootfs/*
sudo rm -rf /mnt/boot/*

sudo cp -f br_external/output/bbb/images/MLO br_external/output/bbb/images/u-boot.img br_external/output/bbb/images/zImage br_external/output/bbb/images/am335x-boneblack.dtb /mnt/boot

sudo tar -C /mnt/rootfs/ -xf br_external/output/bbb/images/rootfs.tar

sudo mkdir /mnt/boot/extlinux
sudo cp -f extlinux.conf /mnt/boot/extlinux

sudo umount /mnt/boot
sudo umount /mnt/rootfs

usbipd detach --busid 1-1
usbipd unbind --busid 1-1




sudo mkfs.ext4 -m 0 /dev/sdc
sudo mkdir /media/ssd

turn on with pressed R2
env default -f -a
saveenv

after build
grep ">>>" build.log

Get-CimInstance -query "SELECT * from Win32_DiskDrive"
wsl --mount \\.\PHYSICALDRIVE1 --bares