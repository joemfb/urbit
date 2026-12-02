#!/bin/bash
# toy-eval.sh [-r <git rev>] <expr-file>      (URBIT=<runtime binary>, default `urbit`)
# Builds one Hoon expression from toyhoon's sources (working tree, or a git
# rev; a file is a run of hoons, as Clay reads it, so each is wrapped in =~) and evaluates it with `urbit eval`: no ship. The expression file sees
# `th` (lib/toyhoon), `tp` (lib/toyhoon-parse) and `sur` (sur/toyhoon).
# Imports are layered as Clay does: libraries ahead of structures. The pill is
# the one built into the runtime, so a change to sys/ on the branch is not seen.
set -e
B=${URBIT:-urbit}
REPO=$(cd "$(dirname "$0")/../.." && pwd)
REV=
if [ "$1" = "-r" ]; then REV=$2; shift 2; fi
src() {  # file body without its ford import lines
  if [ -n "$REV" ]; then git -C "$REPO" show "$REV:$1"; else cat "$REPO/$1"; fi | grep -v -E '^/[-+] '
  echo; echo '=='
}
{
  echo '!:'; echo '=/  deriv'; echo '=~'; src pkg/arvo/lib/deriv.hoon
  echo '=/  sur';   echo '=~  ..zuse'; src pkg/arvo/sur/toyhoon.hoon
  echo '=/  tp';    echo '=~  [deriv sur ..zuse]'; src pkg/arvo/lib/toyhoon-parse.hoon
  echo '=/  th';    echo '=~  [sur ..zuse]'; src pkg/arvo/lib/toyhoon.hoon
  cat "$1"
} | if [ -n "$DUMP" ]; then cat; else "$B" eval ${LOOM:+--loom $LOOM}; fi
