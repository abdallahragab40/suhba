#!/bin/sh
# Xcode build phase: refuses a release with the advertising identifier, then
# sends the release build's dSYM to Crashlytics, so that
# iOS crash reports name the code they happened in. Debug builds have none.
set -e
[ "$CONFIGURATION" = "Release" ] || exit 0
[ "$PLATFORM_NAME" = "iphoneos" ] || exit 0

# The app is open to children and never asks to track, so Google's component for
# Apple's advertising identifier must not ship in it. Flutter's analytics package
# leaves it out only when an environment variable says so, which is easy to
# forget, and Xcode keeps the earlier choice until the build folder is cleaned.
frameworks="${TARGET_BUILD_DIR}/${FRAMEWORKS_FOLDER_PATH}"
if [ ! -d "$frameworks/GoogleAppMeasurement.framework" ]; then
  echo "error: cannot check for the advertising identifier, no GoogleAppMeasurement in $frameworks"
  exit 1
fi
if [ -d "$frameworks/GoogleAppMeasurementIdentitySupport.framework" ]; then
  echo "error: built with the advertising identifier. Run: flutter clean, then FIREBASE_ANALYTICS_WITHOUT_ADID=true flutter build ipa --release"
  exit 1
fi

# With Firebase's configuration file inside the app, firebase_core starts Firebase
# at launch, before the reader is asked. `flutterfire configure` puts it there.
if [ -f "${TARGET_BUILD_DIR}/${UNLOCALIZED_RESOURCES_FOLDER_PATH}/GoogleService-Info.plist" ]; then
  echo "error: GoogleService-Info.plist is in the app and would start Firebase before consent. Remove it from the Runner target."
  exit 1
fi

# Where the packages are: a build from Xcode, then one from `flutter build`.
for packages in "${BUILD_DIR%/Build/*}" "${PROJECT_DIR}/../build/ios"; do
  run="$packages/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/run"
  [ -f "$run" ] && break
done
if [ ! -f "$run" ]; then
  echo "error: Crashlytics upload script not found at $run"
  exit 1
fi
/bin/sh "$run" -gsp "${PROJECT_DIR}/Runner/GoogleService-Info.plist"
