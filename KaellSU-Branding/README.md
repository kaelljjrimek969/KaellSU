# KaellSU Branding Pack

Jalankan dari root repo hasil fork:

```bash
unzip KaellSU-Branding.zip
bash apply-branding.sh
```

Yang diubah:

- applicationId menjadi dev.kaellsu.manager
- Nama aplikasi menjadi KaellSU
- Ikon launcher semua densitas
- Ikon adaptive foreground

Build:

```bash
cd manager
./gradlew :app:assembleRelease
```
