#!/bin/bash
# Writes the version and the checksum of each image in dist/ into its cask.
set -euo pipefail
cd "$(dirname "$0")/.."
for dmg in dist/*-arm64.dmg; do
  file=$(basename "$dmg" -arm64.dmg); name=${file%%-*}; version=${file#*-}; sum=$(shasum -a 256 "$dmg" | cut -d' ' -f1)
  sed -i '' -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sum\"/" "Casks/$name.rb"
  echo "$name $version"
done
