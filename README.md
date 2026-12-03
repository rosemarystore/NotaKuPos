# NotaKu POS v0.1.2 — Aplikasi Kasir Toko & Loket PPOB

Pembaruan **v0.1.2** (Perbaikan menyeluruh sesuai analisis keamanan, PWA, dan kestabilan):
- **Validasi & Migrasi `localStorage` dalam `try/catch`**: Menangani JSON rusak, migrasi skema versi lama, serta kuota penyimpanan penuh / *private mode* dengan notifikasi pengguna tanpa membuat aplikasi *crash*.
- **Perlindungan Anti-XSS (`escapeHTML` & Snapshot Terstruktur)**: Semua input pengguna (nama toko, pelanggan, katalog, riwayat, dan impor backup) disanitasi sebelum dirender ke DOM, dan riwayat transaksi tidak lagi menyimpan/mengeksekusi HTML mentah.
- **Service Worker *Network-First* (`sw.js`)**: Permintaan halaman/navigasi (`index.html`) kini menggunakan strategi *network-first* dengan versi cache terbaru (`notaku-pos-v0.1.2-cache`) sehingga pembaruan dari GitHub Pages langsung aktif.
- **Validasi Angka Ketat**: Membatasi `qty` minimal `1` serta harga, diskon, pajak, dan pembayaran minimal `0` baik pada atribut HTML maupun seluruh fungsi kalkulasi JavaScript.
- **Validasi Struktur Impor Backup JSON**: Memeriksa tipe data dan struktur `settings`, `catalog`, serta `history` sebelum memulihkan data.
- **Fallback CSS Offline & Ikon PWA PNG**: Menambahkan gaya dasar internal jika CDN Tailwind tidak terjangkau saat offline, serta menyertakan `icon-192.png` dan `icon-512.png` di `manifest.json`.
- **Aksesibilitas Viewport**: Menghapus pembatasan `user-scalable=no` dan `maximum-scale=1.0` agar pengguna tetap dapat melakukan *zoom* di perangkat seluler.
