#!/bin/bash
# toy-test.sh [-r <git rev>]: run every test-* arm of tests/lib/toyhoon.hoon
# through toy-eval.sh and print ok, fail or crash for each.
set -e
D="$(cd "$(dirname "$0")" && pwd)"; REPO="$(cd "$D/../.." && pwd)"
REV=; if [ "$1" = "-r" ]; then REV=$2; fi
src() { if [ -n "$REV" ]; then git -C "$REPO" show "$REV:$1"; else cat "$REPO/$1"; fi | grep -v -E '^/[-+] '; echo; echo '=='; }
T=$(mktemp); trap 'rm -f $T' EXIT
{
  echo '=/  test'; echo '=~  ..zuse'; src pkg/arvo/lib/test.hoon
  echo '=/  tests'; echo '=~  [th=th tp=tp test ..zuse]'; src tests/lib/toyhoon.hoon
  cat <<'HOON'
=/  v  !>(tests)
%+  turn  (skim (sloe p.v) |=(a=term =('test-' (end [3 5] a))))
|=  a=term
^-  [term ?(%ok %fail %crash)]
=/  r  (mule |.(;;(tang q:(slap v [%limb a]))))
[a ?:(?=(%| -.r) %crash ?~(p.r %ok %fail))]
HOON
} > $T
"$D/toy-eval.sh" ${REV:+-r $REV} $T
