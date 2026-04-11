#!/bin/bash
LOG="/tmp/usb-configurator.log"
exec >> "$LOG" 2>&1
echo "--- $(date) ---"

this_script_path="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

if [[ "$(uname)" == "Darwin" ]]; then
  device=$(ioreg -p IOUSB -l \
    | grep -A40 'UAV' \
    | awk '/idProduct"/{printf "%02x\n", ($NF % 256); exit}')
else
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
