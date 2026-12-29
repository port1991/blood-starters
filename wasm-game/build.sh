#!/bin/sh
# Build the game to WebAssembly and copy it next to the browser host.
set -eu
cd "$(dirname "$0")"
blood build wasm_game.root -o game.wasm --release --cdylib --target wasm32-unknown-unknown
cp game.wasm web/game.wasm
echo "built web/game.wasm - serve web/ and open index.html"
