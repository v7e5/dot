#!/usr/bin/zsh
set -euo pipefail

echo 0 \
  > /sys/devices/platform/thinkpad_acpi/leds/platform::micmute/brightness \
  > /sys/devices/platform/thinkpad_acpi/leds/platform::mute/brightness \
  > /sys/devices/platform/thinkpad_acpi/leds/tpacpi::power/brightness \
  > /sys/devices/platform/thinkpad_acpi/leds/tpacpi::lid_logo_dot/brightness

exit
