# NotaKu POS v0.1 — Aplikasi Kasir Toko & Loket PPOB

Aplikasi kasir berbasis web progresif (**PWA**) yang ringan, cepat, mendukung mode **offline**, dan terhubung langsung ke **Printer Thermal Bluetooth (ESC/POS)** maupun printer standar (PDF/A4/A5).

## Fitur Utama
- **Mode Nota Toko / Kasir**: Katalog menu cepat, tambah item manual, diskon (Rp/%), pajak/PPN (%), metode bayar, dan kalkulator kembalian otomatis.
- **Mode Nota PPOB / Loket**:
  - **Tagihan Listrik PLN**: Format struk resmi lengkap (`ID TRX`, `ID Pelanggan`, `NAMA`, `TARIF DAYA`, `BULAN`, `PERIODE`, `STAND MTR`, `TAGIHAN`, `ADM LOKET`, `TOTAL BYR`, dan 32-digit `Serial Number`).
  - **Token Listrik PLN**: Generator/input 20-digit token stroom + kWh.
  - **Pulsa & Paket Data, PDAM / BPJS / Internet, Transfer & E-Wallet**.
- **Jam Transaksi Otomatis (*Live Clock*) & Manual**: Berjalan otomatis setiap detik dan bisa disesuaikan manual kapan saja.
- **Cetak Multi-Printer**: Mendukung cetak langsung ke printer thermal Bluetooth (`58mm` / `80mm`) via Web Bluetooth ESC/POS maupun dialog cetak sistem (`A5` / `A4` / `PDF`).
- **Offline-Ready & Installable (PWA)**: Dapat diinstal langsung di HP Android, iPhone, dan komputer tanpa Play Store / App Store.

---

## Cara Upload ke GitHub & Aktifkan GitHub Pages (Hosting Gratis HTTPS)
1. **Ekstrak** file `notaku_pos_v0.1_github.zip` ini di HP atau komputer Anda.
2. Buka [GitHub.com](https://github.com) lalu login ke akun Anda.
3. Klik ikon **`+`** di pojok kanan atas -> pilih **New repository**.
4. Isi nama repositori, misalnya: `notaku-pos` -> pilih **Public** -> klik **Create repository**.
5. Pada halaman repositori baru, klik link **uploading an existing file**.
6. Pilih dan seret (*drag & drop*) **semua file** di dalam folder hasil ekstrak (`index.html`, `manifest.json`, `sw.js`, `icon.svg`, `capacitor.config.json`, `README.md`, `.nojekyll`, `.gitignore`) ke area upload GitHub -> klik **Commit changes**.
7. Masuk ke menu **Settings** -> **Pages** (di bilah kiri).
8. Pada bagian **Build and deployment > Branch**, pilih **`main`** (folder **`/ (root)`**) lalu klik **Save**.
9. Tunggu 1–2 menit hingga muncul alamat website Anda, misalnya:  
   `https://username-anda.github.io/notaku-pos/`
10. Buka alamat tersebut di **Google Chrome** (Android/Windows) atau **Safari** (iPhone), lalu ketuk tombol **`+ Install App`** atau pilih **"Tambahkan ke Layar Utama" (Add to Home Screen)**.
