#!/bin/sh
# Builds the ZIP that OpenAI's plugin portal takes (https://platform.openai.com/plugins):
# the portable Agent Plugins layout, with plugin.json at the ZIP's root, and the MCP server only.
# OpenAI's skill review turns away health and medical skills (2026-12-12), so skills/ stays out,
# as do the other hosts' manifests, the README, the docs and the draft screenshots.
set -eu
cd "$(dirname "$0")/.."
version=$(python3 -c "import json; print(json.load(open('plugin.json'))['version'])")
mkdir -p dist
out="dist/saferx-$version.zip"
rm -f "$out"
zip -q -X -r "$out" plugin.json mcp.json assets/logo.png LICENSE -x '*.DS_Store'
echo "$out"
