#!/bin/sh
# Export approved content to standalone HTML and deploy only Suhba Hosting.
# Database permissions are deployed separately when database.rules.json changes.
set -eu
cd "$(dirname "$0")/.."
# The project is pinned to this Flutter. Set FLUTTER_BIN if it is kept elsewhere.
PATH="${FLUTTER_BIN:-$HOME/tools/flutter-3.44.8/bin}:$PATH"
flutter --version | grep -q 'Flutter 3\.44\.8' || { echo 'Flutter 3.44.8 is required' >&2; exit 1; }
flutter pub get
python3 -B website/videos.py
python3 -B website/build.py
python3 -B website/check.py
for file in website/*.js; do node --check "$file"; done
firebase deploy --only hosting:suhba-ar --project suhba-251db --non-interactive
