#!/bin/bash
# lim.sh <expr-file> <seconds>: toy-eval.sh in the foreground with a watchdog.
# (Run in the background, `urbit eval` never starts evaluating.)
D="$(dirname "$0")"
( sleep $2; pkill -f 'urbit eval' && echo "$1: killed after $2 s" ) & w=$!
s=$SECONDS
"$D/toy-eval.sh" $1 2>&1 | sed 's/\x1b\[[0-9;]*m//g' | sed -n '/eval (run)/,$p' | cut -c1-200 | tail -${3:-6}
echo "$1: $((SECONDS-s)) s"
kill $w 2>/dev/null; pkill -P $w sleep 2>/dev/null; true
