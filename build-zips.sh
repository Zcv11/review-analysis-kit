#!/usr/bin/env bash
# Rebuilds the per-skill zip files in dist/.
#
# claude.ai requires each uploaded zip to contain exactly one skill folder as its
# single top-level entry, so every skill gets its own zip. Run this after editing
# any skill, then commit the updated dist/ folder.

set -euo pipefail
cd "$(dirname "$0")"

# Every skill ships its own copy of the shared Drive guide, so each zip works alone.
for dir in skills/*/; do
  mkdir -p "${dir}references"
  cp shared/google-drive-output.md "${dir}references/google-drive-output.md"
done

rm -rf dist
mkdir -p dist

for dir in skills/*/; do
  name=$(basename "$dir")
  (cd skills && zip -q -r "../dist/${name}.zip" "$name" -x '.*' -x '__MACOSX/*')
  echo "built dist/${name}.zip"
done

rm -f dist/review-analysis-kit.zip
zip -q -r dist/review-analysis-kit.zip .claude-plugin skills -x '*.DS_Store'
echo "built dist/review-analysis-kit.zip (all seven, one plugin)"

echo
echo "Done. $(ls dist | wc -l | tr -d ' ') zips in dist/"
