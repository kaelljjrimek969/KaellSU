#!/usr/bin/env bash
set -euo pipefail

mkdir -p .kaellsu

if [ -n "${KAELLSU_KEYSTORE_B64:-}" ]; then
  echo "$KAELLSU_KEYSTORE_B64" | base64 -d > .kaellsu/kaellsu.jks
  echo "Memakai keystore dari secret."
elif [ -f .kaellsu/kaellsu.jks ]; then
  echo "Memakai keystore dari cache."
else
  echo "Membuat keystore baru..."
  keytool -genkeypair -v \
    -keystore .kaellsu/kaellsu.jks \
    -alias kaellsu \
    -keyalg RSA -keysize 4096 -validity 10000 \
    -storetype PKCS12 \
    -storepass kaellsu123 \
    -keypass kaellsu123 \
    -dname "CN=KaellSU, OU=KaellSU, O=KaellSU, L=Unknown, ST=Unknown, C=ID"
  echo "KAELLSU_STORE_PASSWORD=kaellsu123" >> $GITHUB_ENV
  echo "KAELLSU_KEY_ALIAS=kaellsu" >> $GITHUB_ENV
  echo "KAELLSU_KEY_PASSWORD=kaellsu123" >> $GITHUB_ENV
fi

echo "KAELLSU_KEYSTORE=$PWD/.kaellsu/kaellsu.jks" >> $GITHUB_ENV
