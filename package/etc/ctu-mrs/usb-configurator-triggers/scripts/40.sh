#!/bin/bash
WIFI_IF="en1"
SSID="mrs_ctu_7"
PASSWORD="pssw"
networksetup -setairportnetwork "$WIFI_IF" "$SSID" "$PASSWORD"
