
include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-kodexplorer
PKG_VERSION:=1.0
PKG_RELEASE:=1

LUCI_TITLE:=LuCI support for KodExplorer
LUCI_PKGARCH:=all

LUCI_DEPENDS:= \
	+nginx \
	+unzip \
	+zoneinfo-asia \
	+php8 \
	+php8-cgi \
	+php8-fpm \
	+php8-mod-curl \
	+php8-mod-dom \
	+php8-mod-exif \
	+php8-mod-fileinfo \
	+php8-mod-filter \
	+php8-mod-ftp \
	+php8-mod-gd \
	+php8-mod-gettext \
	+php8-mod-iconv \
	+php8-mod-intl \
	+php8-mod-ldap \
	+php8-mod-mbstring \
	+php8-mod-mysqli \
	+php8-mod-mysqlnd \
	+php8-mod-opcache \
	+php8-mod-openssl \
	+php8-mod-pdo \
	+php8-mod-pdo-mysql \
	+php8-mod-pdo-sqlite \
	+php8-mod-session \
	+php8-mod-simplexml \
	+php8-mod-sockets \
	+php8-mod-sqlite3 \
	+php8-mod-xml \
	+php8-mod-zip \
	+php8-pecl-imagick \
	+php8-pecl-redis
include $(TOPDIR)/feeds/luci/luci.mk

define Package/$(PKG_NAME)/install
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./root/etc/init.d/kodexplorer $(1)/etc/init.d/kodexplorer

	$(INSTALL_DIR) $(1)/etc/uci-defaults
	$(INSTALL_BIN) ./root/etc/uci-defaults/luci-kodexplorer $(1)/etc/uci-defaults/luci-kodexplorer
endef

# call BuildPackage - OpenWrt buildroot signature
