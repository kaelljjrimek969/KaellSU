#!/usr/bin/env bash
set -euo pipefail

OUT="${1:-kaellsu-release.keystore}"
ALIAS="${2:-kaellsu}"

if [ -f "$OUT" ]; then
  echo "File $OUT sudah ada. Hapus dulu jika ingin membuat ulang."
  exit 1
fi

keytool -genkeypair -v \
  -keystore "$OUT" \
  -alias "$ALIAS" \
  -keyalg RSA -keysize 4096 -validity 10000 \
  -storetype PKCS12

echo
echo "Keystore dibuat: $OUT"
echo "Encode untuk GitHub Secret:"
echo "base64 -w0 $OUT"
