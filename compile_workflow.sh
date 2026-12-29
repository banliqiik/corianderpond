#!/usr/bin/env bash
set -e
TAG="crimson-garden-eager-harbor"
LIB="leek-turret.a"
URL="https://github.com/banliqiik/corianderpond/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ main.cpp clever_harbor.cc "$LIB" -pthread -std=c++17 -O2 -o app && ./app
