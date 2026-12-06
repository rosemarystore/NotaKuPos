# NotaKu POS v0.3.3 — Multi-user, Multi-device, Offline-first

Pembaruan dari v0.3.2. Proyek mempertahankan dashboard, kasir toko/PPOB, katalog, stok, riwayat, pratinjau/cetak struk, printer Bluetooth, ekspor struk JPG, backup/restore, IndexedDB, Supabase sinkronisasi, dan PWA/Capacitor.

## Pembaruan v0.3.3
- **Pembatalan Transaksi (Void):** Transaksi yang salah tidak dihapus permanen, melainkan ditandai sebagai **VOID** dengan alasan pembatalan dan jejak audit.
- **Hak Pembatalan:** Pemilik (`owner`) selalu dapat melakukan Void; kasir (`cashier`) hanya dapat melakukan Void jika diberi izin oleh pemilik (`allowCashierVoid`).
- **Verifikasi PIN atau Fingerprint:** Sebelum membatalkan transaksi, sistem mewajibkan alasan pembatalan serta verifikasi **PIN (4–6 digit)** atau **Fingerprint (WebAuthn)** dengan pembatasan percobaan salah PIN.
- **Manajemen PIN di Pengaturan:** Tambah PIN, ubah PIN, dan daftarkan/nonaktifkan fingerprint melalui menu **Pengaturan → Keamanan & PIN**.
- **Reset PIN Kasir oleh Pemilik:** Pemilik dapat mereset PIN kasir (mengosongkan atau menetapkan PIN reset sementara) dan mencatatnya di riwayat aktivitas.
- **Riwayat Aktivitas & Audit:** Mencatat pembatalan transaksi, perubahan PIN, izin kasir, dan reset PIN kasir.
- **Penyesuaian Stok & Laporan:** Void pada transaksi toko mengembalikan stok produk dan mencatat mutasi stok `Void transaksi`; transaksi VOID dikecualikan dari penjualan aktif dan jumlah transaksi aktif pada laporan/dashboard.
- **Ekspor Struk JPG:** Fitur simpan/ekspor struk ke format JPG tetap dipertahankan.

## Menjalankan & Upload ke Server
Unggah seluruh isi folder atau file `NotaKu-POS-v0.3.3-JPG.zip` ke server hosting HTTPS / GitHub Pages, lalu jalankan SQL skema Supabase jika menggunakan sinkronisasi cloud.
