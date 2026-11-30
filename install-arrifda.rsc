# Install login page ARRIFDA.ID (ROS v6 & v7) - tempel ke WinBox > New Terminal
{
  :local baseUrl "https://raw.githubusercontent.com/vandiza13/loginpage-hotspot/main"
  :local hsDir "hotspot"
  :if ([:len [/file find name="flash/hotspot"]] > 0) do={
    :set hsDir "flash/hotspot"
  } else={
    :if ([:len [/file find name="flash"]] > 0) do={
      :set hsDir "flash/hotspot"
    }
  }
  :put ("Target folder hotspot: " . $hsDir)

  :local files {"login.html";"alogin.html";"status.html";"logout.html";"error.html";"style.css";"md5.js";"img/logo-dark.png";"img/sakura-portrait.jpg"}
  :local failed 0
  :foreach f in=$files do={
    :do {
      /tool fetch url=($baseUrl . "/" . $f) dst-path=($hsDir . "/" . $f) check-certificate=no
      :put ("OK: " . $hsDir . "/" . $f)
    } on-error={
      :put ("GAGAL: " . $f)
      :set failed ($failed + 1)
    }
  }

  :if ($failed = 0) do={
    :put ("SELESAI TANPA ERROR - cek di WinBox > Files: " . $hsDir . "/")
  } else={
    :put ("SELESAI DENGAN " . $failed . " FILE GAGAL - cek koneksi internet / repo GitHub.")
  }
}
