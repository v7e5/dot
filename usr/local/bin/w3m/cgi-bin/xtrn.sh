#!/usr/bin/zsh
set -euo pipefail

fw --new-tab "${W3M_CURRENT_LINK:-$W3M_URL}" 

cat <<EOL
w3m-control: BACK
w3m-control: DELETE_PREVBUF
EOL

exit
