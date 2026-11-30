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
├── install-arrifda.rsc     # Script install 1 baris (aman untuk MikroTik HP & WinBox PC)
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

## Cara Pasang di MikroTik (ROS v6 & v7)

### Cara 1 — Terminal 1 Baris (Bisa Copas dari Aplikasi MikroTik HP maupun WinBox PC)

*Syarat: MikroTik menyala dan terhubung ke internet.*

Buka **Terminal** di aplikasi MikroTik HP (atau **WinBox → New Terminal**), salin & tempel **1 baris** berikut lalu tekan **Enter**:

```mikrotik
{ /tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/install-arrifda.rsc" dst-path="install-arrifda.rsc" check-certificate=no; :delay 1s; /import file-name="install-arrifda.rsc"; /file remove "install-arrifda.rsc" }
```

Atau langsung salin seluruh isi [`install-arrifda.rsc`](install-arrifda.rsc) (juga sudah format 1 baris murni, tanpa file sementara).

### Cara 2 — Upload Langsung via WinBox → Files (Tanpa Internet di Router)

1. Buka **WinBox → Files**, cek lokasi folder hotspot bawaan router:
   - Router tipe flash (hAP lite, hAP ac2, RB941, RB951, GR3, dll.): `flash/hotspot/`
   - Router tipe NAND/eMMC/CHR/x86 (RB4011, RB5009, CCR, CHR): `hotspot/`
2. Drag & drop 7 file (`login.html`, `alogin.html`, `status.html`, `logout.html`, `error.html`, `style.css`, `md5.js`) dan folder `img/` ke dalam folder hotspot router.
3. Pastikan di **IP → Hotspot → Server Profiles**, **HTML Directory** mengarah ke folder hotspot tersebut.

---

## Troubleshooting

| Gejala | Penyebab & Solusi |
|--------|-------------------|
| Gambar logo / background tidak muncul | Pastikan folder `img/` beserta `logo-dark.png` dan `sakura-portrait.jpg` sudah ikut terunggah di dalam folder hotspot |
| Login selalu ditolak padahal voucher benar | Pastikan `md5.js` versi terbaru ikut terunggah, dan user voucher sudah dibuat di **IP → Hotspot → Users** |
| Setelah Logout langsung masuk lagi | Pastikan `status.html` versi terbaru sudah terpasang (membawa parameter `erase-cookie=on`) |
