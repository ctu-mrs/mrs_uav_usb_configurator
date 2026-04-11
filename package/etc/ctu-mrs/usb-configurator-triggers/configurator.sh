#!/bin/bash
LOG="/tmp/usb-configurator.log"
exec >> "$LOG" 2>&1
echo "--- $(date) ---"

this_script_path="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

# Detect OS and use appropriate USB detection
if [[ "$(uname)" == "Darwin" ]]; then
  # macOS: use ioreg
  device=$(ioreg -p IOUSB -l \
    | awk '/idVendor/{vid=$NF} /idProduct/{pid=$NF} vid==65535{printf "%02x\n", (pid % 256)}' \
    | head -1)
else
  # Linux: original lsusb method
  device=$(lsusb | grep -o 'ffff:ff..' | grep -o '..$')
fi

echo "OS: $(uname), detected device: '$device'"

script_name="${this_script_path}/scripts/${device}.sh"
echo "Script to run: $script_name"

is_connected=false
was_connected=false

if [ -f "/tmp/mem_conf" ]; then
  was_connected=true
fi

if [ -z "${device}" ]; then
  is_connected=false
else
  is_connected=true
fi

echo "is_connected=$is_connected was_connected=$was_connected"

if [ "$is_connected" = true ]; then
  if [ "$was_connected" = false ]; then
    echo "Triggering: $script_name"
    bash "$script_name"
    touch /tmp/mem_conf
  fi
else
  rm -f /tmp/mem_conf
fi
