# Install login page ARRIFDA.ID ke hotspot MikroTik
# Cara pakai: buka WinBox > New Terminal, tempel SEMUA baris ini, Enter
# Syarat: MikroTik nyala + ada internet
# File diambil dari: https://github.com/vandiza13/loginpage-hotspot
# Versi ROS 6: tambah check-certificate=no supaya download HTTPS tidak gagal
# (di ROS 6 fetch HTTPS sering gagal verifikasi sertifikat)

:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/login.html" dst-path="flash/hotspot/login.html" check-certificate=no} on-error={:put "GAGAL: login.html"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/alogin.html" dst-path="flash/hotspot/alogin.html" check-certificate=no} on-error={:put "GAGAL: alogin.html"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/status.html" dst-path="flash/hotspot/status.html" check-certificate=no} on-error={:put "GAGAL: status.html"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/logout.html" dst-path="flash/hotspot/logout.html" check-certificate=no} on-error={:put "GAGAL: logout.html"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/error.html" dst-path="flash/hotspot/error.html" check-certificate=no} on-error={:put "GAGAL: error.html"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/style.css" dst-path="flash/hotspot/style.css" check-certificate=no} on-error={:put "GAGAL: style.css"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/md5.js" dst-path="flash/hotspot/md5.js" check-certificate=no} on-error={:put "GAGAL: md5.js"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/logo-dark.png" dst-path="flash/hotspot/img/logo-dark.png" check-certificate=no} on-error={:put "GAGAL: img/logo-dark.png"}
:do {/tool fetch url="https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main/sakura-portrait.jpg" dst-path="flash/hotspot/img/sakura-portrait.jpg" check-certificate=no} on-error={:put "GAGAL: img/sakura-portrait.jpg"}

:put "SELESAI - cek di WinBox > Files: flash/hotspot/ (login.html, style.css, img/)"
:put "Lanjut: bikin user voucher di IP > Hotspot > Users (username + password sesuai kartu voucher)"
