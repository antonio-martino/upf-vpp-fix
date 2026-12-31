#!/usr/bin/env bash
# Modified by Antonio Martino, 2026: patch -l. See MODIFICATIONS.md

cd scripts/patches/
find . -iname '*.patch' -execdir sh -c 'patch -l -p1 -N -d ../../vpp < $0' {} \;
