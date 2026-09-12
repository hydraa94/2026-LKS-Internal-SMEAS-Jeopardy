# LKS Internal 2026 - SMKN 1 Surabaya Cyber Security

Repository soal CTF untuk kompetisi LKS Internal SMKN 1 Surabaya 2026.

## Struktur Soal

Setiap soal dibuat di folder kategori masing-masing, dengan nama folder `judul-soal` (kebab-case):

```
kategori/judul-soal/
 ├─ dist/              # File yang di-zip & diberikan ke peserta
 ├─ src/               # Source code / file asli soal
 ├─ writeup/
 │   └─ README.md      # Solusi & PoC (tidak dilihat peserta)
 └─ challenge.yml       # Metadata soal
```

> Template `challenge.yml` tersedia di root repo — copy ke setiap folder soal dan isi sesuai kebutuhan.

Jika soal butuh deployment (web service, DB, dll), tambahkan `Dockerfile` dan/atau `docker-compose.yml` pada root folder challenge.

## Kategori

`web` · `reverse` · `crypto` · `forensics` · `pwn` · `misc`

## Guidelines

1. **Naming**: kebab-case, contoh `sql-injection-basics`
2. **Flag**: format `LKS{...}`
3. **Difficulty**: realistis sesuai kompleksitas soal
4. **Writeup**: wajib ada solusi lengkap di `writeup/`
5. **Testing**: pastikan flag & hints sudah benar sebelum submit
6. **Attachment**: semua file untuk peserta wajib ada di `dist/`