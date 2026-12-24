#!/bin/sh
set -eu
./wport --version | grep -q "wport 0.1.0"
./wport --help | grep -q "usage:"
./wport -j 59999 | grep -q '"port":59999'
echo "wport smoke tests passed!"
