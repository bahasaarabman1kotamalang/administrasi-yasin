# Administrasi Yasin — Paket Publikasi Online

## Isi paket
- `index.html` — aplikasi Administrasi Yasin yang logonya sudah diganti dengan foto.
- `foto-yasin.webp` — foto profil untuk logo aplikasi.
- `manifest.webmanifest` — identitas aplikasi web/PWA.
- `sw.js` — service worker untuk cache/offline dasar.
- `icons/` — ikon aplikasi ukuran 192 dan 512 piksel.

## A. Menerbitkan aplikasi dengan GitHub Pages

1. Ekstrak file ZIP ini di komputer.
2. Masuk atau buat akun di https://github.com.
3. Klik **New repository**.
4. Isi nama repository, misalnya `administrasi-yasin`.
5. Pilih **Public**, lalu klik **Create repository**.
6. Di halaman repository, klik **Add file → Upload files**.
7. Unggah semua isi folder paket ini. Pastikan susunannya tetap:
   - `index.html`
   - `foto-yasin.webp`
   - `manifest.webmanifest`
   - `sw.js`
   - folder `icons` yang berisi `icon-192.png` dan `icon-512.png`
8. Klik **Commit changes**.
9. Buka tab **Settings → Pages**.
10. Pada bagian **Build and deployment**, pilih **Deploy from a branch**.
11. Pada **Branch**, pilih `main` dan folder `/(root)`, lalu klik **Save**.
12. Tunggu proses publikasi selesai. GitHub akan menampilkan alamat situs, biasanya:
    `https://USERNAME.github.io/administrasi-yasin/`
    Ganti `USERNAME` dengan nama akun GitHub Anda.

## B. Membuka dan memasang aplikasi

- Buka alamat GitHub Pages tersebut melalui Chrome atau Edge.
- Di HP Android, buka alamatnya di Chrome, lalu pilih menu browser **Install app** atau **Add to Home screen** jika tersedia.
- Di iPhone/iPad, buka melalui Safari, tekan tombol **Share**, lalu pilih **Add to Home Screen**.
- Aplikasi memerlukan koneksi internet saat pertama kali dibuka. Cache PWA membantu akses ulang/offline dasar setelah file berhasil dimuat.

## C. Cara memperbarui aplikasi

Jika ada perubahan kode atau foto:
1. Buka repository GitHub.
2. Unggah file pengganti dengan nama dan lokasi yang sama.
3. Klik **Commit changes**.
4. Tunggu GitHub Pages memperbarui situs. Jika perangkat masih menampilkan versi lama, tutup lalu buka ulang aplikasi atau muat ulang halaman.

## D. Hal penting tentang penyimpanan data

Versi HTML ini menggunakan `localStorage` pada browser:
- Data tersimpan di browser/perangkat tempat data dimasukkan.
- Data tidak otomatis tersinkronisasi ke HP, laptop, atau pengguna lain.
- Menghapus data situs/browser dapat menghapus data aplikasi.
- Gunakan menu **Backup & Restore** secara berkala dan simpan file JSON di tempat aman.
- Jangan memasukkan data pribadi siswa yang sangat sensitif pada perangkat bersama.

**GitHub Pages hanya meng-host aplikasi, bukan menjadi database.** Jika aplikasi akan dipakai bersama oleh beberapa guru/perangkat dan semua orang harus melihat data yang sama, aplikasi perlu dikembangkan lagi dengan database dan autentikasi, misalnya Firebase atau Supabase.

## E. Jika foto tidak muncul
Pastikan `foto-yasin.webp` berada satu folder dengan `index.html`, bukan di dalam folder `icons`. Pastikan nama file sama persis, termasuk huruf kecil/besar.
