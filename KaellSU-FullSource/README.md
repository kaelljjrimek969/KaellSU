# KaellSU Full Source Setup

Jalankan di Codespace dari folder repo kosong:

```bash
bash setup-full-kaellsu.sh
```

Script akan:

1. Clone seluruh source KernelSU-Next.
2. Menyalin kernel, manager, userspace, docs, dan workflow.
3. Mengganti nama aplikasi menjadi KaellSU.
4. Menambahkan workflow build manager.

Setelah selesai:

```bash
git add .
git commit -m "KaellSU full source"
git push --force origin main
```
