# KaellSU

Manajer root eksperimental dengan tema **Obsidian Lava** dan integrasi
kernel berbasis KernelSU-Next.

## Repositori ini berisi

- Aplikasi Android Jetpack Compose bernama KaellSU
- Tema Obsidian Lava
- Skrip integrasi driver KernelSU-Next ke source kernel
- GitHub Actions untuk build APK
- GitHub Actions manual untuk build kernel perangkat

## Build APK

```bash
gradle assembleDebug
```

Atau jalankan workflow **Build KaellSU Manager** di tab Actions.

## Build kernel

1. Buka tab **Actions**.
2. Pilih **Build Kernel with KaellSU**.
3. Isi URL repo kernel, branch, dan defconfig perangkat.
4. Jalankan workflow.
5. Unduh artifact kernel image.

Workflow kernel adalah template. Setiap perangkat membutuhkan toolchain,
defconfig, dan format boot image yang berbeda. Selalu siapkan cara recovery
sebelum flashing.

## Status

Aplikasi saat ini adalah kerangka UI. Root manager sungguhan memerlukan
driver kernel yang cocok dengan perangkat dan antarmuka manajer yang
terhubung ke driver tersebut.

## Lisensi

GPL-3.0. Komponen yang diturunkan dari KernelSU-Next tetap mengikuti
lisensi upstream.

## Rilis otomatis

Workflow `Release KaellSU` berjalan saat tag `v*` di-push.

```bash
git tag v0.1.0
git push origin v0.1.0
```

APK akan dibangun dan langsung diunggah ke GitHub Release.

### Signing

Tambahkan secrets berikut agar APK rilis ditandatangani dengan keystore sendiri:

- `KAELLSU_KEYSTORE_BASE64` — isi keystore yang di-encode base64
- `KAELLSU_STORE_PASSWORD`
- `KAELLSU_KEY_ALIAS`
- `KAELLSU_KEY_PASSWORD`

Tanpa keystore, APK rilis akan dibangun tanpa signing config release.
Gunakan APK debug hanya untuk pengujian.

## Perbedaan artifact dan release

- Workflow **Build KaellSU Manager** menghasilkan APK debug sebagai artifact.
- Workflow **Release KaellSU** menghasilkan APK release bertanda tangan dan mengunggahnya ke GitHub Release.
- Release akan gagal jika secrets signing belum lengkap atau APK tidak lolos verifikasi.

## Membuat keystore rilis

```bash
bash scripts/generate-keystore.sh
base64 -w0 kaellsu-release.keystore
```

Simpan file keystore dan password di tempat aman. Jangan commit ke repositori.
