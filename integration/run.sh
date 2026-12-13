#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "${1:-$here/../..}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
node "$here/check.mjs" > "$tmp/signals.json"
swiftc ios/ExploreDAO/ExploreDAO/Passport/Passport.swift "$here/main.swift" -o "$tmp/phone"
VISIT_IDS="$("$tmp/phone" < "$tmp/signals.json")"
export VISIT_IDS
echo "C++ station → web catalog → Swift passport: $VISIT_IDS"
cp -R contract/contracts contract/package*.json contract/foundry.toml "$tmp"
mkdir "$tmp/test"
cp "$here/Route.t.sol" "$tmp/test/"
cd "$tmp"
npm ci --ignore-scripts --no-audit --no-fund
./node_modules/.bin/forge test -vv
