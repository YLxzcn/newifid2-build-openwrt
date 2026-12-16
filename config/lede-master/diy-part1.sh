#!/bin/bash
P1="https"
P2="github.com"
U1="Openwrt-Passwall"
echo "src-git passwall_packages ${P1}://${P2}/${U1}/openwrt-passwall-packages.git;main" >> "feeds.conf.default"
echo "src-git passwall ${P1}://${P2}/${U1}/openwrt-passwall.git;main" >> "feeds.conf.default"
