# foreach1 cmd [args...]   < file
#
# Runs the command once per input line, passing the whole line as ONE argument.
# No delimiter parsing. The line is appended as the last argument, or put
# where {} appears.
#
#   cat urls.txt | foreach1 ytdl
#   foreach1 ytdl < urls.txt
#   < files.txt foreach1 mv {} /tmp/
#   foreach1 echo 'got: {}' < urls.txt      (quote {} when using < file)

# `foreach1` is not reserved, but keep the file layout identical to foreach.zsh.

_foreach1_usage() {
  print -u2 -r -- 'usage:
cat urls.txt | foreach1 ytdl
foreach1 ytdl < urls.txt
< urls.txt foreach1 echo {}

# native ZSH version:
# several commands in the body
for url in ${(f)"$(<testfile.txt)"}; { ytdl $url; echo done }

# from a pipe instead of a file
cat testfile.txt | { for url in ${(f)"$(cat)"}; ytdl $url }

# as a reusable function
f() { for url in ${(f)"$(<$1)"}; ytdl $url }'
}

foreach1() {
  emulate -L zsh
  setopt local_options no_unset

  (( $# )) || { _foreach1_usage; return 2 }
  [[ -t 0 ]] && { _foreach1_usage; return 2 }

  local line arg rc used
  local -r ph='{}'
  local -i n=0 failed=0
  local -a args cmd

  # Resolve aliases (e.g. ytdl); they aren't expanded inside function bodies.
  cmd=( "$@" )
  if (( $+aliases[$cmd[1]] )); then
    cmd=( ${(z)aliases[$cmd[1]]} "${(@)cmd[2,-1]}" )
  fi

  for line in ${(f)"$(cat)"}; {
    [[ $line == \#* || -z ${line// /} ]] && continue
    (( n++ ))

    args=(); used=0
    for arg in "${cmd[@]}"; {
      if [[ $arg == *${ph}* ]]; then
        # Substitute without re-expanding: {} inside the data stays literal.
        args+=( "${arg//${ph}/$line}" ); used=1
      else
        args+=( "$arg" )
      fi
    }
    (( used )) || args+=( "$line" )

    "${args[@]}" </dev/null
    rc=$?
    if (( rc )); then
      print -u2 "foreach1: line $n failed (exit $rc): $line"
      (( failed++ ))
    fi
  }

  (( failed == 0 )) || return 1
}
