#!/bin/bash
# Rebuilds downloads/<skill>.zip for every folder in skills/.
# Run it after you change a skill:  bash scripts/build-downloads.sh
set -e
cd "$(dirname "$0")/.."
mkdir -p downloads
cd skills
for d in */; do
  name="${d%/}"
  zip -r -X -q -FS "../downloads/$name.zip" "$name" -x "*.DS_Store"
done
echo "Built $(ls ../downloads/*.zip | wc -l | tr -d ' ') zips in downloads/"
