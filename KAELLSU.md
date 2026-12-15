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
