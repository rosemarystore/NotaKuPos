# NotaKu POS v0.3.1 — Multi-user, Multi-device, Offline-first

Pembaruan dari v0.2.1. Proyek mempertahankan halaman dashboard, kasir toko/PPOB, katalog, stok, riwayat, pratinjau/cetak struk, printer Bluetooth, backup/restore, IndexedDB dan PWA.

## Pembaruan v0.3.1
- Halaman PPOB kini memiliki ringkasan nominal layanan + biaya admin di bagian paling bawah.
- Input uang diterima, tombol uang pas/nominal cepat, dan perhitungan kembalian otomatis.
- Tombol Pratinjau Nota PPOB berada di bawah formulir untuk semua kategori PPOB.
- Nota PPOB menampilkan nominal total, uang diterima, dan kembalian; data tersebut juga dikirim ke cetak Bluetooth.

## Fitur baru
- Halaman autentikasi Supabase: daftar dan masuk dengan email/password.
- Pemilik membuat satu toko dan dapat membuat kode undangan satu kali pakai.
- Karyawan mendaftar/masuk dengan akun sendiri, lalu memasukkan kode untuk bergabung sebagai kasir.
- Produk, stok, pengaturan dan riwayat toko disimpan sebagai satu dokumen data cloud bersama.
- Data lokal tetap disimpan di IndexedDB/localStorage; perubahan lokal didorong ke cloud ketika online.
- Perubahan cloud dikirim ke perangkat lain melalui Supabase Realtime.
- Jika Supabase belum dikonfigurasi, aplikasi tetap dapat digunakan dalam mode lokal satu perangkat.

## Konfigurasi Supabase (wajib untuk login dan sinkronisasi)
1. Buat proyek di Supabase.
2. Buka `supabase-config.js` dan isi:
   - `NOTAKU_SUPABASE_URL` dengan Project URL.
   - `NOTAKU_SUPABASE_ANON_KEY` dengan anon/public/publishable key.
3. Jangan pernah memasukkan `service_role` key atau password database ke file frontend.
4. Buka Supabase Dashboard → SQL Editor, lalu jalankan seluruh isi `supabase-schema.sql`.
5. Di Authentication → URL Configuration, masukkan URL hosting aplikasi ke Site URL dan Redirect URLs.
6. Untuk alur daftar yang lebih cepat, pemilik proyek dapat menonaktifkan email confirmation. Jika email confirmation tetap aktif, pengguna perlu mengonfirmasi email lalu masuk; nama toko pemilik disimpan sementara di browser sampai login pertama.
7. Aktifkan Realtime untuk tabel `public.notaku_store_data` (Database → Replication). Jika diperlukan, jalankan: `alter publication supabase_realtime add table public.notaku_store_data;`.
8. Deploy seluruh file proyek ke hosting HTTPS. Refresh aplikasi/PWA pada perangkat setelah deploy.

## Cara penggunaan
- Pemilik: daftar akun dengan nama dan nama toko. Setelah login, buka Lainnya → Akun & anggota toko → Buat kode.
- Kasir: daftar akun sendiri, masuk, lalu masukkan kode undangan dari pemilik di layar autentikasi.
- Satu kode undangan hanya dapat digunakan sekali. Pemilik dapat membuat kode baru untuk karyawan berikutnya.
- Gunakan akun yang sama pada perangkat lain untuk mengakses toko yang sama.

## Keamanan dan batasan rilis
- Supabase Auth menangani kata sandi; aplikasi tidak menyimpan password sendiri.
- Row Level Security membatasi akses toko hanya untuk anggota toko tersebut. RPC untuk membuat toko/undangan dan bergabung memvalidasi pengguna di sisi database.
- Peran owner/cashier dicatat di database. Pada rilis ini, owner-only enforcement berlaku untuk pembuatan kode undangan; granular permission untuk setiap modul kasir/katalog/laporan belum diterapkan sebagai kebijakan terpisah.
- Data aplikasi disinkronkan sebagai satu dokumen JSON. Jika dua perangkat mengubah data yang sama hampir bersamaan, sinkronisasi menggunakan pola pembaruan terakhir-menang; tidak ada penggabungan transaksi tingkat-record atau resolusi konflik lanjutan. Hindari mengedit data katalog/backup secara bersamaan dari beberapa perangkat.
- Mode offline menyimpan perubahan lokal dan mencoba mengirimkannya saat online kembali. Perangkat offline tidak menerima perubahan perangkat lain sampai tersambung kembali.
- Supabase project dan kredensial milik pengguna diperlukan untuk mengaktifkan layanan cloud. ZIP ini tidak berisi kredensial atau proyek Supabase yang sudah aktif.
- Uji perangkat Android fisik, printer Bluetooth, dan uji beban multi-pengguna belum dilakukan.

## Menjalankan
Unggah seluruh isi folder ini ke hosting HTTPS/GitHub Pages. Untuk PWA, Web Bluetooth dan service worker, gunakan HTTPS atau localhost.
