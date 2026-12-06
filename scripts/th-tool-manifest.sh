#!/usr/bin/env bash
# Writes the Scoop manifest of th-tool for a release of krm-demo/core-utils, from the checksums attached to it:
#   scripts/th-tool-manifest.sh 21.37.1 th-tool-21.37.1-checksums.txt > bucket/th-tool.json
# .github/workflows/th-tool.yml runs it, tests the manifest on Windows, then commits it.
set -euo pipefail
VERSION=$1
SUMS=$2
FILE="th-tool-$VERSION-windows-x64.zip"
SHA=$(awk -v f="$FILE" '$2 == f || $2 == "*" f {print $1}' "$SUMS")
[ -n "$SHA" ] || { echo "no checksum of $FILE in $SUMS" >&2; exit 1; }
cat <<JSON
{
  "version": "$VERSION",
  "description": "Renders Thymeleaf templates (Markdown, HTML, any text) with JSON and properties as variables",
  "homepage": "https://github.com/krm-demo/core-utils/tree/main/th-tool",
  "license": "Apache-2.0",
  "architecture": {
    "64bit": {
      "url": "https://github.com/krm-demo/core-utils/releases/download/$VERSION/$FILE",
      "hash": "$SHA",
      "extract_dir": "th-tool-$VERSION-windows-x64"
    }
  },
  "bin": "th-tool.exe"
}
JSON
