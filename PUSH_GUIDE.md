# Panduan Push ke GitHub

## 1. Ekstrak ZIP

Ekstrak `KaellSU-github-ready.zip`. Di dalamnya ada folder `KaellSU-repo`.
Jangan upload ZIP-nya langsung jika ingin GitHub Actions berjalan.

## 2. Buat repositori kosong

1. Buka https://github.com
2. Klik tombol + di kanan atas, pilih New repository
3. Nama: KaellSU
4. Pilih Public atau Private
5. Jangan centang Add a README file
6. Klik Create repository

## 3. Push lewat terminal

Masuk ke folder hasil ekstrak:

```bash
cd KaellSU-repo
```

Lalu jalankan:

```bash
git init
git add .
git commit -m "KaellSU initial"
git branch -M main
git remote add origin https://github.com/USERNAME/KaellSU.git
git push -u origin main
```

Ganti USERNAME dengan username GitHub kamu.

## 4. Jika diminta password

Gunakan Personal Access Token, bukan password akun.

1. GitHub -> Settings -> Developer settings
2. Personal access tokens -> Tokens (classic)
3. Generate new token
4. Centang scope repo
5. Copy token dan gunakan sebagai password saat git push

## 5. Push tanpa terminal

Pakai GitHub Desktop:

1. Install GitHub Desktop
2. File -> Add local repository
3. Pilih folder KaellSU-repo
4. Klik Publish repository
5. Pilih nama dan visibilitas
6. Publish

## 6. Cek Actions

Setelah push:

1. Buka repo di GitHub
2. Klik tab Actions
3. Workflow Build KaellSU Manager akan berjalan otomatis
4. Buka workflow yang selesai
5. Unduh artifact KaellSU-debug

## 7. Buat Release

Untuk membuat APK release bertanda tangan:

1. Buat keystore:

```bash
bash scripts/generate-keystore.sh
base64 -w0 kaellsu-release.keystore
```

2. Tambahkan repository secrets:

- KAELLSU_KEYSTORE_BASE64
- KAELLSU_STORE_PASSWORD
- KAELLSU_KEY_ALIAS
- KAELLSU_KEY_PASSWORD

3. Push tag:

```bash
git tag v0.1.0
git push origin v0.1.0
```

4. Workflow Release KaellSU akan membuat GitHub Release dan mengunggah APK.

## Catatan

- Pastikan folder .github ikut terunggah.
- Jangan commit file keystore.
- Build kernel membutuhkan source kernel perangkat dan konfigurasi defconfig.
