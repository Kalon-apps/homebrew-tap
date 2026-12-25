#!/bin/bash
# Builds a program from its last commit, signs it, and puts it into a disk image.
#   scripts/make-disk-images.sh kalon thyra theke galene
# The images and their checksums land in dist/. Nothing is uploaded.
# Building happens in a new folder outside of the home folder, so no private path gets into the programs.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd); src=$(dirname "$here"); mkdir -p "$here/dist"
CERTIFICATE=${CERTIFICATE:-Kalon Apps Local Signing}

sign() { # from the inside out: single programs, then bundles, then the app
  local app=$1 id main f
  id=$(security find-identity -p codesigning | awk -v n="\"$CERTIFICATE\"" 'index($0, n) {print $2; exit}')
  [ -n "$id" ] || { echo "the certificate “$CERTIFICATE” is missing" >&2; exit 1; }
  main="$app/Contents/MacOS/$(plutil -extract CFBundleExecutable raw "$app/Contents/Info.plist")"
  one() { codesign --force --timestamp=none --preserve-metadata=identifier,entitlements,flags --sign "$id" "$1" 2>/dev/null; }
  while IFS= read -r -d '' f; do case "$(file -b "$f")" in *Mach-O*) one "$f" ;; esac; done < <(find "$app/Contents" -type f -not -path "$main" -print0)
  while IFS= read -r -d '' f; do one "$f"; done < <(find "$app/Contents" -depth -type d \( -name '*.framework' -o -name '*.app' -o -name '*.xpc' \) -print0)
  one "$app"; codesign --verify --deep --strict "$app"
}

make_one() {
  local name=$1 folder=$2 build=$3; shift 3   # the rest: the finished apps, below the folder
  local work stage version dmg app
  work=$(mktemp -d "/private/tmp/$name-release.XXXXXX"); stage=$(mktemp -d "/private/tmp/$name-image.XXXXXX")
  git clone -q --no-hardlinks "$src/$folder" "$work/$name"
  # Parts that are fetched from elsewhere are taken from here instead, at the version that is in use.
  for part in vendor Vendor/Lua; do if [ -d "$src/$folder/$part" ] && [ -z "$(ls -A "$work/$name/$part" 2>/dev/null)" ]; then mkdir -p "$work/$name/$part"; cp -R "$src/$folder/$part/." "$work/$name/$part/"; fi; done
  (cd "$work/$name" && eval "$build") > "$here/dist/$name-build.log" 2>&1 || { echo "$name: the build failed, see dist/$name-build.log" >&2; exit 1; }
  for app in "$@"; do
    sign "$work/$name/$app"
    if grep -rlaq "$HOME" "$work/$name/$app"; then echo "$name: a path of the home folder is inside" >&2; exit 1; fi
    ditto "$work/$name/$app" "$stage/$(basename "$app")"
  done
  app="$work/$name/$1/Contents/Info.plist"
  version=$(plutil -extract CFBundleShortVersionString raw "$app"); number=$(plutil -extract CFBundleVersion raw "$app")
  case "$version" in *".$number") ;; *) version="$version.$number" ;; esac   # each build has a version of its own
  ln -s /Applications "$stage/Applications"
  cp "$here/scripts/first-opening.txt" "$stage/Open it the first time.txt"
  dmg="$here/dist/$name-$version-arm64.dmg"; rm -f "$here/dist/$name-"*-arm64.dmg
  hdiutil create -quiet -volname "$(basename "$1" .app)" -srcfolder "$stage" -format ULFO -fs HFS+ "$dmg"
  hdiutil verify -quiet "$dmg"
  echo "$name $version $(shasum -a 256 "$dmg" | cut -d' ' -f1) $(($(stat -f %z "$dmg") / 1024)) KB"
  rm -rf "${work:?}" "${stage:?}"
}

for p in "$@"; do case "$p" in
  kalon) make_one kalon dbar-kalon ./build.sh build/Kalon.app "build/Kalon Settings.app" ;;
  thyra) make_one thyra Thyra "SIGN_IDENTITY=- scripts/bundle.sh" .build/Thyra.app ;;
  theke) make_one theke Theke scripts/bundle.sh .build/Theke.app ;;
  galene) make_one galene Galene "Scripts/package-app.sh release dev" dist/Galene.app ;;
  *) echo "which one? kalon, thyra, theke or galene" >&2; exit 1 ;;
esac; done
