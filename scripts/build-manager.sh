#!/usr/bin/env bash
set -euo pipefail

KSU_REF="${KSU_REF:-dev}"
WORK="${RUNNER_TEMP:-/tmp}/kaellsu-upstream"
mkdir -p dist

rm -rf "$WORK"
git clone --depth=1 --branch "$KSU_REF" \
  https://github.com/KernelSU-Next/KernelSU-Next.git "$WORK"

git -C "$WORK" fetch --unshallow --tags || true

cd "$WORK/manager"
mkdir -p "$GITHUB_WORKSPACE/dist"

python3 - <<'PY'
import pathlib, re

manifest = pathlib.Path("app/src/main/AndroidManifest.xml")
text = manifest.read_text(encoding="utf-8")
text = re.sub(r'android:label="[^"]*"', 'android:label="KaellSU"', text, count=1)
manifest.write_text(text, encoding="utf-8")

for path in pathlib.Path("app/src/main/res").rglob("strings.xml"):
    content = path.read_text(encoding="utf-8")
    new = re.sub(
        r'(<string name="app_name">).*?(</string>)',
        r'\1KaellSU\2',
        content,
        count=1,
    )
    if new != content:
        path.write_text(new, encoding="utf-8")

print("Branding KaellSU diterapkan")
PY

chmod +x gradlew
./gradlew :app:assembleRelease --no-daemon -x lint

UNSIGNED=$(find app/build/outputs/apk/release -name '*.apk' | head -n 1)
[ -n "$UNSIGNED" ] || { echo "APK tidak ditemukan"; exit 1; }

BUILD_TOOLS=$(ls -d "$ANDROID_HOME"/build-tools/* | sort -V | tail -n 1)
"$BUILD_TOOLS/apksigner" sign \
  --ks "$KAELLSU_KEYSTORE" \
  --ks-key-alias "$KAELLSU_KEY_ALIAS" \
  --ks-pass "pass:$KAELLSU_STORE_PASSWORD" \
  --key-pass "pass:$KAELLSU_KEY_PASSWORD" \
  --out "$GITHUB_WORKSPACE/dist/KaellSU.apk" \
  "$UNSIGNED"

"$BUILD_TOOLS/apksigner" verify --verbose "$GITHUB_WORKSPACE/dist/KaellSU.apk"
