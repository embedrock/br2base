#!/bin/sh
touch ${TARGET_DIR}/etc/build-id
date >> ${TARGET_DIR}/etc/build-id
#touch output/target/etc/build-id
#date >> output/target/etc/build-id
#board/bootlin/beagleboneblack/rootfs-overlay/post-build.sh