#!/usr/bin/env bash
set -euo pipefail

KSU_REF="${KSU_REF:-next}"
WORK="${RUNNER_TEMP:-/tmp}/kaellsu-upstream"
mkdir -p dist

rm -rf "$WORK"
git clone --depth=1 --branch "$KSU_REF" \
  https://github.com/KernelSU-Next/KernelSU-Next.git "$WORK"

cd "$WORK"

python3 - <<'PY'
import pathlib, re

changed = 0
for path in pathlib.Path("manager/src/main/res").rglob("strings.xml"):
    text = path.read_text(encoding="utf-8")
    new = re.sub(
        r'(<string name="app_name">).*?(</string>)',
        r'\1KaellSU\2',
        text,
        count=1,
    )
    if new != text:
        path.write_text(new, encoding="utf-8")
        changed += 1

if changed == 0:
    raise SystemExit("app_name tidak ditemukan")
PY

chmod +x gradlew
./gradlew :manager:assembleRelease --no-daemon -x lint

UNSIGNED=$(find manager/build/outputs/apk/release -name '*.apk' | head -n 1)
[ -n "$UNSIGNED" ] || { echo "APK tidak ditemukan"; exit 1; }

BUILD_TOOLS=$(ls -d "$ANDROID_HOME"/build-tools/* | sort -V | tail -n 1)
"$BUILD_TOOLS/zipalign" -f 4 "$UNSIGNED" dist/KaellSU-aligned.apk

"$BUILD_TOOLS/apksigner" sign \
  --ks "$KAELLSU_KEYSTORE" \
  --ks-key-alias "$KAELLSU_KEY_ALIAS" \
  --ks-pass "pass:$KAELLSU_STORE_PASSWORD" \
  --key-pass "pass:$KAELLSU_KEY_PASSWORD" \
  --out dist/KaellSU.apk \
  dist/KaellSU-aligned.apk

"$BUILD_TOOLS/apksigner" verify --verbose dist/KaellSU.apk
