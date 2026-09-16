#!/usr/bin/env bash
set -euo pipefail

gcc -o gimme-the-flag gimme-the-flag.c \
    -m32 \
    -static \
    -fno-stack-protector \
    -no-pie \
    -fomit-frame-pointer \
    -O1 \
    -Wall \
    -U_FORTIFY_SOURCE \
    -D_FORTIFY_SOURCE=0

mkdir -p ../dist
cp gimme-the-flag ../dist/gimme-the-flag
cp gimme-the-flag.c ../dist/gimme-the-flag.c
chmod +x ../dist/gimme-the-flag

echo "[+] Build selesai -> dist/gimme-the-flag"