#!/bin/sh
# Builds build/Tecla.app. With --icon, draws bundle/Tecla.icns anew first.
set -eu
cd "$(dirname "$0")/.."
PATH="$HOME/.blood/bin:$PATH"
if [ "${1:-}" = --icon ]; then
  rm -rf build/Tecla.iconset; mkdir -p build/Tecla.iconset
  blood run --release icon.main -- "$PWD/build/Tecla.iconset"
  iconutil -c icns build/Tecla.iconset -o bundle/Tecla.icns
fi
app=build/Tecla.app
rm -rf "$app"; mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
blood build tecla.main --release --opt z -o "$app/Contents/MacOS/tecla"
strip -x "$app/Contents/MacOS/tecla"
cp bundle/Info.plist "$app/Contents/"
cp bundle/Tecla.icns "$app/Contents/Resources/"
# Names the app instead of this one build, so that macOS keeps its Accessibility permission after an update.
codesign --force --sign - --identifier lat.bop.tecla -r='designated => identifier "lat.bop.tecla"' "$app"
codesign --verify --strict "$app"
du -sk "$app" | awk '{print "Tecla.app: " $1 " KB"}'
