#!/bin/bash
this_script_path="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

device=$(system_profiler SPUSBDataType 2>/dev/null \
  | grep -i "Product ID:" \
  | grep -oi "0xffff" | head -1)  

device=$(system_profiler SPUSBDataType 2>/dev/null \
  | awk '/Product ID:/{pid=$NF} /Vendor ID:/{vid=$NF} vid~/0xffff/{print substr(pid,length(pid)-1)}' \
  | head -1 | tr '[:upper:]' '[:lower:]')

script_name="${this_script_path}/scripts/${device}.sh"

is_connected=false
was_connected=false

if [ -f "/tmp/mem_conf" ]; then
  was_connected=true
else
  was_connected=false
fi

if [ -z "${device}" ]; then
  is_connected=false
else
  is_connected=true
fi

if [ "$is_connected" = true ]; then
  if [ "$was_connected" = false ]; then
    eval "$script_name"
    touch /tmp/mem_conf
  fi
else
  rm -f /tmp/mem_conf
fi
