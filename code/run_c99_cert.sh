#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
export TMPDIR="$PWD/build"
# ASan reserves a large virtual shadow region. The memory-limited
# certificate runner uses UBSan alone. Normal runs include both.
sanitizers=-fsanitize=undefined,address
if [[ ${1:-} == --bounded ]]; then sanitizers=-fsanitize=undefined; fi
for mode in O0 O2 san; do
  flags="-$mode"
  if [[ $mode == san ]]; then flags="-O1 $sanitizers -fno-sanitize-recover=all -no-pie"; fi
  cc -std=c99 -Wall -Wextra -Werror -ffp-contract=off -mno-fma $flags code/certify_theta_fault.c -o build/"$mode"
  objdump -d build/"$mode" >build/"$mode".asm
  if grep -Ei 'vfn?m(add|sub)' build/"$mode".asm; then exit 1; fi
  build/"$mode" >build/"$mode".txt
  cmp build/O0.txt build/"$mode".txt
done
cat build/O2.txt
echo "PASS -O0 == -O2 == $sanitizers, FMA=0"
sha256sum code/certify_theta_fault.c build/O2.txt
