#!/usr/bin/env bash
set -e
TAG="eager-anchor-golden-ember"
LIB="forged-band.a"
URL="https://github.com/traughshandi/pymegahail/releases/download/${TAG}/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
