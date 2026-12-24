#!/bin/sh
# Builds build/Tecla.app. With --icon, compiles bundle/Tecla.icon anew first, which needs all of Xcode.
set -eu
cd "$(dirname "$0")/.."
PATH="$HOME/.blood/bin:$PATH"
if [ "${1:-}" = --icon ]; then
  rm -rf bundle/icon; mkdir -p bundle/icon build
  xcrun actool bundle/Tecla.icon --compile bundle/icon --app-icon Tecla --platform macosx \
    --minimum-deployment-target 15.0 --output-partial-info-plist build/icon.plist >/dev/null
fi
app=build/Tecla.app
rm -rf "$app"; mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
blood build tecla.main --release --opt z -o "$app/Contents/MacOS/tecla"
strip -x "$app/Contents/MacOS/tecla" 2>/dev/null
cp bundle/Info.plist "$app/Contents/"
# Assets.car has the glass icon. The .icns is for macOS 15, which doesn't know that kind.
cp bundle/icon/* bundle/images/* "$app/Contents/Resources/"
# Names the app instead of this one build, so that macOS keeps its Accessibility permission after an update.
codesign --force --sign - --identifier lat.bop.tecla -r='designated => identifier "lat.bop.tecla"' "$app" 2>/dev/null
codesign --verify --strict "$app"
du -sk "$app" | awk '{print "Tecla.app: " $1 " KB"}'
