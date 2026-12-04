# NotaKu POS v0.2.0 — POS Universal Offline

Pembaruan dari v0.1.3 dengan fokus universal, offline-first, dan desain modern.

## Fitur
- Navigasi utama: Dashboard, Kasir, Produk, Transaksi, dan Lainnya.
- Dashboard ringkasan penjualan harian, jumlah transaksi, nilai stok indikatif, katalog, aktivitas terbaru, dan peringatan stok.
- Kasir toko dan PPOB serta pratinjau/cetak struk dan printer Bluetooth tetap dipertahankan.
- Katalog produk/jasa mendukung harga jual, harga modal, dan stok awal.
- Penyimpanan IndexedDB lokal dengan kompatibilitas dan fallback localStorage untuk data lama.
- Backup dan restore JSON tetap tersedia.
- PWA service worker cache-first untuk aset, dengan fallback offline untuk navigasi.

## Pembaruan data
Saat pertama dijalankan, NotaKu membaca data IndexedDB. Jika database baru belum ada, data dari localStorage versi sebelumnya digunakan sebagai sumber awal dan dimigrasikan ke struktur data v0.2.0. Jangan menghapus data browser sebelum mengekspor backup.

## Catatan
- Data tetap berada pada perangkat/browser ini; belum ada sinkronisasi antar perangkat.
- Layanan PPOB yang memerlukan verifikasi penyedia tetap membutuhkan koneksi internet.
- Nilai stok pada dashboard bersifat indikatif; mutasi stok otomatis, pembelian, retur, dan laporan laba-rugi penuh belum diaktifkan pada rilis ini.
- Untuk pengalaman offline terbaik, buka aplikasi sekali saat online agar aset eksternal yang dipakai UI dapat masuk cache.

## Menjalankan
Unggah seluruh isi folder ini ke hosting HTTPS/GitHub Pages, atau jalankan melalui server lokal. PWA dan Web Bluetooth memerlukan secure context (HTTPS atau localhost).
