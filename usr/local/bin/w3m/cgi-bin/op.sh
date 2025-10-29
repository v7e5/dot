#!/usr/bin/zsh
set -euo pipefail

cat <<EOL
w3m-control: GOTO $(xsel -b)
w3m-control: DELETE_PREVBUF
EOL
exit
