#!/usr/bin/zsh
set -euo pipefail

index() {
  cat <<EOL
Content-Type: text/html

<h1>$(<s_c.txt)</h1>\
<form><label><input type=radio name=h value=srx checked>srx</label>\
<label><input type=radio name=h value=duc>duc</label>\
<label><input type=radio name=h value=wkp>wkp</label>\
<label><input type=radio name=h value=wkt>wkt</label><br>\
<input type=search size=69 name=q><br>\
<label><input type=radio name=x checked>*</label>\
<label><input type=radio name=x value=' site:news.ycombinator.com'>hn</label>\
<label><input type=radio name=x value=' site:desuarchive.org/g'>/g</label>\
<label><input type=radio name=x value=' site:archive.org'>archive</label>\
<label><input type=radio name=x value=' site:reddit.com'>reddit</label>\
<label><input type=radio name=x value=' site:bitchute.com'>btchut</label>\
<label><input type=radio name=x value=' site:youtube.com'>yt</label>\
<label><input type=radio name=x value=' site:archive.4plebs.org'>4pleb</label>\
<label><input type=radio name=x value=' site:boards.4chan.org'>4chan</label>\
<label><input type=radio name=x value=' site:struff.com/vbulletin'>ona</label><br>\
<label><input type=radio name=t checked>*</label>\
<label><input type=radio name=t value=d>D</label>\
<label><input type=radio name=t value=w>W</label>\
<label><input type=radio name=t value=m>M</label>\
<label><input type=radio name=t value=y>Y</label><br>\
<label><input type=checkbox name=n value=wkt>next</label>\
<label><input type=checkbox name=u value=wkt>update</label><br></form>
EOL
  exit
}
action() {
  local h q x t n u

  eval ${QUERY_STRING//[&]/ }

  [[ -n $u  ]] && update && exit
  [[ -n $n  ]] && next && exit

  if [[ $h == wkp ]]; then
    cat <<EOL
w3m-control: GOTO https://en.wikipedia.org/w/index.php?search=${q}&fulltext=1&ns0=1
w3m-control: DELETE_PREVBUF
EOL
    exit
  fi

  if [[ $h == wkt ]]; then
    cat <<EOL
w3m-control: GOTO https://en.wiktionary.org/w/index.php?search=${q}&fulltext=0&ns0=1
w3m-control: DELETE_PREVBUF
EOL
    exit
  fi

  if [[ $h == duc ]]; then
    cat <<EOL
w3m-control: GOTO https://html.duckduckgo.com/html?q=${q}${x}&df=${t}&kl=wt-wt&kp=-2&kz=-1&kc=-1&kav=-1&kn=-1&kf=-1&kaf=-1&kac=-1&kh=1&kg=g&k5=-1&ko=-2&k1=-1
w3m-control: DELETE_PREVBUF
EOL
    exit
  fi

  local -A a
  a=(d day w week m month y year)

  cat <<EOL
w3m-control: GOTO $(<s_c.txt)search?q=${q}${x}&time_range=${a[$t]:=}&safesearch=0
w3m-control: DELETE_PREVBUF
EOL
  exit
}

next() {
  comm -3 s_l.txt s_r.txt | head -n1 \
    | tee -a s_r.txt > s_c.txt

  if [[ $(wc -l s_c.txt | cut -d ' ' -f 1) -eq 0 ]]; then
    update
  fi

  cat <<EOL
w3m-control: GOTO file:/cgi-bin/srx.sh
w3m-control: DELETE_PREVBUF
EOL
  exit
}

update() {
  rm -fv s_c.txt s_l.txt s_r.txt

  ./srx.py | sort > s_l.txt
  cat /dev/null > s_r.txt
  next
}

[[ -z $QUERY_STRING ]] && index
action
exit
