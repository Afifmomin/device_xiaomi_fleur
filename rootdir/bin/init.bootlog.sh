#!/vendor/bin/sh
while true; do
  if [ -b /dev/block/sdc4 ]; then
    /vendor/bin/toybox_vendor dmesg | /vendor/bin/toybox_vendor dd of=/dev/block/sdc4 bs=4096 seek=5120 2>/dev/null
  elif [ -e /dev/block/by-name/expdb ]; then
    /vendor/bin/toybox_vendor dmesg | /vendor/bin/toybox_vendor dd of=/dev/block/by-name/expdb bs=4096 seek=5120 2>/dev/null
  fi
  /vendor/bin/toybox_vendor usleep 500000
done
