#!/usr/bin/env bash
set -euo pipefail
if [[ "$(uname -s)" != Darwin ]] || ! command -v xcodebuild >/dev/null; then
  echo 'Requires macOS with full Xcode and the iPhoneOS SDK.' >&2; exit 1
fi
xcrun --sdk iphoneos --show-sdk-path >/dev/null
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/build-unsigned}"
mkdir -p "$OUT"; OUT="$(cd "$OUT" && pwd)"
BUILD="$(mktemp -d)"; trap 'rm -rf "$BUILD"' EXIT
xcodebuild -project "$ROOT/NextPrototype.xcodeproj" -target NextPrototype -configuration Release -sdk iphoneos ARCHS=arm64 ONLY_ACTIVE_ARCH=NO CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CONFIGURATION_BUILD_DIR="$BUILD/products" build
APP="$BUILD/products/NextPrototype.app"
test -f "$APP/Info.plist"; test -f "$APP/NextPrototype"
mkdir -p "$BUILD/package/Payload"
/usr/bin/ditto "$APP" "$BUILD/package/Payload/NextPrototype.app"
/usr/bin/ditto -c -k --keepParent "$BUILD/package/Payload" "$OUT/NextPrototype-unsigned.ipa"
echo "Unsigned package: $OUT/NextPrototype-unsigned.ipa — must be signed before installation."
