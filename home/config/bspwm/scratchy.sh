#!/usr/bin/zsh
set -euo pipefail

id=$(bspc query -N -n any.floating.sticky || :)

typeset -A aa

aa=(
  [1422:277:498:803]=1422:794:498:286
  [1422:794:498:286]=1422:1068:498:12
  [1422:1068:498:12]=1920:1068:0:12
  [1920:1068:0:12]=1422:277:498:803
)

xxx() {
  typeset -A d
  d=($(bspc query -T -n any.floating.sticky \
      | jq -r '.client.floatingRectangle
          | to_entries
          | map("\(.key) \(.value|tostring)")
          | join(" ")'))

  local a=(${(s/:/)${aa[$d[width]:$d[height]:$d[x]:$d[y]]}})

  xdo resize -w $a[1] -h $a[2] -- $id
  xdo move -x $a[3] -y $a[4] -- $id

  exit
}

typeset -A opts
for k in ${(k)functions}; do
  opts+=(["$k[1]"]=$k)
done

while getopts ${(j::k)opts} opt ${@}; do
  $opts[$opt] ${@}
done
shift $((OPTIND -1))

if [[ -z $id ]]; then
  zutty -name scratchy -e zsh -c 'tmux new -As0'
  exit;
fi

if [[ ! -z $(bspc query -N -n .floating.sticky.focused) ]]; then
  bspc node any.floating.sticky.focused -g hidden=on
  exit;
fi

if [[ -z $(bspc query -N -n .floating.sticky.!hidden) ]]; then
  bspc node any.floating.sticky.hidden -g hidden=off
fi

bspc node -f any.floating.sticky.!hidden

exit


                              1920
       _____________________________________________________________
      |                        |                                    |
      |                        |                                    |
 1068 |                        |                                    |
      |                        |_______________1422_________________|
      |                        |                                    |
      |                        |                                273 |
      |________________________|____________________________________|

wh
  1422 273      498 809
  1422 1068     498 14
  1920 1068     0 14

xy
