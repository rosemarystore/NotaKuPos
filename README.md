# NotaKu POS v0.4.0 — Login Owner & Karyawan, RBAC Jabatan, Void & Keamanan PIN/Fingerprint

Pembaruan besar dari v0.3.3 dengan sistem autentikasi terpisah untuk **Owner** dan **Karyawan**, kontrol hak akses berbasis jabatan, penyederhanaan input nota, navigasi tombol kembali, serta verifikasi keamanan berlapis.

## Pembaruan Utama v0.4.0
1. **Halaman Login Wajib (Owner & Karyawan):**
   - Sebelum masuk ke halaman utama kasir, pengguna wajib masuk melalui halaman login dengan pilihan tipe **Login Owner** atau **Login Karyawan**.
   - **Owner** dapat mendaftar secara umum menggunakan **Email atau Nomor HP** dan password.
   - **Karyawan** tidak bisa mendaftar sendiri; akun & password karyawan hanya dibuatkan oleh **Owner** di menu *Pengaturan → Karyawan & Akses*, dan karyawan dapat mengubah password-nya sendiri di menu *Pengaturan*.
2. **Hak Akses Menu Berdasarkan Peran & Jabatan:**
   - **Owner** memiliki akses penuh ke seluruh menu dan pengaturan toko.
   - **Karyawan** secara default hanya dapat mengakses **Kasir**, **Stok & Produk**, dan **Laporan & Riwayat** (serta ubah password/PIN sendiri).
   - **Akses Penuh Karyawan Tertentu:** Owner dapat menentukan jabatan khusus atau mencentang opsi **Akses Penuh Semua Menu** bagi karyawan yang ditunjuk.
3. **Akun Percobaan Owner Siap Pakai:**
   - Username / No. HP: `081918431144`
   - Password: `11223344`
   - Tipe Login: **Owner**
4. **Box Isian Nota Kosong Siap Ketik:**
   - Seluruh contoh nilai bawaan pada kolom isian nota (Toko maupun PPOB/PLN) dikosongkan dan diganti *placeholder* agar kasir langsung mengetik tanpa perlu menghapus contoh tulisan terlebih dahulu.
5. **Bar Tombol Kembali di Setiap Perpindahan Menu:**
   - Setiap masuk ke menu baru, tampil bar tombol **← Kembali ke Halaman Sebelumnya** di bagian atas area kerja.
6. **Verifikasi PIN / Fingerprint Sebelum Menghapus PIN atau Menonaktifkan Fingerprint:**
   - Sebelum menghapus PIN atau menonaktifkan biometrik fingerprint di Pengaturan, pengguna wajib memverifikasi **PIN saat ini** atau **Fingerprint** yang aktif.
7. **Fitur v0.3.3 Tetap Dipertahankan:**
   - Pembatalan transaksi (**Void**) dengan alasan & jejak audit, reset PIN kasir oleh Owner, penyesuaian stok & laporan, serta ekspor struk **JPG**.

## Upload ke Server
Unggah seluruh isi folder atau file `NotaKu-POS-v0.4.0-JPG.zip` ke server hosting HTTPS / GitHub Pages.
