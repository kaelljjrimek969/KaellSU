#!/usr/bin/env bash
set -euo pipefail

UPSTREAM="https://github.com/KernelSU-Next/KernelSU-Next.git"
REF="${KSU_REF:-dev}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "[KaellSU] Mengambil source lengkap KernelSU-Next ($REF)..."
git clone --depth=1 --branch "$REF" "$UPSTREAM" "$TMP/upstream"
git -C "$TMP/upstream" fetch --unshallow --tags 2>/dev/null || true

echo "[KaellSU] Menyalin source ke repo ini..."
tar -C "$TMP/upstream" --exclude=.git -cf - . | tar -C "$PWD" -xf -

echo "[KaellSU] Menerapkan branding KaellSU..."
python3 - <<'PY'
import pathlib, re

manifest = pathlib.Path("manager/app/src/main/AndroidManifest.xml")
text = manifest.read_text(encoding="utf-8")
text = re.sub(r'android:label="[^"]*"', 'android:label="KaellSU"', text, count=1)
manifest.write_text(text, encoding="utf-8")

for path in pathlib.Path("manager/app/src/main/res").rglob("strings.xml"):
    content = path.read_text(encoding="utf-8")
    new = re.sub(
        r'(<string name="app_name">).*?(</string>)',
        r'\1KaellSU\2',
        content,
        count=1,
    )
    if new != content:
        path.write_text(new, encoding="utf-8")
PY

mkdir -p .github/workflows
cat > .github/workflows/build-kaellsu.yml <<'YAML'
name: Build KaellSU

on:
  workflow_dispatch:
  push:
    branches: [ dev ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '21'

      - uses: gradle/actions/setup-gradle@v4

      - name: Build manager
        working-directory: manager
        run: ./gradlew :app:assembleRelease --no-daemon -x lint

      - name: Upload APK
        uses: actions/upload-artifact@v4
        with:
          name: KaellSU-release-unsigned
          path: manager/app/build/outputs/apk/release/*.apk
YAML

cat > KAELLSU.md <<'MD'
# KaellSU

Fork KernelSU-Next dengan nama aplikasi KaellSU.

## Build

Buka Codespace atau terminal dengan Java 21:

```bash
cd manager
./gradlew :app:assembleRelease
```

APK ada di `manager/app/build/outputs/apk/release/`.

## Catatan

APK ini belum ditandatangani dengan keystore KaellSU. Untuk dipakai dengan
kernel, tanda tangani APK dan samakan KSU_EXPECTED_SIZE/HASH di kernel.
MD

echo
echo "[KaellSU] Selesai."
echo "Source lengkap sudah ada di folder ini."
echo "Langkah berikutnya:"
echo "  git add ."
echo "  git commit -m 'KaellSU full source'"
echo "  git push --force origin main"
