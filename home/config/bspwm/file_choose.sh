#!/usr/bin/zsh
set -euo pipefail

[[ ! -z $(xprop -id ${1} | rg -w GtkFileChooserDialog) ]] \
  && echo ' state=floating rectangle=640x360+640+360'

exit
