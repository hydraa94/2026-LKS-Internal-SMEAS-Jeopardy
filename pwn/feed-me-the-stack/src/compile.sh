#!/usr/bin/env bash
set -euo pipefail

gcc -o feed-me-the-stack feed-me-the-stack.c \
    -fno-stack-protector \
    -no-pie \
    -O0 \
    -Wall \
    -U_FORTIFY_SOURCE \
    -D_FORTIFY_SOURCE=0

mkdir -p ../dist
cp feed-me-the-stack ../dist/feed-me-the-stack
cp feed-me-the-stack.c ../dist/feed-me-the-stack.c
chmod +x ../dist/feed-me-the-stack

echo "[+] Build selesai -> dist/feed-me-the-stack"