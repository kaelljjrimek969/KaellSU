#!/usr/bin/env bash
set -euo pipefail

CERT="dist/kaellsu-cert.der"

keytool -exportcert \
  -keystore "$KAELLSU_KEYSTORE" \
  -alias "$KAELLSU_KEY_ALIAS" \
  -storepass "$KAELLSU_STORE_PASSWORD" \
  -file "$CERT"

SIZE=$(printf '0x%04x' "$(wc -c < "$CERT")")
HASH=$(sha256sum "$CERT" | awk '{print $1}')

cat > dist/signature.env <<EOF
KSU_EXPECTED_SIZE=$SIZE
KSU_EXPECTED_HASH=$HASH
EOF

cat dist/signature.env
