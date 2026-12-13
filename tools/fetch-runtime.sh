#!/usr/bin/env bash
# Copy the pinned Fumola wasm runtime (fumola-runtime.json) into site/runtime/: fumola_wasm.js and its .wasm, from the
# version Fumola's Pages workflow published on its gh-pages branch (v/HASH/). A shallow, sparse clone fetches only that
# version. Fumola builds and publishes the runtime; the Observatory pins one version and serves its own copy.
#
#   tools/fetch-runtime.sh            # then serve site/ (python3 -m http.server -d site)
set -euo pipefail
cd "$(dirname "$0")/.."
read -r repo hash < <(python3 -c 'import json; p = json.load(open("fumola-runtime.json")); print(p["repository"], p["hash"])')
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q --depth 1 --branch gh-pages --filter=blob:none --sparse "https://github.com/$repo.git" "$tmp/fumola"
git -C "$tmp/fumola" sparse-checkout set "v/$hash"
mkdir -p site/runtime
cp "$tmp/fumola/v/$hash/fumola_wasm.js" "$tmp/fumola/v/$hash/fumola_wasm_bg.wasm" site/runtime/
echo "site/runtime: Fumola runtime $hash ($(du -h site/runtime/fumola_wasm_bg.wasm | cut -f1) wasm)"
