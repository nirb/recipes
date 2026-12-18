#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
git pull

cat assets.tar.gz.b64.part-* > assets.tar.gz.b64
if [ "$(uname)" = "Darwin" ]; then
  base64 -D -i assets.tar.gz.b64 | tar xzf -
else
  base64 -d assets.tar.gz.b64 | tar xzf -
fi
echo "Assets extracted: $(find assets -type f | wc -l) files"


npx wrangler deploy