#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-.}"
MANAGER="$ROOT/manager"
test -d "$MANAGER" || { echo "Folder manager/ tidak ditemukan. Jalankan di root repo KaellSU."; exit 1; }

echo "[KaellSU] Mengubah applicationId..."
python3 - "$MANAGER" <<'PY'
import pathlib, re, sys
manager = pathlib.Path(sys.argv[1])
gradle = manager / "app" / "build.gradle.kts"
text = gradle.read_text(encoding="utf-8")
text = re.sub(r'applicationId\s*=\s*"[^"]*"', 'applicationId = "dev.kaellsu.manager"', text, count=1)
gradle.write_text(text, encoding="utf-8")
PY

echo "[KaellSU] Mengubah nama aplikasi..."
python3 - "$MANAGER" <<'PY'
import pathlib, re, sys
manager = pathlib.Path(sys.argv[1])
manifest = manager / "app" / "src" / "main" / "AndroidManifest.xml"
text = manifest.read_text(encoding="utf-8")
text = re.sub(r'android:label="[^"]*"', 'android:label="KaellSU"', text, count=1)
manifest.write_text(text, encoding="utf-8")

res = manager / "app" / "src" / "main" / "res"
for path in res.rglob("strings.xml"):
    content = path.read_text(encoding="utf-8")
    new = re.sub(r'(<string name="app_name">).*?(</string>)', r'\1KaellSU\2', content, count=1)
    if new != content:
        path.write_text(new, encoding="utf-8")
PY

echo "[KaellSU] Memasang ikon..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$MANAGER/app/src/main/res"
for dpi in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  SRC="$SCRIPT_DIR/icons/mipmap-$dpi"
  [ -d "$SRC" ] || continue
  mkdir -p "$DEST/mipmap-$dpi"
  cp -f "$SRC"/*.png "$DEST/mipmap-$dpi"/
done

echo "[KaellSU] Selesai. Jalankan: cd manager && ./gradlew :app:assembleRelease"
