# br2base
Base project for br2external

from root directory:
```
source br_external/env_setup.sh
```
```
set_target bbb
```
```
make 2>&1 | tee build.log
```
or:
```
make clean all 2>&1 | tee build.log
```
other useful commands:
```
m linux-dirclean
m all
m help
m list-defconfigs
m menuconfig
m savedefconfig
m clean all
m linux-dirclean
m linux-menuconfig
m linux-update-defconfig
m ninvaders-dirclean
```
## work with SD-card
### windows side (powershel as admin)
```
usbipd list
usbipd bind --busid 1-1
usbipd attach --wsl --busid 1-1
usbipd detach --busid 1-1
usbipd unbind --busid 1-1
```
### WSL side
```
sudo dd if=br_external/output/bbb/images/sdcard.img of=/dev/sdf bs=1M conv=fsync
```
to check /dev/sXX:
```
lsblk

```



