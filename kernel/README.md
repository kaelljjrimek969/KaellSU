# Integrasi Kernel

KaellSU memakai antarmuka manajer yang kompatibel dengan KernelSU.
Agar aplikasi benar-benar menjadi manajer root, driver harus dibangun
ke dalam kernel perangkat.

## Yang dibutuhkan

- Source kernel perangkat yang sudah bisa dikompilasi
- Defconfig perangkat
- Toolchain yang cocok dengan kernel (biasanya AOSP Clang)
- KernelSU-Next sebagai sumber driver
- Pemahaman bahwa kesalahan flashing kernel bisa membuat perangkat bootloop

## Langkah integrasi

1. Clone source kernel perangkat.
2. Jalankan `bash kernel/integrate-kernelsu.sh <path-ke-kernel> <versi-kernelsu-next>`.
3. Pastikan `CONFIG_KSU=y` aktif di defconfig.
4. Build kernel dengan toolchain perangkat.
5. Bungkus `Image`/`Image.gz`/`Image.gz-dtb` menjadi boot image atau AnyKernel3.
6. Flash lewat fastboot/TWRP dan siapkan jalur pemulihan.

## Catatan

Nama konfigurasi dan lokasi driver dapat berbeda antar versi KernelSU-Next.
Periksa dokumentasi upstream sebelum mengubah source kernel.
