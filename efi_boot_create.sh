#!/usr/bin/zsh
set -euo pipefail

l='ArcH'

xxx() {
  local k='initrd=\amd-ucode.img initrd=\initramfs-linux-lts.img root=UUID=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx rw'

  k=${k}' quiet'
  k=${k}' loglevel=0'
  k=${k}' consoleblank=0'
  k=${k}' bgrt_disable'
  k=${k}' nowatchdog'
  k=${k}' nmi_watchdog=0'
  k=${k}' mitigations=off'
  k=${k}' ipv6.disable=1'
  k=${k}' drm.edid_firmware=eDP-1:edid/edid.bin'
  k=${k}' video=eDP-1:e'
  k=${k}' radeon.si_support=0'
  k=${k}' amdgpu.si_support=1'
  k=${k}' amdgpu.abmlevel=0'
  k=${k}' radeon.cik_support=0'
  k=${k}' amdgpu.cik_support=1'
  k=${k}' amdgpu.backlight=0'
  k=${k}' thinkpad_acpi.experimental=1'
  k=${k}' thinkpad_acpi.fan_control=1'

  k=${k}' modprobe.blacklist=radeon,pcspkr,joydev,mousedev,mac_hid,iTCO_wdt,iTCO_vendor_support'
  k=${k}',btrtl,btmtk,btintel,btbcm,btusb,bluetooth,sp5100_tco'
  k=${k}',aesni_intel,crc32c_intel,ghash_clmulni_intel,intel_rapl_common,intel_rapl_msr,snd_intel_dspcfg,snd_intel_sdw_acpi'

  efibootmgr \
    --disk /dev/nvme0n1 \
    --part 1 \
    --create \
    --label ${l} \
    --loader /vmlinuz-linux-lts \
    --unicode ${k} \
    --verbose
}

_k=(${(ok)functions:#_*})
_v=(${(oM)_k#[a-z]*})
typeset -A _o
_o=(${_v:^_k})

eval 'zparseopts -D -E -F -a _a '${_v}

[[ ${#_a} -eq 0  ]] && \
  paste -d ' ' <(print -l '\-'${(j:\n-:)_v}) <(print -l ${_k}) && exit

_a=('$_o['${^_a#-}']')
eval ${(F)_a}
exit
