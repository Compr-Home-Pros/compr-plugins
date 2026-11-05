#!/usr/bin/env bash
# Build the ZIP the OpenAI plugin directory upload takes: the plugin folder
# with its manifests, skills and assets, nothing else. Run from the repo root.
set -euo pipefail
cd "$(dirname "$0")/.."
out="dist/compr-openai-plugin.zip"
mkdir -p dist
rm -f "$out"
( cd compr && zip -r "../$out" .codex-plugin .claude-plugin .mcp.json skills assets README.md LICENSE -x '*/.DS_Store' )
echo "wrote $out"
unzip -l "$out"
