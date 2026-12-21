# PWD – Pertemuan 15 (DELETE melalui POST dan Integrasi CRUD)

## Identitas Pengembangan

- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 15
- Topik: CRUD – DELETE melalui POST dan Persiapan UAS
- Direktori pengembangan: `pertemuan-15/`
- Baseline: Kode final P14

## Ruang Lingkup P15

Pengembangan P15 melanjutkan aplikasi P14 dengan menambahkan operasi DELETE pada tabel `tbl_kontak_2611500003` serta mengintegrasikan operasi CRUD.

Ruang lingkup pengembangan meliputi:

1. Penambahan formulir Delete pada halaman READ.
2. Pengiriman permintaan penghapusan menggunakan metode POST setelah konfirmasi pengguna.
3. Pemeriksaan metode HTTP dan validasi *primary key*.
4. Eksekusi DELETE menggunakan MySQLi *Prepared Statement* dengan kondisi WHERE berdasarkan *primary key*.
5. Penerapan PRG dan *flash message* berbasis session.
6. Integrasi dan pengujian CREATE, READ, UPDATE, dan DELETE pada satu tabel.
7. Identifikasi dan perbaikan galat serta pembaruan dokumentasi.
8. Pengelolaan perkembangan kode menggunakan Git/GitHub.

Operasi CREATE, READ, dan UPDATE dari P14 tetap dipertahankan. Pengelolaan data lebih dari satu tabel tidak termasuk dalam pembahasan P15.

## Catatan Tahapan Pengembangan

### Tahap A – Pendahuluan

- Posisi P15: Melanjutkan aplikasi P14 dengan menambahkan operasi DELETE dan mengintegrasikan CRUD.
- Fokus pengembangan: Penghapusan data melalui POST dan integrasi CRUD pada satu tabel.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

## B.1 Pemeriksaan Artefak P14

- Direktori sumber: `pertemuan-14/`
- Status aplikasi: Dapat dijalankan
- Fitur READ: Data berhasil ditampilkan
- Fitur CREATE: Berhasil
- Fitur UPDATE: Berhasil
- Fitur DELETE: Belum tersedia pada baseline P14.

**Catatan hasil pemeriksaan:**

Seluruh berkas aplikasi P14 (`index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, `hasil-P14.sql`, `README.md`, dan `img/foto-profil.jpg`) tersedia dan layanan Apache serta MySQL aktif. Akses ke `pertemuan-14/` menghasilkan HTTP 200 dengan 9 record awal ditampilkan di daftar kontak. Pengujian `CREATE` dengan data uji `Uji P15` menghasilkan redirect HTTP 302 ke `index.php#contact` dan pesan `"Data berhasil disimpan ke database."` (mendapat `id=11`). Pengujian `GET ?id=11` menampilkan data record pada formulir edit (`Data berhasil ditemukan.`), dan pengujian `UPDATE` mengubah data menjadi `Uji P15 Diubah` dengan redirect HTTP 302 serta pesan `"Perubahan data berhasil disimpan."` yang tampil di READ dan MySQL.

**Status pemeriksaan:** Berhasil

**Catatan kendala:** Tidak ada.

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

**Lokasi direktori proyek:**

`C:\laragon\www\PWD\2627o\ti1a\2611500003 - PWD- TI1A - 2627O\pertemuan-15\`

**Hasil pemeriksaan struktur direktori:**

- `index.php`: Tersedia
- `fungsi.php`: Tersedia
- `koneksi.php`: Tersedia
- `script.js`: Tersedia
- `style.css`: Tersedia
- `README.md`: Tersedia
- `db-p14-db_pwd_2611500003.sql`: Tidak tersedia
- Direktori `img/` dan berkas `foto-profil.jpg`: Tersedia

**Hasil pemeriksaan layanan:**

- Apache: Berjalan
- MySQL: Berjalan

**Alamat aplikasi P15:**

`http://localhost/PWD/2627o/ti1a/2611500003%20-%20PWD-%20TI1A%20-%202627O/pertemuan-15/`

**Hasil pengujian aplikasi:**

- Halaman utama: Dapat diakses
- Tampilan profil dan navigasi: Sesuai
- Penyajian data kontak: Data berhasil ditampilkan

**Catatan hasil pemeriksaan:**

Seluruh berkas aplikasi baseline P14 (`index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, dan `img/foto-profil.jpg`) berhasil disalin ke `pertemuan-15/` tanpa menyalin `README.md` maupun berkas SQL P14 (`hasil-P14.sql`). Layanan Apache dan MySQL berjalan normal, `php -l` untuk semua berkas PHP lulus tanpa galat, serta akses ke aplikasi P15 mengembalikan HTTP 200 dengan tampilan profil, navigasi, aset (`style.css`, `script.js`, `img/foto-profil.jpg`), dan 10 record data kontak tampil sesuai basis data.

**Status pemeriksaan:** Berhasil

**Catatan kendala:** Berkas SQL pada direktori acuan `pertemuan-14/` bernama `hasil-P14.sql` (bukan `db-p14-db_pwd_2611500003.sql`) dan tidak disalin ke `pertemuan-15/` sesuai petunjuk modul.