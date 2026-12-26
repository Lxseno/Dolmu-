#!/bin/sh
# Yatay ekran, tam ekran ve uygulama ikonu. "npx cap add ios" sonrasında bir kez çalıştır.
set -e
P=ios/App/App/Info.plist
B=/usr/libexec/PlistBuddy
for K in UISupportedInterfaceOrientations UISupportedInterfaceOrientations~ipad; do
  $B -c "Delete :$K" $P 2>/dev/null || true
  $B -c "Add :$K array" $P
  $B -c "Add :$K:0 string UIInterfaceOrientationLandscapeLeft" $P
  $B -c "Add :$K:1 string UIInterfaceOrientationLandscapeRight" $P
done
for K in UIRequiresFullScreen UIStatusBarHidden; do
  $B -c "Delete :$K" $P 2>/dev/null || true
  $B -c "Add :$K bool true" $P
done
$B -c "Delete :UIViewControllerBasedStatusBarAppearance" $P 2>/dev/null || true
$B -c "Add :UIViewControllerBasedStatusBarAppearance bool false" $P
cp www/icon-1024.png ios/App/App/Assets.xcassets/AppIcon.appiconset/AppIcon-512@2x.png
