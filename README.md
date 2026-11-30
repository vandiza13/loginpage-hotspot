# ARRIFDA.ID — Template Login Page Hotspot MikroTik

Template login page hotspot gaya elegan (split krem + ilustrasi sakura ukiyo-e)
untuk **ARRIFDA.ID**, mendukung **RouterOS v6 & v7** (HTTP-CHAP maupun HTTP-PAP),
self-contained tanpa CDN/font eksternal.

## Struktur Folder

```text
loginpage-hotspot/
├── login.html              # Halaman login voucher (CHAP + PAP) + info WA admin
├── alogin.html             # Halaman sukses login, auto-pindah ke status.html
├── status.html             # Status koneksi (uptime, sisa waktu/kuota, download/upload, logout hapus cookie)
├── logout.html             # Konfirmasi sudah logout + tombol login lagi
├── error.html              # Halaman fatal error hotspot + tombol WA admin
├── style.css               # CSS responsif mobile & desktop (self-contained)
├── md5.js                  # MD5 RFC 1321 binary-safe khusus CHAP MikroTik
├── img/
│   ├── logo-dark.png       # Logo ARRIFDA.ID
│   └── sakura-portrait.jpg # Ilustrasi sakura ukiyo-e
├── install-arrifda.rsc     # Script install 1 baris (aman untuk MikroTik HP & WinBox PC)
└── README.md               # Dokumentasi pemasangan
```

Total ukuran aset hotspot: ~299 KB — ringan untuk router dengan flash kecil (16 MB).

## Data Klien

| Data | Nilai |
|------|-------|
| Brand | ARRIFDA.ID — "Solusi Internet Anti Lelet" |
| WhatsApp Admin | `0822-8675-5130` (`wa.me/6282286755130`) |
| Metode Login | Username + Password voucher (HTTP-CHAP & HTTP-PAP otomatis) |

---

## Cara Pasang di MikroTik (ROS v6 & v7)

### Cara 1 — Terminal 1 Baris (Bisa Copas dari Aplikasi MikroTik HP maupun WinBox PC)

*Syarat: MikroTik menyala dan terhubung ke internet. Skrip hanya menyalin 9 file tampilan ke folder hotspot dan tidak mengubah konfigurasi router.*

Buka **Terminal** di aplikasi MikroTik HP (atau **WinBox → New Terminal**), salin & tempel **1 baris** berikut lalu tekan **Enter**:

```mikrotik
{ /tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/install-arrifda.rsc" dst-path="install-arrifda.rsc" check-certificate=no; :delay 1s; /import file-name="install-arrifda.rsc"; /file remove "install-arrifda.rsc" }
```

Atau langsung salin seluruh isi [`install-arrifda.rsc`](install-arrifda.rsc) (juga format 1 baris murni, tanpa file sementara).

### Cara 2 — Upload Langsung via WinBox → Files (Tanpa Internet di Router)

1. Buka **WinBox → Files**, cek lokasi folder hotspot bawaan router:
   - Router tipe flash (hAP lite, hAP ac2, RB941, RB951, GR3, dll.): `flash/hotspot/`
   - Router tipe NAND/eMMC/CHR/x86 (RB4011, RB5009, CCR, CHR): `hotspot/`
2. Drag & drop 7 file (`login.html`, `alogin.html`, `status.html`, `logout.html`, `error.html`, `style.css`, `md5.js`) dan folder `img/` ke dalam folder hotspot router.
3. Pastikan di **IP → Hotspot → Server Profiles**, **HTML Directory** mengarah ke folder hotspot tersebut.

### Opsional — Agar Link `wa.me` Bisa Diklik Sebelum Login

Nomor `0822-8675-5130` sudah tampil jelas sebagai teks di layar. Jika ingin link WA bisa langsung diklik sebelum pelanggan login, jalankan perintah opsional berikut (1 baris):

```mikrotik
{ :foreach h in={"wa.me";"api.whatsapp.com";"*.whatsapp.com";"*.whatsapp.net"} do={ :if ([:len [/ip hotspot walled-garden find dst-host=$h]] = 0) do={ /ip hotspot walled-garden add dst-host=$h comment="ARRIFDA WhatsApp" } } }
```

---

## Troubleshooting

| Gejala | Penyebab & Solusi |
|--------|-------------------|
| Gambar logo / background tidak muncul | Pastikan folder `img/` beserta `logo-dark.png` dan `sakura-portrait.jpg` sudah ikut terunggah di dalam folder hotspot |
| Login selalu ditolak padahal voucher benar | Pastikan `md5.js` versi terbaru ikut terunggah, dan user voucher sudah dibuat di **IP → Hotspot → Users** |
| Link WA belum bisa dibuka sebelum login | Tambahkan rule Walled Garden opsional di atas (nomor `0822-8675-5130` tetap terbaca di layar) |
| Setelah Logout langsung masuk lagi | Pastikan `status.html` versi terbaru sudah terpasang (membawa parameter `erase-cookie=on`) |
