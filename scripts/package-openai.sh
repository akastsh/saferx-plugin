#!/bin/sh
# Builds the ZIP that OpenAI's plugin portal takes (https://platform.openai.com/plugins):
# the portable Agent Plugins layout, with plugin.json at the ZIP's root. Only the files the
# package uses go in; the other hosts' manifests, the docs and the draft screenshots stay out.
set -eu
cd "$(dirname "$0")/.."
version=$(python3 -c "import json; print(json.load(open('plugin.json'))['version'])")
mkdir -p dist
out="dist/saferx-$version.zip"
rm -f "$out"
zip -q -X -r "$out" plugin.json mcp.json skills assets/logo.png README.md LICENSE -x '*.DS_Store'
echo "$out"
