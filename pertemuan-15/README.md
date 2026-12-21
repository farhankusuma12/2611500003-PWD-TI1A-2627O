# PWD – Pertemuan 15 (DELETE melalui POST dan Integrasi CRUD)

## Identitas Pengembangan

- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 15
- Topik: CRUD – DELETE melalui POST dan Persiapan UAS
- Direktori pengembangan: `pertemuan - 15/`
- Baseline: Kode final P14

## Ruang Lingkup P15

Pengembangan P15 melanjutkan aplikasi P14 dengan menambahkan operasi DELETE pada tabel
`tbl_kontak_nim` serta mengintegrasikan operasi CRUD.
Ruang lingkup pengembangan meliputi:

1. Penambahan formulir Delete pada halaman READ.
2. Pengiriman permintaan penghapusan menggunakan metode POST setelah konfirmasi pengguna.
3. Pemeriksaan metode HTTP dan validasi _primary key_ .
4. Eksekusi DELETE menggunakan MySQLi _Prepared Statement_ dengan kondisi WHERE berdasarkan
   _primary key_ .
5. Penerapan PRG dan _flash message_ berbasis session.
6. Integrasi dan pengujian CREATE, READ, UPDATE, dan DELETE pada satu tabel.
7. Identifikasi dan perbaikan galat serta pembaruan dokumentasi.
8. Pengelolaan perkembangan kode menggunakan Git/GitHub.
   Operasi CREATE, READ, dan UPDATE dari P14 tetap dipertahankan. Pengelolaan data lebih dari satu
   tabel tidak termasuk dalam pembahasan P15.

## Catatan Tahapan Pengembangan

### Tahap A – Pendahuluan

- Posisi P15: Melanjutkan aplikasi P14 dengan menambahkan operasi DELETE dan mengintegrasikan
  CRUD.
- Fokus pengembangan: Penghapusan data melalui POST dan integrasi CRUD pada satu tabel.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

## B.1 Pemeriksaan Artefak P14

- Direktori sumber: `pertemuan - 14/`
- Status aplikasi: Dapat dijalankan
- Fitur READ: Data berhasil ditampilkan
- Fitur CREATE: Berhasil
- Fitur UPDATE: Berhasil
- Fitur DELETE: Belum tersedia pada baseline P14.
  **Catatan hasil pemeriksaan:**
  pemeriksaan berjalan dengan lancar sesuai perintah pada modul
  **Status pemeriksaan:** Berhasil
  **Catatan kendala:** Tidak ada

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
- `db-p14-db_pwd_nim.sql`: Tidak tersedia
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

Seluruh berkas aplikasi dari `pertemuan-14` (`index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, dan `img/foto-profil.jpg`) telah disalin ke `pertemuan-15/` dengan hash identik, sedangkan berkas SQL dan `README.md` lama tidak ikut disalin sesuai langkah B.2. Layanan Apache dan MySQL aktif, serta seluruh aset (`index.php`, `style.css`, `script.js`, dan `img/foto-profil.jpg`) diakses melalui `localhost` dengan status HTTP 200 dan menampilkan profil, navigasi, formulir, serta 9 record data kontak tanpa galat PHP.

**Status pemeriksaan:** Berhasil

**Catatan kendala:** Tidak ada

## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: `db_pwd_2611500003`
- Nama tabel: `tbl_kontak_2611500003`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: Ya
- Jumlah record saat pemeriksaan: 9
- Record yang tersedia untuk pengujian: ID 1, 2, 3, 4, 5, 6, 7, 8, 9

**Hasil pemeriksaan:**

- Basis data tersedia: Ya
- Tabel kontak tersedia: Ya
- Struktur atribut sesuai: Ya
- Primary key dan `AUTO_INCREMENT` sesuai: Ya
- Record kontak tersedia: Ya

**Catatan hasil pemeriksaan:**

Basis data `db_pwd_2611500003` dan tabel `tbl_kontak_2611500003` tersedia. Seluruh atribut (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) sesuai struktur praktikum sebelumnya, `id` bertipe `int` dengan `PRIMARY KEY` dan `AUTO_INCREMENT`, serta terdapat 9 record kontak (`id` 1 s.d. 9).

**Status pemeriksaan:** Berhasil

**Catatan kendala:** Tidak ada

### Tahap C – Memahami Konsep dan Alur Operasi DELETE

- Operasi: DELETE berdasarkan primary key (`id`).
- Metode pengiriman: POST setelah konfirmasi pengguna.
- Pemrosesan: Validasi primary key dan MySQLi Prepared Statement.
- Penanganan hasil: PRG dan flash message berbasis session.
- Tujuan penghapusan: Satu record pada tabel `tbl_kontak_2611500003`.
- Perubahan kode: Belum dilakukan pada tahap ini.
- Status: Alur operasi DELETE telah dipahami.

### D.1 Menambahkan Aksi DELETE

- Berkas: `index.php`
- Lokasi: Pemeriksaan daftar aksi formulir POST.
- Aksi yang diizinkan: `tambah`, `update`, dan `hapus`.
- Status: Selesai.

### D.2 Validasi Primary Key DELETE

- Berkas: `index.php`
- Variabel: `$idInput` dan `$idHapus`.
- Validasi: `FILTER_VALIDATE_INT` dengan minimum `1`.
- Status: Kode validasi telah ditambahkan.
- Pengujian fungsional: Dilakukan pada tahap G.

### E. Menjalankan Operasi DELETE

- Berkas: `index.php`
- Kueri: `DELETE FROM tbl_kontak_2611500003 WHERE id = ?`.
- Pemrosesan: MySQLi Prepared Statement.
- Parameter: `$idHapus` dengan tipe integer.
- Pemeriksaan hasil: `mysqli_stmt_affected_rows()`.
- Penanganan hasil: Pesan keberhasilan atau kesalahan melalui session.
- Penutupan statement: `mysqli_stmt_close()`.
- Pengujian fungsional: Dilakukan pada tahap G.
- Status: Kode DELETE telah ditambahkan.

### F. Menerapkan PRG dan Flash Message

- Pengalihan: `index.php#contact` setelah pemrosesan DELETE.
- Pola: Post-Redirect-Get (PRG).
- Pesan: Keberhasilan dan kesalahan melalui session.
- Penampilan pesan: Menggunakan mekanisme flash message P14.
- Pengujian fungsional: Dilakukan pada tahap G.
- Status: Pemeriksaan kode selesai.

### G. Menambahkan Formulir DELETE

- Berkas: `index.php` dan `style.css`.
- Formulir: POST dengan nilai `aksi` dan `id`.
- Konfirmasi: JavaScript `confirm()`.
- Tampilan: Tombol Edit dan Delete pada setiap record.
- Pengujian pembatalan penghapusan: Berhasil.
- Pengujian penghapusan dan pesan flash: Berhasil.
- Pemeriksaan data setelah halaman dimuat ulang: Berhasil.
- Status: Selesai.

### H. Persiapan UAS

- Ruang lingkup: Pengembangan aplikasi CRUD satu tabel.
- Materi: HTML, CSS, PHP, MySQLi, validasi, session, PRG, dan Git/GitHub.
- Durasi UAS: 100 menit.
- Lingkungan pengerjaan: Laragon dan localhost.
- Pengumpulan: Repositori GitHub dan LMS.
- Status: Persiapan teknis dan materi telah diperiksa.

### I. Penugasan Pertemuan 15 dan Ringkasan Hasil Akhir

**Ringkasan penerapan P15:**

1. Formulir penghapusan berbasis `POST` (`aksi="hapus"` dan `id`) ditambahkan pada setiap record di halaman READ (`index.php`).
2. Konfirmasi JavaScript `confirm('Apakah Anda yakin ingin menghapus data ini?')` dijalankan sebelum pengiriman formulir DELETE.
3. Validasi `primary key` menggunakan `FILTER_VALIDATE_INT` dengan minimum `1` pada `$idHapus`.
4. Eksekusi `DELETE FROM tbl_kontak_2611500003 WHERE id = ?` dijalankan menggunakan MySQLi Prepared Statement (`mysqli_prepare`, `mysqli_stmt_bind_param`, `mysqli_stmt_execute`, `mysqli_stmt_affected_rows`, `mysqli_stmt_close`).
5. Pola PRG (`header("Location: index.php#contact"); exit;`) dan *flash message* berbasis session diterapkan untuk hasil penghapusan maupun kesalahan.
6. Pengaturan tampilan tombol `.btn-edit` (`#f59e0b`) dan `.btn-delete` (`#dc2626`) sejajar pada `.aksi-data` ditambahkan di `style.css`.

**Hasil pengujian aktual pada `localhost`:**

- **Integrasi CREATE, READ, dan UPDATE:** Penambahan data uji sementara (`id=10`, `"Uji Hapus P15"`) mengembalikan HTTP 302 redirect ke `index.php#contact` dengan pesan `"Data berhasil disimpan ke database."`, dan pembaruan data uji (`id=10`) mengembalikan HTTP 302 redirect dengan pesan `"Perubahan data berhasil disimpan."` serta memperbarui data di basis data.
- **Validasi `primary key` DELETE:** Pengiriman `POST` dengan `aksi=hapus` dan `id=0`, `id=-5`, serta `id=abc` melakukan redirect ke `index.php#contact` dan menampilkan pesan kesalahan `"ID data tidak valid. Penghapusan tidak dapat dilakukan."`; pengiriman dengan `id=9999` menampilkan `"Data tidak ditemukan atau tidak ada data yang dihapus."`.
- **Pembatalan konfirmasi DELETE:** Pengujian pada peramban headless Chrome dengan memilih *Cancel* pada dialog `confirm()` untuk `id=10` tidak mengirimkan permintaan penghapusan dan mempertahankan seluruh 10 record.
- **Penghapusan data, PRG, dan persistensi:** Pengujian pada peramban headless Chrome dengan memilih *OK* pada dialog `confirm()` untuk `id=10` menghapus record tersebut, menampilkan pesan `"Data berhasil dihapus."` satu kali, menyisakan 9 record (`id` `1`–`9`), dan tetap persisten (tanpa pesan flash berulang) setelah halaman dimuat ulang.

**Ekspor dan verifikasi basis data:**

- Berkas ekspor disimpan di `pertemuan-15/db_pwd_2611500003.sql` menggunakan `mysqldump` (`--single-transaction --skip-dump-date --complete-insert --skip-extended-insert --default-character-set=utf8mb4`).
- Verifikasi impor ke basis data sementara `db_uji_ekspor_p15` menghasilkan checksum tabel identik (`3351819092`), jumlah baris sama (`9` baris untuk `id` `1`–`9`), serta indeks `PRIMARY KEY` pada `id`, sebelum basis data sementara dihapus kembali.

**Batasan dan pemeriksaan akhir:**

- Pengembangan hanya mencakup satu tabel (`tbl_kontak_2611500003`), mempertahankan operasi `CREATE`, `READ`, dan `UPDATE` dari baseline P14, serta tidak mengubah artefak pada direktori `pertemuan-14/`.
- Pemeriksaan sintaks `php -l` untuk `index.php`, `koneksi.php`, dan `fungsi.php` lulus tanpa galat, halaman utama serta aset mengembalikan HTTP 200, dan tidak ada kode pengujian sementara aktif yang tertinggal (hanya komentar warisan P11 pada `index.php`).

**Cara menjalankan:**

1. Jalankan Apache dan MySQL melalui Laragon.
2. Impor `pertemuan-15/db_pwd_2611500003.sql` ke basis data `db_pwd_2611500003` jika basis data belum tersedia.
3. Buka `http://localhost/PWD/2627o/ti1a/2611500003%20-%20PWD-%20TI1A%20-%202627O/pertemuan-15/` melalui peramban.
