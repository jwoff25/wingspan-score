Run the iOS TestFlight build workflow.

1. From the project root, run:
   ```bash
   ./scripts/build_testflight_ipa.sh
   ```
2. Wait for the command to finish. It runs `flutter build ipa --release`, then opens `build/ios/archive/Runner.xcarchive` in Xcode.
3. If the build fails, diagnose the signing or Xcode error and summarize what the user needs to fix.
4. If it succeeds, confirm the archive was opened and remind the user to use **Distribute App → App Store Connect → Upload** in Xcode.

Do not commit or push unless the user asks.
