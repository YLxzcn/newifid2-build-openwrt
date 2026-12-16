#!/bin/bash

sed -i 's/192.168.1.1/192.168.2.2/g' package/base-files/files/bin/config_generate

mkdir -p files/etc/uci-defaults
cat << 'EOF' > files/etc/uci-defaults/99-custom-domain
uci add dhcp domain
uci set dhcp.@domain[-1].name='newifi.com'
uci set dhcp.@domain[-1].ip='192.168.2.2'
uci commit dhcp
exit 0
EOF
chmod +x files/etc/uci-defaults/99-custom-domain
