<div align="center">

# 📂 BerbagiFile untuk Windows

**Kirim dan terima file antar HP & PC langsung lewat Wi-Fi / hotspot — tanpa internet.**

Pasangan resmi aplikasi **BerbagiFile Android**.

<a href="https://github.com/USERNAME/REPO/releases/latest/download/BerbagiFile-Windows.zip">
  <img src="https://img.shields.io/badge/Download-BerbagiFile%20Windows-0078D4?style=for-the-badge&logo=windows&logoColor=white" alt="Download BerbagiFile Windows" height="48">
</a>

![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D4?style=flat-square&logo=windows&logoColor=white)
![Versi](https://img.shields.io/badge/Versi-2.5-orange?style=flat-square)
![Tanpa Internet](https://img.shields.io/badge/Tanpa-Internet-success?style=flat-square)

</div>

---

## 📑 Daftar Isi

1. [Fitur](#-fitur)
2. [Persyaratan Sistem](#-persyaratan-sistem)
3. [Download](#-download)
4. [Cara Instalasi](#-cara-instalasi)
5. [Pengaturan Firewall](#-pengaturan-firewall)
6. [Panduan Penggunaan](#-panduan-penggunaan)
7. [Pengaturan Aplikasi](#-pengaturan-aplikasi)
8. [Mengatasi Masalah](#-mengatasi-masalah)
9. [Menghapus Aplikasi](#-menghapus-aplikasi)
10. [Menjalankan dari Kode Sumber](#-menjalankan-dari-kode-sumber)
11. [Tentang](#-tentang)

---

## ✨ Fitur

- 📡 **Radar perangkat** — perangkat di jaringan yang sama muncul otomatis
- 📤 **Kirim & terima banyak file sekaligus**
- ✅ **Persetujuan penerima** — penerima dapat menekan *Terima* atau *Tolak*
- 📊 **Progres transfer** lengkap dengan kecepatan dan perkiraan sisa waktu
- ⏯️ **Jeda / Lanjut / Batal** saat transfer berjalan
- 🕘 **Riwayat transfer** — buka file atau folder langsung dari riwayat
- 🔢 **PIN 4 digit** untuk menyambung ke perangkat tujuan
- 🔳 **QR Code** — HP memindai QR yang tampil di PC
- 🌐 **Sambung manual lewat alamat IP**
- 🖱️ **Seret-lepas (drag & drop)** file ke jendela aplikasi
- 🌗 **Tema terang / gelap / ikuti sistem**

---

## 💻 Persyaratan Sistem

| Kebutuhan | Keterangan |
|---|---|
| Sistem operasi | Windows 10 atau Windows 11 (64-bit) |
| Jaringan | PC dan HP berada di jaringan Wi-Fi yang sama, atau salah satunya menjadi hotspot |
| Internet | **Tidak diperlukan** |
| Instalasi | **Tidak perlu diinstal** — cukup ekstrak lalu jalankan |
| Aplikasi pasangan | BerbagiFile untuk Android (versi 2.5) |

---

## ⬇️ Download

Klik tombol di bawah untuk langsung mengunduh paket Windows (`.zip`):

<p align="center">
  <a href="https://github.com/USERNAME/REPO/releases/latest/download/BerbagiFile-Windows.zip">
    <img src="https://img.shields.io/badge/Download-BerbagiFile%20Windows%20(.zip)-0078D4?style=for-the-badge&logo=windows&logoColor=white" alt="Download BerbagiFile Windows" height="56">
  </a>
</p>

Isi paket:

| Berkas | Fungsi |
|---|---|
| `BerbagiFile.exe` | Program utama (langsung dijalankan, tanpa instalasi) |
| `buka_firewall.bat` | Skrip untuk membuka izin Firewall Windows (port `45454/UDP` dan `45455/TCP`) |

---

## 🛠️ Cara Instalasi

### Langkah 1 — Unduh paket

Klik tombol **Download** di atas. File `BerbagiFile-Windows.zip` akan tersimpan di folder **Downloads**.

### Langkah 2 — Ekstrak file ZIP

1. Buka folder **Downloads**.
2. Klik kanan `BerbagiFile-Windows.zip` → **Extract All...** (Ekstrak semua).
3. Pilih lokasi tujuan, misalnya `C:\BerbagiFile`, lalu klik **Extract**.

> ⚠️ Jangan menjalankan `BerbagiFile.exe` langsung dari dalam file ZIP. Ekstrak dulu agar semua berjalan normal.

### Langkah 3 — Jalankan aplikasi

Buka folder hasil ekstrak, lalu klik dua kali **`BerbagiFile.exe`**.

> ⏳ Pembukaan pertama bisa memakan waktu beberapa detik karena program dibungkus dalam satu file.

### Langkah 4 — Izinkan di Firewall Windows

Saat pertama kali dijalankan, Windows akan menampilkan jendela **Windows Defender Firewall**:

1. Centang **Jaringan pribadi (Private networks)**.
2. Klik **Izinkan akses (Allow access)**.

Jika jendela itu tidak muncul atau Anda sudah terlanjur menolak, ikuti bagian [Pengaturan Firewall](#-pengaturan-firewall).

### Langkah 5 (Opsional) — Buat pintasan di Desktop

Klik kanan `BerbagiFile.exe` → **Show more options** → **Send to** → **Desktop (create shortcut)**.

---

## 🔥 Pengaturan Firewall

BerbagiFile memakai dua port jaringan lokal:

| Port | Protokol | Fungsi |
|---|---|---|
| `45454` | UDP | Radar / penemuan perangkat |
| `45455` | TCP | Transfer file |

### Cara otomatis (disarankan)

1. Klik kanan **`buka_firewall.bat`**.
2. Pilih **Run as administrator** (Jalankan sebagai administrator).
3. Tunggu sampai muncul tulisan **Selesai**, lalu tekan tombol apa saja.

Skrip ini membuat dua aturan masuk (*inbound rule*) bernama `BerbagiFile UDP` dan `BerbagiFile TCP`.

### Cara manual (lewat Command Prompt sebagai Administrator)

```bat
netsh advfirewall firewall add rule name="BerbagiFile UDP" dir=in action=allow protocol=UDP localport=45454 profile=private,public
netsh advfirewall firewall add rule name="BerbagiFile TCP" dir=in action=allow protocol=TCP localport=45455 profile=private,public
```

### Jaringan bertipe "Publik"

Jika Wi-Fi Anda terdeteksi sebagai jaringan **Publik**, ubah ke **Pribadi**:

**Settings → Network & internet → Wi-Fi → (nama jaringan) → Network profile type → Private network**

---

## 📖 Panduan Penggunaan

### 1. Hubungkan PC dan HP ke jaringan yang sama

Pilih salah satu cara:

- **Wi-Fi yang sama** — PC dan HP tersambung ke router/Wi-Fi yang sama.
- **PC ke hotspot HP** — aktifkan hotspot di HP, lalu sambungkan PC ke hotspot tersebut.
- **HP ke Mobile Hotspot Windows** — aktifkan **Settings → Network & internet → Mobile hotspot** di PC, lalu sambungkan HP.

> Internet tidak diperlukan; yang penting keduanya berada di jaringan lokal yang sama.

### 2. Buka BerbagiFile di kedua perangkat

Jalankan BerbagiFile di PC (Windows) dan di HP (Android). Dalam beberapa detik, perangkat akan saling muncul di **radar**.

### 3. Mengirim file dari PC ke HP

1. Pilih perangkat tujuan di radar, **atau** seret-lepas file ke jendela aplikasi.
2. Pilih satu atau beberapa file yang ingin dikirim.
3. Tunggu penerima menekan **Terima** pada perangkatnya.
4. Pantau progres, kecepatan, dan sisa waktu. Gunakan **Jeda**, **Lanjut**, atau **Batal** bila perlu.

### 4. Menerima file dari HP ke PC

1. Biarkan BerbagiFile terbuka di PC.
2. Di HP, pilih perangkat PC Anda di radar lalu kirim file.
3. Di PC akan muncul permintaan persetujuan — klik **Terima** (atau **Tolak**).
4. File yang diterima tersimpan di folder `Downloads\BerbagiFile` (lokasi dapat diubah di Setting).

### 5. Jika perangkat tidak muncul di radar

Gunakan salah satu cara sambung alternatif:

| Cara | Langkah |
|---|---|
| 🔢 **PIN** | Ketik PIN 4 digit dari perangkat tujuan |
| 🔳 **QR Code** | Tampilkan QR di PC, lalu pindai dengan HP |
| 🌐 **IP manual** | Ketik alamat IP perangkat tujuan (mis. `192.168.43.1`) |

Untuk mengetahui alamat IP PC Anda, buka Command Prompt lalu ketik `ipconfig` dan lihat baris **IPv4 Address**.

### 6. Melihat riwayat

Buka **Riwayat** untuk melihat daftar transfer. Dari sana Anda bisa memilih **Buka** (membuka file) atau **Folder** (membuka lokasi file).

---

## ⚙️ Pengaturan Aplikasi

Buka menu **Setting** untuk mengatur:

- **Nama perangkat** — nama yang tampil di radar perangkat lain
- **Tema** — terang, gelap, atau ikuti sistem
- **Folder penerimaan** — lokasi penyimpanan file yang diterima
- **PIN** — PIN 4 digit untuk penyambungan

---

## 🧯 Mengatasi Masalah

| Masalah | Solusi |
|---|---|
| Muncul layar biru "Windows protected your PC" (SmartScreen) | Klik **More info** → **Run anyway**. Ini bisa muncul pada aplikasi yang belum memiliki tanda tangan digital |
| Antivirus memblokir atau menghapus `BerbagiFile.exe` | Tambahkan folder BerbagiFile ke pengecualian (*exclusions*) antivirus, lalu ekstrak ulang |
| Perangkat tidak muncul di radar | Pastikan satu jaringan, jalankan `buka_firewall.bat` sebagai Administrator, atau gunakan **PIN / QR / IP manual** |
| Jaringan bertipe "Publik" | Ubah ke jaringan **Pribadi** (lihat [Pengaturan Firewall](#-pengaturan-firewall)) |
| Transfer tidak mau mulai | Pastikan penerima menekan **Terima** dan port `45455/TCP` tidak diblokir |
| Jaringan kantor/kampus memblokir | Gunakan hotspot HP sebagai jaringan penghubung |
| Aplikasi tidak terbuka | Pastikan sudah diekstrak dari ZIP dan Windows Anda 64-bit |

---

## 🗑️ Menghapus Aplikasi

1. Tutup BerbagiFile.
2. Hapus folder tempat Anda mengekstrak aplikasi (mis. `C:\BerbagiFile`).
3. (Opsional) Hapus aturan firewall — buka Command Prompt sebagai Administrator:

```bat
netsh advfirewall firewall delete rule name="BerbagiFile UDP"
netsh advfirewall firewall delete rule name="BerbagiFile TCP"
```

File yang pernah diterima tetap ada di `Downloads\BerbagiFile` dan tidak ikut terhapus.

---

## 🧑‍💻 Menjalankan dari Kode Sumber

Untuk pengembang:

```bat
pip install -r requirements.txt
python run.py
```

Build sendiri menjadi `.exe`:

```bat
pip install -r requirements.txt pyinstaller
pyinstaller --noconfirm --onefile --windowed --name BerbagiFile --icon assets/icon.ico --add-data "assets;assets" run.py
```

---

## ℹ️ Tentang

| | |
|---|---|
| **Aplikasi** | BerbagiFile |
| **Versi** | 2.5 |
| **Developer** | Jany Loji |
| **Deskripsi** | Aplikasi ini digunakan untuk berbagi file dengan menerapkan transfer dan receive menggunakan sinyal Wi-Fi AP & Client |

<div align="center">

Dibuat dengan ❤️ oleh **Jany Loji** · RSUD Kwaingga

</div>
