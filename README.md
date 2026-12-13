# KaellSU — One Click Build

Repo ini membangun manager KaellSU dari source KernelSU-Next secara otomatis.

## Cara pakai

1. Push repo ke GitHub.
2. Buka tab Actions.
3. Pilih Build KaellSU.
4. Klik Run workflow.
5. Unduh artifact:
   - KaellSU-apk
   - KaellSU-signature
   - KaellSU-keystore-backup

## Build kernel

Buka file signature.env dari artifact, lalu gunakan nilainya:

```bash
make ARCH=arm64 \
  KSU_EXPECTED_SIZE=0x02cc \
  KSU_EXPECTED_HASH=abcdef...
```

Package tidak diubah, jadi KSU_MANAGER_PACKAGE tidak perlu diatur.

## Keamanan keystore

Workflow membuat keystore otomatis jika secret belum diisi, lalu menyimpannya
di GitHub Actions cache agar build berikutnya memakai kunci yang sama.

Untuk pemakaian jangka panjang, sebaiknya unduh artifact
KaellSU-keystore-backup, simpan baik-baik, lalu masukkan sebagai secret:

- KAELLSU_KEYSTORE_BASE64
- KAELLSU_STORE_PASSWORD
- KAELLSU_KEY_ALIAS
- KAELLSU_KEY_PASSWORD

Jangan gunakan keystore otomatis untuk repo publik yang serius.
