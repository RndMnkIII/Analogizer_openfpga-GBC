#!/bin/bash
# Verilator tests of the CRT / VGA output (src/gb/gb_crt.sv)
set -eo pipefail
cd "$(dirname "$0")"
build() { d=$1; shift
    verilator --binary --timing -j 0 -O3 -Wno-fatal --top-module tb --Mdir $d "$@" tb.sv ../../src/gb/gb_crt.sv >build.log 2>&1 || { cat build.log; exit 1; }
}
run() { sim=$1; set -- $2
    ./$sim/Vtb +size=$1 +vt=$2 +border=$3 +phase=$4 | grep -v '^- '
}
build obj_dir
# one run with the real correction step, from a bad phase: the lock must be reached by itself
build obj_lock -GSTEP=4096 -GSETTLE=300
# size  video_type  border  start_phase
for cfg in "0 0 0 100000" "1 0 0 700000" "2 2 0 33" "2 0 1 400000" "3 0 0 900000" "4 0 0 5000" \
           "4 2 0 250000" "1 5 0 600000" "1 9 1 120000" "3 3 1 800000"; do
    run obj_dir "$cfg" || { echo "FAIL: $cfg"; exit 1; }
done
run obj_lock "1 0 0 600000"
echo PASS
