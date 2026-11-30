# Kurikulum SD

Aplikasi web untuk membantu pengembangan Kurikulum Satuan Pendidikan (KSP) Sekolah Dasar. Aplikasi menggunakan HTML, CSS, dan JavaScript, serta dapat dibuka melalui browser modern.

## Fitur utama

- Panduan interaktif delapan tahap pengembangan KSP.
- Analisis konteks dan identitas satuan pendidikan.
- Perumusan visi, misi, dan tujuan.
- Pemilihan dimensi profil lulusan.
- Pengorganisasian pembelajaran intrakurikuler, kokurikuler, dan ekstrakurikuler.
- Simulasi struktur dan alokasi JP kelas I–VI.
- Perencanaan pembelajaran CP, TP, ATP, metode, media, dan asesmen.
- Penyusunan jadwal mingguan serta rangkuman draf KSP yang dapat disalin atau diunduh.

## Menjalankan aplikasi

Buka alamat GitHub Pages setelah publikasi aktif: `https://ahksd.github.io/kurikulum-sd-interaktif/`.

Untuk menjalankan secara lokal, unduh repository sebagai ZIP, ekstrak seluruh folder, lalu buka `index.html` di browser modern. Jangan memisahkan file `assets/app-source.html.gz` dari foldernya. Pada paket ZIP yang disertakan, `app-source.html` adalah versi source yang dapat diedit; setelah diubah, buat ulang `assets/app-source.html.gz` agar perubahan tampil pada aplikasi. Browser perlu mendukung `DecompressionStream` (Chrome, Edge, Firefox, dan Safari versi modern).

## Struktur repository

```text
kurikulum-sd-interaktif/
├── index.html                 # loader aplikasi
├── app-source.html             # source HTML yang dapat diedit
├── assets/app-source.html.gz # source aplikasi terkompresi untuk runtime
├── manifest.webmanifest
├── sw.js
├── .nojekyll
└── README.md
```

## GitHub Pages

1. Buka **Settings → Pages**.
2. Pilih **Deploy from a branch**.
3. Pilih branch `main` dan folder `/ (root)`, lalu klik **Save**.
4. Periksa status publikasi pada tab **Actions** atau bagian **Pages**.

## Catatan penggunaan dan batasan

- Aplikasi merupakan alat bantu penyusunan dan simulasi awal; hasilnya perlu ditelaah dan disahkan oleh satuan pendidikan.
- Pengguna perlu memeriksa kembali regulasi, struktur alokasi waktu, dan rumusan CP resmi yang berlaku.
- Teks CP resmi tidak dibuat otomatis; pengguna memasukkan rumusan CP dari dokumen resmi.
- Penyimpanan belum menggunakan akun, basis data, atau sinkronisasi cloud. Penanda tahap tertentu disimpan pada browser/perangkat yang digunakan.
- Belum tersedia kolaborasi multiuser, generator jadwal otomatis, pemeriksaan benturan guru/ruang, integrasi GenAI, maupun fitur AR/VR berbasis kamera.
- Aplikasi tidak menggantikan dokumen kebijakan atau keputusan resmi satuan pendidikan.

## Rujukan regulasi yang digunakan dalam prototipe

1. Permendikdasmen Nomor 13 Tahun 2025 tentang perubahan atas Permendikbudristek Nomor 12 Tahun 2024 tentang Kurikulum.
2. Keputusan Kepala BSKAP Nomor 046/H/KR/2025 tentang Capaian Pembelajaran pada PAUD, Pendidikan Dasar, dan Pendidikan Menengah.

Periksa status keberlakuan dan dokumen resmi terbaru sebelum menggunakan hasil aplikasi sebagai dasar keputusan sekolah.


## v2.4 Cloud draft storage
See `README-v2.4.md` and run `supabase-schema.sql` in Supabase SQL Editor before enabling cloud drafts.
