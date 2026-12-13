# foreach2 [-d DELIM] cmd args...   < file
#
# Reads lines from stdin, splits each on DELIM (default ';'), and runs the
# command once per line. Fields are available as {1} {2} ... and the whole
# line as {}; placeholders may appear anywhere inside an argument
# (e.g. {1}.bak). If no placeholder is used, the line's fields are
# appended as arguments.
#
#   cat links.txt | foreach2 ytdl {1} -o {2}
#   foreach2 -d , echo {2}-{1} < data.csv
#   ls *.mp4 | foreach2 mv {} /tmp/


_foreach2_usage() {
  print -u2 -r -- 'usage:
cat links.txt | foreach2 ytdl {1} -o {2}
foreach2 ytdl '\''{1}'\'' -o '\''{2}'\'' < links.txt
< links.txt foreach2 ytdl {1} -o {2}

native ZSH version:
for line in ${(f)"$(<links.txt)"}; {
  ytdl "${line%%;*}" -o "${line#*;}"
}'
}

foreach2() {
  emulate -L zsh
  setopt local_options no_unset

  local delim=';'
  if [[ ${1-} == -d ]]; then
    (( $# >= 2 )) || { _foreach2_usage; return 2 }
    delim=$2; shift 2
  fi
  (( $# )) || { _foreach2_usage; return 2 }
  [[ -t 0 ]] && { _foreach2_usage; return 2 }

  local line arg rc used rest out
  local -i n=0 failed=0 idx
  local -a fields args

  while IFS= read -r line; do
    [[ -z ${line// /} || $line == \#* ]] && continue
    (( n++ ))

    fields=( "${(@ps:$delim:)line}" )

    args=()
    used=0
    for arg in "$@"; do
      # Single left-to-right pass so substituted data is never re-expanded.
      out=''
      rest=$arg
      while [[ $rest =~ '\{([0-9]*)\}' ]]; do
        out+=${rest[1,MBEGIN-1]}
        if [[ -z $match[1] ]]; then
          out+=$line
        else
          idx=$match[1]
          out+=${fields[idx]-}
        fi
        used=1
        rest=${rest[MEND+1,-1]}
      done
      args+=( "$out$rest" )
    done
    (( used )) || args+=( "${fields[@]}" )

    # Aliases (e.g. ytdl) aren't expanded inside function bodies; resolve here.
    if (( $+aliases[$args[1]] )); then
      args=( ${(z)aliases[$args[1]]} "${(@)args[2,-1]}" )
    fi

    "${args[@]}" </dev/null
    rc=$?
    if (( rc )); then
      print -u2 "foreach2: line $n failed (exit $rc): $line"
      (( failed++ ))
    fi
  done

  (( failed == 0 )) || return 1
}
