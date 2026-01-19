Aplikasi Internal Tools berbasis Low-Code (Lowcoder) yang terintegrasi dengan Database PostgreSQL dan fitur Role-Based Access Control (RBAC). Project ini menggunakan Docker agar siap dijalankan di mana saja ("Plug and Play").


## 📋 Prasyarat (Penting!)
Sebelum menjalankan, pastikan komputer Anda memenuhi syarat berikut agar tidak terjadi error **502 Bad Gateway**:

1.  **Docker Desktop** sudah terinstall.
2.  **Alokasi RAM Docker** minimal **4GB**.
    * *Lowcoder membutuhkan resource Java & Database yang cukup besar.*
    * Jika menggunakan Windows (WSL2), disarankan membuat file `.wslconfig` di folder user (`C:\Users\NamaUser\.wslconfig`) dengan isi:
      ```ini
      [wsl2]
      memory=4GB
      ```

## 🚀 Cara Menjalankan (Instalasi)

### 1. Nyalakan Server
Buka terminal di dalam folder project ini, lalu jalankan perintah:

```bash
docker-compose up -d
Catatan: Tunggu sekitar 3-5 menit setelah container menyala agar service backend (Java) selesai booting sepenuhnya.

2. Akses & Registrasi Admin
Buka browser: http://localhost:3000

Jika muncul halaman Login, pilih Sign Up (Daftar Baru).

WAJIB: Gunakan email berikut agar otomatis terdeteksi sebagai Super Admin (Sesuai Logic RBAC):

Email: yosiaparadesinaga@gmail.com

Password: (Bebas)

3. Import Aplikasi (Restore UI)
Karena aplikasi Lowcoder tersimpan dalam bentuk JSON, Anda perlu me-load file UI-nya:

Setelah login, masuk ke Dashboard.

Klik tombol Create App -> Pilih Import.

Pilih file yang ada di folder: app-backup/Lowcoder_App_Export.json

Aplikasi siap digunakan! (Data dummy sudah otomatis terisi di database).

💾 Informasi Database
Database PostgreSQL sudah dikonfigurasi otomatis (Auto-Seeding) saat Docker dijalankan.

Host: db (Internal Docker) / localhost (Dari luar)

Port: 5432

Username: lowcoder

Password: password123

Database Name: lowcoder_db

🛠️ Troubleshooting (Antisipasi Error)
Jika Anda mengalami kendala saat menjalankan aplikasi, ikuti solusi berikut:

❌ Error 1: "Bind for 0.0.0.0:3000 failed: port is already allocated"
Penyebab: Port 3000 sedang digunakan oleh aplikasi lain atau container lama yang belum mati. Solusi:

Cek container yang memblokir: docker ps

Matikan paksa: docker rm -f <ID_CONTAINER>

Jalankan ulang: docker-compose up -d

❌ Error 2: "502 Bad Gateway" / Layar Putih Terus Menerus
Penyebab: Server Backend (Java) belum selesai loading atau kekurangan RAM (Out of Memory). Solusi:

Tunggu 2-3 menit lagi, lalu Refresh browser.

Jika masih error, naikkan RAM Docker menjadi 4GB (Lihat bagian Prasyarat).

Cek logs untuk memastikan: docker logs lowcoder_app (Tunggu sampai muncul Started LowcoderApplication).

❌ Error 3: "User not found" saat Login
Penyebab: Ini adalah instalasi bersih (Fresh Install), jadi database user masih kosong. Solusi: Jangan langsung Login. Klik link Sign Up atau akses http://localhost:3000/auth/register untuk membuat akun admin baru.

❌ Error 4: Tombol Edit/Hapus Tidak Muncul
Penyebab: Anda login menggunakan email yang berbeda dengan script RBAC. Solusi: Pastikan login menggunakan email yosiaparadesinaga@gmail.com atau edit list allowedEmails di dalam Query RBAC pada aplikasi Lowcoder.

Created by Yosia Parade Banua Sinaga - Kerja Praktik 2025