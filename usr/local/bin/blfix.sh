#!/usr/bin/zsh
set -euo pipefail

echo $(</sys/class/backlight/amdgpu_bl1/brightness) > \
  /var/lib/systemd/backlight/pci-0000:04:00.0:backlight:amdgpu_bl1
