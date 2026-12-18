#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
base64 -d assets.tar.gz.b64 | tar xzf -
echo "Assets extracted: $(find assets -type f | wc -l) files"
