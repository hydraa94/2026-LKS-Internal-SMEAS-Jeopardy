#!/usr/bin/env bash
set -euo pipefail

gcc -o aligned aligned.c \
    -fno-stack-protector \
    -no-pie \
    -O0 \
    -static \
    -Wall \
    -Wno-unused-variable \
    -Wno-unused-but-set-variable \
    -U_FORTIFY_SOURCE \
    -D_FORTIFY_SOURCE=0

mkdir -p ../dist
cp aligned ../dist/aligned
cp aligned.c ../dist/aligned.c
chmod +x ../dist/aligned

echo "[+] Build selesai -> dist/aligned"