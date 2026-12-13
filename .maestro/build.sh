#!/usr/bin/env bash
set -euo pipefail
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
mkdir -p evidence
sdkmanager "platforms;android-36" "build-tools;36.0.0" "ndk;28.2.13676358"
export ANDROID_NDK_HOME="$ANDROID_HOME/ndk/28.2.13676358"
rustup toolchain install 1.100.0 --profile minimal --target aarch64-linux-android,x86_64-linux-android
export RUSTUP_TOOLCHAIN=1.100.0
bash scripts/build-native.sh
gradle :app:assembleDebug --no-daemon --build-cache --console=plain
apks=(app/build/outputs/apk/debug/*.apk)
test "${#apks[@]}" -eq 1
cp "${apks[0]}" "$RUNNER_TEMP/fixture.apk"
echo "$GITHUB_SHA" > evidence/inputs.txt
sha256sum "$RUNNER_TEMP/fixture.apk" .maestro/navigation.yaml >> evidence/inputs.txt
