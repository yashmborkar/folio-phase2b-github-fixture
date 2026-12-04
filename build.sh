#!/bin/sh
# Build the disposable Version B snapshot into a fresh output directory.
set -eu
cd "$(dirname "$0")"
mkdir dist
cp -R site/. dist/
cmp style.css site/style.css
if [ -d guides ]; then
  test ! -e dist/guides
  cp -R guides dist/guides
fi
