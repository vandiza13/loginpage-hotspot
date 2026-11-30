# ARRIFDA.ID — Template Login Page Hotspot MikroTik

Template login page hotspot gaya elegan (split krem + ilustrasi sakura ukiyo-e)
untuk **ARRIFDA.ID**, mendukung **RouterOS v6 & v7** (HTTP-CHAP maupun HTTP-PAP).
Seluruh CSS dan fungsi MD5 CHAP sudah di-inline langsung di dalam file HTML agar
100% kebal terhadap bug MIME-type `style.css` maupun gagal load aset di Android
Captive Portal & MikroTik ROS 6.

## Struktur Folder

```text
loginpage-hotspot/
├── login.html              # Halaman login voucher (CSS + MD5 CHAP inline + tombol WA)
├── alogin.html             # Halaman sukses login, auto-pindah ke status.html
├── status.html             # Status koneksi (uptime, sisa waktu/kuota, download/upload, logout hapus cookie)
├── logout.html             # Konfirmasi sudah logout + tombol login lagi
├── error.html              # Halaman fatal error hotspot + tombol WA admin
├── img/
│   ├── logo-dark.png       # Logo ARRIFDA.ID
│   └── sakura-portrait.jpg # Ilustrasi sakura ukiyo-e
├── install-arrifda.rsc     # Script install 1 baris (aman untuk MikroTik HP & WinBox PC)
└── README.md               # Dokumentasi pemasangan
```

Total ukuran aset hotspot: ~315 KB — ringan untuk router dengan flash kecil (16 MB).

---

## Cara Pasang di MikroTik (ROS v6 & v7)

### Cara 1 — Terminal 1 Baris (Bisa Copas dari Aplikasi MikroTik HP maupun WinBox PC)

*Syarat: MikroTik menyala dan terhubung ke internet. Skrip hanya menyalin 7 file tampilan ke folder hotspot dan tidak mengubah konfigurasi router.*

```mikrotik
{ /tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/install-arrifda.rsc" dst-path="install-arrifda.rsc" check-certificate=no; :delay 1s; /import file-name="install-arrifda.rsc"; /file remove "install-arrifda.rsc" }
```

### Cara 2 — Upload Langsung via WinBox → Files

Drag & drop 5 file HTML (`login.html`, `alogin.html`, `status.html`, `logout.html`, `error.html`) dan folder `img/` ke `flash/hotspot/` (atau `hotspot/` pada router non-flash).

### Agar Tombol WA Bisa Diklik Sebelum Login (Walled Garden 1 Baris)

```mikrotik
{ :foreach h in={"wa.me";"*.wa.me";"api.whatsapp.com";"*.whatsapp.com";"*.whatsapp.net"} do={ :if ([:len [/ip hotspot walled-garden find dst-host=$h]] = 0) do={ /ip hotspot walled-garden add action=allow dst-host=$h comment="ARRIFDA WhatsApp" }; :if ([:len [/ip hotspot walled-garden ip find dst-host=$h]] = 0) do={ :do { /ip hotspot walled-garden ip add action=accept dst-host=$h comment="ARRIFDA WhatsApp" } on-error={} } }; :put "SELESAI - Walled Garden WhatsApp aktif" }
```
