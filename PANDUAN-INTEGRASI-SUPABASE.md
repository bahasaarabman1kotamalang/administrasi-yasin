# Integrasi Database Online Administrasi Yasin (Satu Akun)

Paket ini menghubungkan aplikasi dengan Supabase. Satu akun email/kata sandi dapat dipakai di HP, laptop, tablet, dan komputer. Data disimpan pada satu baris JSON di PostgreSQL dan perubahan disinkronkan melalui Supabase Realtime.

## 1. Buat proyek Supabase
1. Buka https://supabase.com/ dan masuk/daftar.
2. Buat project baru, misalnya `administrasi-yasin`.
3. Simpan database password di tempat aman. Password database ini bukan password login aplikasi.
4. Tunggu proyek selesai dibuat.

## 2. Buat tabel dan kebijakan keamanan
1. Di proyek Supabase, buka **SQL Editor**.
2. Klik **New query**.
3. Buka file `supabase-schema.sql` dari paket ini, salin seluruh isinya, tempel ke SQL Editor.
4. Klik **Run**.
5. Pastikan tidak ada pesan error. Tabel `public.app_data` akan dibuat dengan Row Level Security (RLS).

## 3. Buat satu akun login
1. Buka **Authentication** lalu **Users**.
2. Pilih **Add user** / **Create new user**.
3. Masukkan email dan kata sandi yang kuat. Jika tersedia, tandai email sebagai confirmed.
4. Simpan akun tersebut.
5. Buka pengaturan Authentication/Signups dan nonaktifkan pendaftaran publik (allow new users to sign up), agar orang lain tidak dapat membuat akun sendiri.
6. Gunakan akun yang sama untuk login di semua perangkat. Jangan bagikan kata sandinya secara terbuka.

## 4. Ambil URL dan public key
1. Buka **Project Settings** → **API** (pada sebagian tampilan: **Data API / API Keys**).
2. Salin **Project URL**.
3. Salin **anon/public key** atau **publishable key**.
4. Jangan pernah memakai `service_role` atau secret key di browser.

## 5. Isi file konfigurasi
Buka `supabase-config.js` dengan Notepad atau editor teks. Ganti:
- `ISI_SUPABASE_PROJECT_URL` dengan Project URL.
- `ISI_SUPABASE_ANON_ATAU_PUBLISHABLE_KEY` dengan anon/public atau publishable key.

Contoh format (gunakan nilai milik proyek sendiri, jangan menyalin contoh):
```js
window.SUPABASE_CONFIG = {
  url: "https://PROJECT-REF.supabase.co",
  anonKey: "sb_publishable_... atau nilai anon public milik proyek"
};
```

## 6. Unggah versi baru ke GitHub
Di repository `bahasaarabman1kotamalang/administrasi-yasin`:
1. Buka **Add file → Upload files**.
2. Unggah semua isi folder paket integrasi ini, termasuk `index.html`, `supabase-config.js`, `supabase-schema.sql`, `sw.js`, foto, manifest, ikon, dan panduan.
3. Jika GitHub menanyakan file dengan nama sama, pilih untuk mengganti/overwrite.
4. Klik **Commit changes**.
5. Tunggu GitHub Pages selesai deploy.

Alamat website:
https://bahasaarabman1kotamalang.github.io/administrasi-yasin/

## 7. Uji pemakaian pertama dan pindahkan data lokal
1. Buka website di perangkat yang selama ini menyimpan data Administrasi Yasin.
2. Login menggunakan akun yang dibuat pada langkah 3.
3. Jika tabel cloud masih kosong, aplikasi akan mengirim data lokal browser tersebut ke Supabase sebagai data awal.
4. Tunggu indikator **Tersimpan online ✓**.
5. Buka website di perangkat kedua dan login dengan akun yang sama. Data yang sudah tersimpan di cloud akan dimuat.

PENTING: Jika sudah ada data pada beberapa perangkat, jangan login pertama kali secara bergantian dengan data lokal berbeda. Perangkat pertama yang membuat baris awal akan menjadi sumber data awal cloud. Ekspor/backup data dari perangkat lain terlebih dahulu, lalu gabungkan jika diperlukan.

## 8. Sinkronisasi dan batasan
- Perubahan disimpan ke cloud setelah jeda singkat dan status akan terlihat di header.
- Perangkat lain yang sedang membuka aplikasi akan menerima perubahan melalui Realtime.
- Jika dua perangkat mengubah data pada saat yang sama, karena data disimpan sebagai satu dokumen JSON, perubahan yang terakhir tersimpan dapat menimpa perubahan perangkat lain. Hindari pengeditan bersamaan sampai aplikasi dikembangkan menjadi tabel relasional.
- Tetap gunakan menu **Backup & Restore** secara berkala.
- Satu akun bersama berarti siapa pun yang mengetahui kata sandinya dapat melihat dan mengubah semua data. Jaga kata sandi, gunakan perangkat pribadi, dan selalu logout dari perangkat umum.
- Jangan masukkan informasi sangat sensitif yang tidak diperlukan.
- Supabase free plan memiliki batas penggunaan dan ketentuan jeda proyek; periksa dashboard Supabase untuk status proyek dan kuota.

## 9. Pemecahan masalah
- **Konfigurasi Supabase belum diisi:** periksa `supabase-config.js`, pastikan URL dan public key benar, lalu commit ulang ke GitHub.
- **Login gagal:** periksa email/kata sandi dan status akun di Authentication → Users.
- **Tabel app_data tidak ditemukan / permission denied:** jalankan ulang `supabase-schema.sql` di SQL Editor.
- **Data tidak berubah di perangkat kedua:** pastikan keduanya login, internet aktif, dan Realtime diaktifkan untuk tabel `app_data`.
- **Versi lama masih muncul:** lakukan hard refresh (Ctrl+F5) atau tutup dan buka kembali aplikasi.

## Keamanan
File konfigurasi frontend hanya boleh berisi Project URL dan anon/publishable key. Keamanan data bergantung pada RLS dan kebijakan SQL. Jangan pernah mengunggah `service_role` key, secret key, password database, atau password akun ke GitHub.
