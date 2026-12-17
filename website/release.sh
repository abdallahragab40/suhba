#!/bin/sh
# Export approved content to standalone HTML and deploy only Suhba Hosting.
# Database permissions are deployed separately when database.rules.json changes.
set -eu
cd "$(dirname "$0")/.."
flutter pub get
python3 -B website/videos.py
python3 -B website/build.py
python3 -B website/check.py
for file in website/*.js; do node --check "$file"; done
firebase deploy --only hosting:suhba-ar --project suhba-251db --non-interactive
