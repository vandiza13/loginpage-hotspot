# ARRIFDA.ID — Template Login Page Hotspot MikroTik

Template login page hotspot gaya elegan (referensi: split login krem + ilustrasi
sakura ukiyo-e). Dibuat untuk klien **Anto Aer** — deal Rp70rb, scope: buat
login page saja (voucher saja, tanpa member), pemasangan di MikroTik urusan klien.

## Isi folder (ini yang diunggah ke MikroTik sebagai html-directory)

| File | Fungsi |
|------|--------|
| `login.html` | Halaman utama: form voucher, daftar paket, tombol WhatsApp |
| `alogin.html` | Halaman sukses login, auto-pindah ke status |
| `status.html` | Status koneksi: username, IP, MAC, uptime, sisa waktu, download/upload |
| `logout.html` | Konfirmasi sudah logout + tombol login lagi |
| `error.html` | Menampilkan pesan error `$(error)` |
| `style.css` | Satu file CSS bersama (self-contained, tanpa CDN/font eksternal) |
| `md5.js` | Implementasi MD5 (RFC 1321) untuk login CHAP — sudah dites dengan test vector resmi |
| `img/sakura-portrait.jpg` | Ilustrasi sakura (pohon, pagoda, dermaga, gunung, batu) — versi enhance dari gambar referensi, 1000×968 |
| `img/logo-dark.png` | Logo ARRIFDA.ID versi gelap (dipakai di semua halaman) |

Total folder: ~330 KB — ringan, aman untuk flash router kecil.

## Data asli Anto (sudah terpasang)

| Data | Nilai |
|------|-------|
| Brand | ARRIFDA.ID — "Solusi Internet Anti Lelet" |
| Logo | `img/logo-dark.png` (monogram A + ARRIFDA.ID, dari foto logo yang dikirim Anto) |
| Nomor WhatsApp | 082286755130 (`wa.me/6282286755130`) — tombol beli & chat admin |
| Paket | 6 Jam Rp5.000 / 15 Jam Rp10.000 / 24 Jam Rp15.000 |
| Login | Voucher saja (tanpa tab Member) |

## Alur beli voucher lewat WhatsApp (yang dialami pelanggan)

1. Pelanggan sambung WiFi → halaman login ini muncul.
2. Pelanggan ketuk **"Pilih Paket Internet"** (daftar paket default tertutup,
   ketuk sekali untuk membuka) → ketuk paket, mis. **6 Jam Rp5.000**,
   atau ketuk tombol hijau **"Beli via WhatsApp"**.
3. WhatsApp terbuka otomatis ke nomor **082286755130** dengan pesan sudah
   terisi, mis. *"Halo, saya mau beli paket 6 Jam (Rp5.000) ARRIFDA.ID"* —
   pelanggan tinggal kirim.
4. Anto balas, terima pembayaran, lalu kirim **kode voucher** ke pelanggan.
5. Pelanggan ketik kode voucher di kolom login → **Masuk** → langsung online.
   (Kode voucher = username sekaligus password di hotspot.)

## Cara pasang di MikroTik — tinggal pasang, tidak ada penyesuaian file lagi

1. Di WinBox: **Files** → unggah folder **`hotspot`** ini ke router
   (drag foldernya ke jendela Files). Isinya akan bergabung dengan folder
   `flash/hotspot/` bawaan router dan menggantikan halaman login default
   dengan halaman ARRIFDA.ID ini. Kalau mau aman, backup dulu isi folder
   hotspot bawaan router ke laptop sebelum menimpa.
   Pemetaan file (tujuan di router = `flash/hotspot/`):

   | File kita | Tujuan | Keterangan |
   |-----------|--------|------------|
   | `login.html` | `flash/hotspot/login.html` | menimpa bawaan |
   | `alogin.html` | `flash/hotspot/alogin.html` | menimpa bawaan |
   | `status.html` | `flash/hotspot/status.html` | menimpa bawaan |
   | `logout.html` | `flash/hotspot/logout.html` | menimpa bawaan |
   | `error.html` | `flash/hotspot/error.html` | menimpa bawaan |
   | `md5.js` | `flash/hotspot/md5.js` | menimpa bawaan |
   | `style.css` | `flash/hotspot/style.css` | baru — beda tempat dengan bawaan `css/style.css`, tidak bentrok |
   | `img/logo-dark.png`, `img/sakura-portrait.jpg` | `flash/hotspot/img/` | baru — gabung dengan `passwd.svg` / `user.svg` bawaan |
   | `README.md` | `flash/hotspot/README.md` | baru — hanya petunjuk, diabaikan router |

   File bawaan yang **tidak disentuh dan tetap jalan**: `radvert.html`,
   `redirect.html`, `rlogin.html`, `api.json`, `error.txt`, `favicon.ico`,
   folder `css/` dan `xml/`.
2. **IP → Hotspot → Server Profiles** → pilih profile hotspot → tab **HTML** →
   pastikan **HTML Directory** terisi `hotspot` (ini bawaan router,
   tidak perlu diubah).
3. Pastikan file `md5.js` ikut terunggah (dibutuhkan saat CHAP aktif).
4. **WAJIB supaya tombol WhatsApp bisa dibuka SEBELUM login:** saat pelanggan
   masih di halaman login, dia belum punya internet — jadi link WhatsApp
   tidak akan terbuka kecuali domain WhatsApp diizinkan lewat Walled Garden.
   Di terminal WinBox jalankan:
   ```
   /ip hotspot walled-garden add dst-host=wa.me
   /ip hotspot walled-garden add dst-host=api.whatsapp.com
   /ip hotspot walled-garden add dst-host=*.whatsapp.com
   /ip hotspot walled-garden add dst-host=*.whatsapp.net
   ```
   (`wa.me` itu link singkatnya; saat diklik dia dialihkan ke
   `api.whatsapp.com`, jadi keduanya harus diizinkan.)
   **Cara tes:** dari HP yang BELUM login, sambung ke WiFi hotspot, ketuk
   "Beli via WhatsApp" — WhatsApp harus langsung terbuka ke chat Anto.
   Kalau malah muncul halaman error / tidak bisa dibuka, berarti Walled
   Garden belum aktif — ulangi langkah 4.
5. Buat user voucher di **IP → Hotspot → Users** (atau User Manager):
   username = kode voucher, password = kode voucher yang sama
   (halaman login mengirim password = kode voucher).
6. Tes login: sambungkan HP ke WiFi hotspot, halaman login ini harus muncul.
   Masukkan kode voucher → harus langsung online.

## Kalau ada masalah

| Gejala | Penyebab & solusi |
|--------|-------------------|
| Tombol WhatsApp tidak bisa dibuka sebelum login | Walled Garden belum ditambahkan — ulangi langkah 4 di atas |
| Kode voucher ditolak / "invalid username or password" | User voucher belum dibuat, atau password beda dengan username — cek langkah 5 |
| Halaman login tidak muncul saat sambung WiFi | File belum masuk ke folder `hotspot` router, atau HTML Directory di Server Profile bukan `hotspot` — cek langkah 1 dan 2 |
| Setelah login langsung logout / halaman status tidak tampil | Cek `md5.js` sudah terunggah (langkah 3); kalau hotspot pakai PAP saja, file ini tidak dipakai |

## Catatan teknis

- Variabel `$(...)` (mis. `$(link-login-only)`, `$(chap-id)`, `$(error)`)
  diisi otomatis oleh RouterOS — di luar router tampil mentah, itu wajar.
- Semua halaman sengaja ditulis **tanpa `$(if ...)` di dalam JavaScript**
  dan tanpa kode mentah yang terlihat — jadi halaman tetap tampil bersih
  saat dibuka di browser biasa, dan jalan normal di MikroTik.
- Tidak ada font/CDN eksternal: semua aset lokal, halaman tetap tampil
  penuh walau pelanggan belum login (belum ada internet).
- Login CHAP: password di-hash MD5 di browser sebelum dikirim
  (`submitLogin` di `login.html`); kalau hotspot pakai PAP (tanpa CHAP),
  form dikirim biasa — dua-duanya didukung otomatis.
