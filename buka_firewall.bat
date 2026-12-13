@echo off
REM Jalankan sebagai Administrator (klik kanan > Run as administrator).
REM Mengizinkan BerbagiFile menerima koneksi: UDP 45454 (radar) dan TCP 45455 (transfer file).
netsh advfirewall firewall add rule name="BerbagiFile UDP" dir=in action=allow protocol=UDP localport=45454 profile=private,public
netsh advfirewall firewall add rule name="BerbagiFile TCP" dir=in action=allow protocol=TCP localport=45455 profile=private,public
echo Selesai.
pause
