#!/bin/bash
WIFI_IF="en1"
SSID="mrs_ctu_2"
PASSWORD="pssw"
networksetup -setairportnetwork "$WIFI_IF" "$SSID" "$PASSWORD"
sed -i 's/mrs_ctu.*"/mrs_ctu_2"/g' /etc/netplan/01-netcfg.yaml
netplan apply

