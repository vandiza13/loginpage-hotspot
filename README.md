# ARRIFDA.ID — Template Login Page Hotspot MikroTik

Template login page hotspot gaya elegan (split krem + ilustrasi sakura ukiyo-e)
untuk **ARRIFDA.ID**, mendukung **RouterOS v6 & v7** (HTTP-CHAP maupun HTTP-PAP),
100% self-contained tanpa CDN, font, atau link eksternal.

## Struktur Folder

```text
loginpage-hotspot/
├── login.html              # Halaman login voucher (CHAP + PAP)
├── alogin.html             # Halaman sukses login, auto-pindah ke status.html
├── status.html             # Status koneksi (uptime, sisa waktu/kuota, download/upload, logout hapus cookie)
├── logout.html             # Konfirmasi sudah logout + tombol login lagi
├── error.html              # Halaman fatal error hotspot
├── style.css               # CSS responsif mobile & desktop (self-contained)
├── md5.js                  # MD5 RFC 1321 binary-safe khusus CHAP MikroTik
├── img/
│   ├── logo-dark.png       # Logo ARRIFDA.ID
│   └── sakura-portrait.jpg # Ilustrasi sakura ukiyo-e
├── install-arrifda.rsc     # Script install otomatis via WinBox Terminal
└── README.md               # Dokumentasi pemasangan
```

Total ukuran aset hotspot: ~299 KB — ringan untuk router dengan flash kecil (16 MB).

## Alur Pelanggan

1. Pelanggan sambung ke WiFi → halaman `login.html` muncul otomatis.
2. Masukkan **username** dan **password** voucher → klik **Masuk**.
3. Jika benar → `alogin.html` tampil ~2 detik lalu otomatis masuk ke `status.html`.
4. Jika salah (atau voucher habis / sudah dipakai di perangkat lain) → `login.html`
   menampilkan kotak error merah (username tetap terisi agar tidak perlu mengetik ulang).
5. Jika klik **Logout** di `status.html` → cookie login ikut dihapus (`erase-cookie=on`)
   sehingga pelanggan bisa langsung ganti voucher lain.

---

## Cara Pasang di MikroTik

### Cara 1 — Upload Langsung via WinBox (Disarankan / Bisa Tanpa Internet di Router)

1. Buka **WinBox → Files**, cek lokasi folder hotspot bawaan router:
   - Router tipe flash (hAP lite, hAP ac2, RB941, RB951, GR3, dll.): `flash/hotspot/`
   - Router tipe NAND/eMMC/CHR/x86 (RB4011, RB5009, CCR, CHR): `hotspot/`
   *(Opsional: backup dulu folder bawaan sebelum menimpa.)*
2. Drag & drop file berikut ke dalam folder hotspot router (`flash/hotspot/` atau `hotspot/`):
   - `login.html`, `alogin.html`, `status.html`, `logout.html`, `error.html`, `style.css`, `md5.js`
   - Folder `img/` (berisi `logo-dark.png` dan `sakura-portrait.jpg`)
   File bawaan lain seperti `redirect.html`, `rlogin.html`, `radvert.html`, `error.txt`, `api.json`, `favicon.ico` biarkan tetap ada.
3. Pastikan di **IP → Hotspot → Server Profiles → tab General/HTML**, **HTML Directory** mengarah ke folder hotspot tersebut (`flash/hotspot` atau `hotspot`).

### Cara 2 — Otomatis via Terminal (`install-arrifda.rsc`)

*Syarat: Perubahan file terbaru sudah di-push ke branch `main` repo GitHub, dan router memiliki koneksi internet.*

1. Buka **WinBox → New Terminal**.
2. Salin & tempel seluruh isi [`install-arrifda.rsc`](install-arrifda.rsc) lalu tekan **Enter**.
3. Script akan otomatis mendeteksi folder `flash/hotspot` atau `hotspot` lalu mengunduh seluruh file (termasuk folder `img/`).

---

## Troubleshooting

| Gejala | Penyebab & Solusi |
|--------|-------------------|
| Gambar logo / background tidak muncul | Pastikan folder `img/` beserta `logo-dark.png` dan `sakura-portrait.jpg` sudah ikut terunggah di dalam folder hotspot |
| Login selalu ditolak padahal voucher benar | Pastikan `md5.js` versi terbaru ikut terunggah, dan user voucher sudah dibuat di **IP → Hotspot → Users** |
| Setelah Logout langsung masuk lagi | Pastikan `status.html` versi terbaru sudah terpasang (membawa parameter `erase-cookie=on`) |
