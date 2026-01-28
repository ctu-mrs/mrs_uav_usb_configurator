#!/bin/bash
WIFI_IF="en1"
SSID="mrs_ctu_8"
PASSWORD="pssw"
networksetup -setairportnetwork "$WIFI_IF" "$SSID" "$PASSWORD"
