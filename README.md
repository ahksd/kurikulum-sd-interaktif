# Kurikulum SD

Aplikasi web statis untuk membantu pengguna menyusun kerangka **Kurikulum Satuan Pendidikan (KSP) Sekolah Dasar** secara bertahap. Aplikasi dibuat dengan HTML, CSS, dan JavaScript sehingga dapat dijalankan langsung melalui browser tanpa proses build atau instalasi dependensi.

## Fitur utama

- Panduan interaktif delapan tahap pengembangan KSP.
- Analisis konteks dan identitas satuan pendidikan.
- Perumusan visi, misi, dan tujuan.
- Pemilihan dimensi profil lulusan.
- Pengorganisasian pembelajaran intrakurikuler, kokurikuler, dan ekstrakurikuler.
- Simulasi struktur dan alokasi JP kelas I–VI.
- Perencanaan pembelajaran CP, TP, ATP, metode, media, dan asesmen.
- Penyusunan jadwal mingguan.
- Daftar pemeriksaan dan rangkuman draf KSP yang dapat disalin atau diunduh.
- Dukungan PWA dasar untuk pemasangan melalui browser pada hosting HTTPS.

## Menjalankan secara lokal

1. Unduh atau clone repository ini.
2. Buka file `index.html` menggunakan browser modern.
3. Untuk menguji fitur PWA/service worker, jalankan melalui server lokal atau hosting HTTPS. Service worker tidak aktif ketika file dibuka melalui protokol `file://`.

## Publikasi dengan GitHub Pages

Repository ini menggunakan branch `main`. Seluruh berkas aplikasi disimpan pada direktori utama repository.

1. Buka **Settings → Pages** pada repository.
2. Pada **Build and deployment**, pilih **Deploy from a branch**.
3. Pilih branch `main` dan folder `/ (root)`, lalu klik **Save**.
4. Setelah workflow Pages selesai, alamat situs akan tampil pada bagian Pages. Untuk repository ini, alamat yang diharapkan adalah `https://ahksd.github.io/kurikulum-sd-interaktif/`.

## Struktur berkas

```text
kurikulum-sd-interaktif/
├── index.html
├── manifest.webmanifest
├── sw.js
├── .nojekyll
└── README.md
```

## Catatan penggunaan dan batasan

- Aplikasi ini merupakan alat bantu penyusunan dan simulasi awal; hasilnya perlu ditelaah dan disahkan oleh satuan pendidikan.
- Pengguna perlu memeriksa kembali regulasi, struktur alokasi waktu, dan rumusan CP resmi yang berlaku.
- Teks CP resmi tidak dibuat otomatis oleh aplikasi; pengguna memasukkan rumusan CP dari dokumen resmi.
- Penyimpanan data belum menggunakan akun, basis data, atau sinkronisasi cloud. Penanda tahap tertentu disimpan pada browser/perangkat yang digunakan.
- Belum tersedia kolaborasi multiuser, generator jadwal otomatis, pemeriksaan benturan guru/ruang, integrasi GenAI, maupun fitur AR/VR berbasis kamera.
- Aplikasi tidak menggantikan dokumen kebijakan atau keputusan resmi satuan pendidikan.

## Rujukan regulasi yang digunakan dalam prototipe

1. Permendikdasmen Nomor 13 Tahun 2025 tentang perubahan atas Permendikbudristek Nomor 12 Tahun 2024 tentang Kurikulum.
2. Keputusan Kepala BSKAP Nomor 046/H/KR/2025 tentang Capaian Pembelajaran pada PAUD, Pendidikan Dasar, dan Pendidikan Menengah.

Periksa status keberlakuan dan dokumen resmi terbaru sebelum menggunakan hasil aplikasi sebagai dasar keputusan sekolah.
```
