#!/usr/bin/zsh
set -euo pipefail

cat <<EOL
w3m-control: GOTO https://en.wiktionary.org/w/index.php?search=${W3M_CURRENT_WORD}&fulltext=0&ns0=1
w3m-control: DELETE_PREVBUF
EOL
exit
