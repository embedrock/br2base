NINVADERS_VERSION = v0.1.1
NINVADERS_SITE = $(call github,EvgeniyGA,ninvaders,$(NINVADERS_VERSION))
NINVADERS_CFLAGS = $(TARGET_CFLAGS) -fcommon

define NINVADERS_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D) CFLAGS="$(NINVADERS_CFLAGS)"
endef

define NINVADERS_INSTALL_TARGET_CMDS
	$(INSTALL) -m 0755 -D $(@D)/nInvaders $(TARGET_DIR)/usr/bin/nInvaders
endef

$(eval $(generic-package))


