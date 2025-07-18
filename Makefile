url_buildroot = https://buildroot.org/downloads/buildroot-2018.02.tar.gz
archive_buildroot = buildroot.tar.gz
system_image = stm32f769i-disco_system.uImage
dir_download = downloads
dir_configs = configs
dir_buildroot = buildroot
dir_br_external = br_external

#bootstrap:
#	mkdir -p $(dir_download)
#	mkdir -p $(dir_buildroot)
#	wget -O $(dir_download)/$(archive_buildroot) $(url_buildroot)
#	tar zxvf $(dir_download)/$(archive_buildroot) -C $(dir_buildroot) --strip-components=1
#	cp $(dir_configs)/buildroot $(dir_buildroot)/.config

#build:
#	make -j10 -C $(dir_buildroot)

flash4:
	cd $(dir_br_external)/output/f4/build/host-openocd-0.12.0/tcl && ../../../host/usr/bin/openocd \
	-f board/stm32f429discovery.cfg \
	-c "init" \
	-c "reset init" \
	-c "flash probe 0" \
	-c "flash info 0" \
	-c "flash write_image erase ../../../images/stm32f429i-disco.bin 0x08000000" \
	-c "flash write_image erase ../../../images/stm32f429-disco.dtb 0x08004000" \
	-c "flash write_image erase ../../../images/xipImage 0x0800C000" \
	-c "reset run" -c shutdown

flash7:
	cd $(dir_br_external)/output/f4/build/host-openocd-0.12.0/tcl && ../../../host/usr/bin/openocd \
		-f board/stm32f7discovery.cfg \
		-c "program ../../../images/u-boot-spl.bin 0x08000000" \
		-c "program ../../../images/u-boot.bin 0x08008000" \
		-c "reset run" -c shutdown


clean:
	rm -rf $(dir_buildroot) $(dir_download)
