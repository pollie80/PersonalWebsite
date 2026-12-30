#!/bin/sh
# Builds ../blood. Needs Blood 0.0.28, clang, wasm-ld and git. Run `node text.mjs` first if the main site's text changed.
set -eu
cd "$(dirname "$0")"
REV=3f1b2592314d5529a44578bd515bc5dcc8f164f1
if [ ! -d .blood-web ]; then
    git clone -q https://github.com/anomalyco/blood-web.git .blood-web
    git -C .blood-web checkout -q "$REV"
fi
mkdir -p target
blood check --all-errors
blood lint
blood test --engine native page/page_tests.blood
blood build tw.root -o target/page.wasm --emit cdylib --target wasm32-unknown-unknown --opt z
blood build twsite.main -o target/site-build
rm -rf ../blood
./target/site-build ../blood
cp .blood-web/LICENSE ../blood/assets/blood-web-LICENSE.txt
