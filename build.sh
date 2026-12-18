#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if base64 --help 2>&1 | grep -q -- '--decode'; then
  base64 -d assets.tar.gz.b64 | tar xzf -
else
  base64 -D -i assets.tar.gz.b64 | tar xzf -
fi
echo "Assets extracted: $(find assets -type f | wc -l) files"
