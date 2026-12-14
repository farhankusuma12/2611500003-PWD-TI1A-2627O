# PWD – Pertemuan 14 (UPDATE II)

## Identitas Pengembangan

- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 14
- Topik: CRUD – UPDATE II: Validasi dan Penyimpanan Perubahan Data
- Direktori pengembangan: `pertemuan - 14/`
- Baseline: Kode final P13

## Ruang Lingkup P14

Pengembangan P14 melanjutkan aplikasi P13 dengan menambahkan proses validasi dan penyimpanan
perubahan data melalui operasi UPDATE pada tabel `tbl_kontak_2611500003`.
Ruang lingkup pengembangan meliputi:

1. Pemrosesan formulir edit menggunakan metode POST.
2. Validasi primary key dan data masukan di sisi peladen.
3. Normalisasi masukan sebelum penyimpanan.
4. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
5. Penerapan PRG dan flash message berbasis session.
6. Pemertahanan nilai masukan ketika validasi atau UPDATE tidak berhasil.
7. Pengujian UPDATE dan verifikasi hasil melalui READ.
8. Dokumentasi dan pengelolaan perkembangan kode menggunakan Git/GitHub.
   Operasi CREATE dan READ dari P13 tetap dipertahankan. Operasi DELETE tidak termasuk dalam pembahasan
   P14.

## Catatan Tahapan Pengembangan

**Tahap A – Pendahuluan**

- Posisi P14: Melanjutkan proses UPDATE dari pemilihan data dan formulir edit pada P13.
- Fokus pengembangan: Validasi dan penyimpanan perubahan data.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

## B.1 Pemeriksaan Artefak P13

- Direktori sumber: `pertemuan - 13/`
- Status aplikasi: Dapat dijalankan
- Tampilan profil dan navigasi: Berfungsi
- Fitur READ: Data berhasil ditampilkan
- Formulir edit: Data record berhasil ditampilkan
- Fitur CREATE: Berhasil
  **Catatan hasil pemeriksaan:**
  pemeriksaan aktual aplikasi P13, termasuk kondisi daftar data, formulir edit, dan
  formulir tambah..semuanya berhasil.
  **Status pemeriksaan:** Berhasil
  **Catatan kendala:**
  terjadi kendala saat mengecek parameter id yang tidak valid, tetapi sudah diperbaiki.

  ## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

  **Lokasi direktori proyek:**
  `C: \ laragon \ www\PWD\2627o\ti1a\2611500003 - PWD- TI1A - 2627O\pertemuan-14 \ `
  **Hasil pemeriksaan struktur direktori:**

- `index.php`: Tersedia
- `fungsi.php`: Tersedia
- `koneksi.php`: Tersedia
- `script.js`: Tersedia
- `style.css`: Tersedia
- `README.md`: Tersedia
- `database p13.sql`: Tersedia
- Direktori `img/` dan berkas `foto - profil.jpg`:Tersedia
  **Hasil pemeriksaan layanan:**
- Apache: Berjalan
- MySQL: Berjalan
  **Alamat aplikasi P14:**
  `http://localhost/PWD\2627o\ti1a\2611500003 - PWD- TI1A - 2627O\pertemuan-14/`
  **Hasil pengujian aplikasi:**
- Halaman utama: Dapat diakses
- Tampilan profil dan navigasi: Sesuai
- Penyajian data kontak: Data berhasil ditampilkan
  **Catatan hasil pemeriksaan:**
  hasil pemeriksaan aktual struktur direktori, layanan, dan akses aplikasi. berjalan lancar.
  **Status pemeriksaan:** Berhasil
  **Catatan kendala:**
  Tidak ada

## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: `db_pwd_2611500003`
- Nama tabel: `tbl_kontak_2611500003`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: Ya
- Jumlah record saat pemeriksaan: 8
- Record yang tersedia untuk pengujian: 1,2,3,4,5,6,7,8
  **Hasil pemeriksaan:**
- Basis data tersedia: Ya
- Tabel kontak tersedia: Ya
- Struktur atribut sesuai: Ya
- Primary key dan `AUTO_INCREMENT` sesuai: Ya
- Record kontak tersedia : Ya
  **Catatan hasil pemeriksaan:**
  hasil pemeriksaan aktual basis data, struktur tabel, dan record yang tersedia, berjalan lancar
  **Status pemeriksaan:** Berhasil
  **Catatan kendala:**
  tidak ada

## C. Pemahaman Alur Validasi dan Penyimpanan Perubahan Data

Materi yang telah dipelajari:

1. Alur UPDATE tahap kedua.
2. Pengiriman data formulir edit menggunakan POST.
3. Pemeriksaan metode permintaan dan aksi formulir.
4. Validasi primary key sebelum UPDATE.
5. Normalisasi dan validasi data masukan.
6. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
7. Pola Post - Redirect - Get (PRG) dan flash message.
8. Pemertahanan nilai masukan menggunakan session.
9. Verifikasi perubahan melalui operasi READ.
   **Hasil pemahaman:**
   memahami pembahasan bagian c
   **Status pembelajaran:** Selesai
   **Perubahan kode:** Belum ada. Pembahasan bagian C berfokus pada pemahaman konsep dan alur
   pengembangan P14.

## D.1 Pemeriksaan Struktur Formulir Edit

- Berkas yang diperiksa: `index.php`
- Elemen formulir: `#contactForm`
- Metode formulir: `POST`
- Tujuan pengiriman: `index.php`
- Pencegahan pengiriman pada mode edit: Ditemukan
- Data lama pada formulir edit: Ditampilkan
- Tombol formulir tambah: Tersedia
  **Hasil pemeriksaan aktual:**
  hasil pemeriksaan struktur formulir pada mode tambah dan edit berlajan lancar.
  **Status pemeriksaan:** Selesai

  ## D.2 Mengaktifkan Pengiriman Formulir Edit

- Berkas: `index.php`
- Lokasi perubahan: Elemen pembuka `#contactForm`
- Metode pengiriman: `POST`
- Atribut `onsubmit="return false;"`: Sudah dihapus
  **Hasil pemeriksaan aktual:**
  berhasil
  **Status:** Selesai
  **Catatan:** Pengiriman formulir telah diaktifkan. Informasi aksi dan primary key akan ditambahkan
  pada tahap berikutnya.

## D.3 Menambahkan Aksi Formulir dan Primary Key

- Berkas: `index.php`
- Lokasi penambahan: Setelah elemen pembuka `<form>` dan sebelum `form - feedback`.
- Input tersembunyi `aksi`: Sudah ditambahkan
- Input tersembunyi `id` pada mode edit: Sudah ditambahkan
  **Hasil pemeriksaan formulir edit:**
- Nilai `aksi`: update
- Nilai `id`: 1
  **Hasil pemeriksaan formulir tambah:**
- Nilai `aksi`: tambah
  **Status:** Selesai
  **Catatan kendala:**
  tidak ada

## D.4 Pemisahan Tombol Formulir Tambah dan Edit

**Hasil pemeriksaan formulir tambah:**

- Tombol Kirim: Ditampilkan
- Tombol Batal: Ditampilkan
- Tombol Simpan Perubahan: Ditampilkan
- Tautan Batal: Ditampilkan
- Tujuan tautan Batal: Sesuai
  **Hasil pemeriksaan record tidak ditemukan:**
- Tombol pengiriman formulir: Tidak ditampilkan
  **Catatan hasil pengujian:**
  hasil pengujian berjalan dengan lancar
  **Status:** Selesai
  **Catatan kendala:**
  tidak ada

## E.1 Pemeriksaan Metode Permintaan

- Berkas: `index.php`
- Pemeriksaan: `$_SERVER["REQUEST_METHOD"] === "POST"`
- Kondisi pemeriksaan: Tetap tersedia
- Posisi pemeriksaan: Sebelum pemrosesan data formulir.
  **Hasil pemeriksaan aktual:**
  pemeriksaan tersedia
  **Status:** Selesai

  ## E.2 Pemeriksaan Aksi Formulir

- Berkas: `index.php`
- Variabel aksi: `$aksiForm`
- Nilai yang diizinkan: `tambah` dan `update`
- Pemeriksaan menggunakan: `in_array()`
- Penanganan aksi tidak valid: Session, redirect, dan `exit`.
  **Hasil pemeriksaan aktual:**
  sesuai
  **Status:** Selesai
  **Catatan kendala:**
  tidak ada

  ## E.3 Validasi Primary Key

- Berkas: `index.php`
- Variabel masukan: `$idInput`
- Variabel hasil validasi: `$idUpdate`
- Sumber nilai: `$_POST["id"]`
- Fungsi validasi: `FILTER_VALIDATE_INT`
- Batas minimum: `1`
- Penanganan primary key tidak valid: Session, redirect, dan `exit`.
  **Hasil pemeriksaan aktual:**
  berjalan dengan baik
  **Status:** Selesai

  ## E.4 Pemeriksaan Penanganan Permintaan Tidak Valid

  **Hasil pemeriksaan kode:**

- Aksi formulir tidak valid: Ditangani
- Primary key tidak valid: Ditangani
- Pesan kesalahan disimpan melalui session: Ya
- Redirect dilakukan: Ya
- Pemrosesan dihentikan menggunakan `exit`: Ya
- Urutan pemeriksaan: Sesuai
  **Catatan hasil pemeriksaan:**
  sesuai
  **Status:** Selesai
  **Catatan kendala:**
  tidak ada

## F.1 Pengambilan Data Masukan Formulir

- Berkas: `index.php`
- Sumber data: `$_POST`
- Data teks: nama, email, semester, tanggal, jenis pesan, program studi, dan pesan.
- Data checkbox: `minat`
- Pemeriksaan tipe data: `is_string()` dan `is_array()`
- Pembatasan pilihan checkbox: `HTML` dan `CSS`
- Penghapusan pilihan ganda: `array_unique()`

**Hasil pemeriksaan aktual:**

Seluruh elemen formulir diambil melalui `$_POST` di dalam blok `POST` menggunakan `is_string()` dan `trim()`, sedangkan pilihan checkbox `minat` diperiksa sebagai larik dengan `is_array()`, dibatasi pada `HTML` dan `CSS`, dan dihapus duplikasinya dengan `array_values(array_unique($minatValid))`.

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## F.2 Normalisasi Data Masukan

- Normalisasi teks: `trim()`
- Pembatasan checkbox: `in_array()` dengan nilai `HTML` dan `CSS`
- Penghapusan duplikasi: `array_unique()`
- Penyusunan ulang indeks: `array_values()`

**Hasil pemeriksaan aktual:**

Normalisasi data teks menggunakan `trim()` dan pembatasan serta deduplikasi checkbox `minat` melalui `$minatValid = array_values(array_unique($minatValid));` berada di dalam blok `POST` setelah proses `foreach`.

**Status:** Selesai

**Catatan kendala:**

Tidak ada.


## F.3 Validasi Data Masukan

Validasi sisi peladen telah disesuaikan untuk memeriksa nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.

**Hasil pemeriksaan aktual:**

- Nama: Sesuai
- Email: Sesuai
- Semester: Sesuai
- Tanggal: Sesuai
- Jenis pesan: Sesuai
- Minat: Sesuai
- Program studi: Sesuai
- Pesan: Sesuai

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## F.4 Penyusunan Nilai Masukan

- Nama larik: `$oldInput`
- Jumlah elemen: 8
- Data yang disimpan: nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.

**Hasil pemeriksaan aktual:**

Seluruh delapan elemen formulir telah disusun pada larik `$oldInput` dengan kunci sesuai nama kolom dan elemen formulir (`nama`, `email`, `semester` memakai `$semesterForm`, `tanggal`, `jenis_pesan`, `minat` memakai `$minatValid`, `prodi`, dan `pesan`).

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## F.5 Penanganan Kesalahan Validasi

- Pemeriksaan kesalahan: `count($errors) > 0`
- Session pesan kesalahan: `$_SESSION["form_errors"]`
- Session nilai masukan: `$_SESSION["old_input"]`
- Penghapusan pesan keberhasilan sebelumnya: `unset($_SESSION["status_validasi"])`
- Proses penyimpanan hanya dilanjutkan jika tidak terdapat kesalahan.

**Hasil pemeriksaan aktual:**

Struktur percabangan `if (count($errors) > 0) ... elseif ($aksiForm === "update") ... else ...` sudah diterapkan sehingga kesalahan validasi menyimpan `$_SESSION["form_errors"]`, `$_SESSION["old_input"]`, dan menghapus `$_SESSION["status_validasi"]`, sementara proses CREATE pada cabang `else` tetap dipertahankan.

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## G.1 Pemeriksaan Keberadaan Record

- Berkas: `index.php`
- Variabel kueri: `$sqlCek`
- Tabel: `tbl_kontak_2611500003`
- Kondisi pencarian: `WHERE id = ?`
- Variabel statement: `$stmtCek`
- Variabel hasil pemeriksaan: `$recordAda`
- Parameter: `$idUpdate`
- Tipe parameter: `i`

**Hasil pemeriksaan aktual:**

Kueri `SELECT id FROM tbl_kontak_2611500003 WHERE id = ?` disiapkan menggunakan `mysqli_prepare()` dan mengikat `$idUpdate` bertipe `i` sebelum proses UPDATE dijalankan.

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## G.2 Penyusunan Kueri UPDATE

- Nama tabel: `tbl_kontak_2611500003`
- Variabel kueri: `$sqlUpdate`
- Jumlah atribut yang diperbarui: 8
- Kondisi record: `WHERE id = ?`
- Penggabungan pilihan minat: `implode(", ", $minatValid)`

**Hasil pemeriksaan aktual:**

Kueri `$sqlUpdate` menyasar satu tabel (`tbl_kontak_2611500003`), memperbarui delapan atribut (`nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) dengan `WHERE id = ?`, setelah `$minat` dibentuk menggunakan `implode(", ", $minatValid)`.

**Status:** Selesai

## G.3 Persiapan Kueri UPDATE

- Fungsi: `mysqli_prepare()`
- Koneksi: `$koneksi`
- Kueri: `$sqlUpdate`
- Variabel statement: `$stmtUpdate`

**Hasil pemeriksaan aktual:**

Statement `$stmtUpdate` disiapkan menggunakan `mysqli_prepare($koneksi, $sqlUpdate)` tepat setelah penyusunan `$sqlUpdate`.

**Status:** Selesai

## G.4 Pengikatan Parameter UPDATE

- Fungsi: `mysqli_stmt_bind_param()`
- Statement: `$stmtUpdate`
- String tipe: `ssisssssi`
- Jumlah parameter: 9
- Primary key: `$idUpdate`

**Hasil pemeriksaan aktual:**

Jumlah placeholder pada `$sqlUpdate` adalah 9, urutan variabel sesuai placeholder (`$nama`, `$email`, `$semesterValid`, `$tanggal`, `$jenisPesan`, `$minat`, `$prodi`, `$pesan`, `$idUpdate`), dan string tipe `ssisssssi` berjumlah 9 karakter.

**Status:** Selesai

## G.5 Eksekusi Kueri UPDATE

- Fungsi eksekusi: `mysqli_stmt_execute()`
- Statement: `$stmtUpdate`
- Pesan keberhasilan: `$_SESSION["status_validasi"]`
- Pesan kegagalan: `$_SESSION["form_errors"]`
- Pemertahanan nilai masukan: `$_SESSION["old_input"]`
- Penutupan statement: `mysqli_stmt_close()`

**Hasil pemeriksaan aktual:**

Pemanggilan `mysqli_stmt_execute($stmtUpdate)` ditempatkan setelah `mysqli_stmt_bind_param()` di dalam `if ($stmtUpdate)`, menangani hasil berhasil dan gagal ke session, serta menutup statement melalui `mysqli_stmt_close($stmtUpdate)`.

**Status:** Selesai

## G.6 Penanganan Hasil dan Kegagalan UPDATE

**Hasil pemeriksaan kode:**

- Record tidak ditemukan atau tidak dapat diperiksa: Ditangani
- Kueri UPDATE gagal disiapkan: Ditangani
- Eksekusi UPDATE gagal: Ditangani
- Eksekusi UPDATE berhasil: Ditangani
- Nilai masukan dipertahankan ketika gagal: Ya
- Statement ditutup: Ya
- Kode CREATE P13 tetap dipertahankan: Ya

**Catatan hasil pemeriksaan:**

Struktur cabang `elseif ($aksiForm === "update")` menangani pemeriksaan keberadaan record, kegagalan persiapan statement, kegagalan eksekusi, dan keberhasilan UPDATE, sedangkan cabang `else` mempertahankan seluruh kode `INSERT` CREATE dari baseline.

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## H.1 Memahami Pola PRG

- Metode pengiriman formulir: POST
- Metode setelah redirect: GET
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`
- Penyimpanan pesan sementara: Session

**Hasil pemeriksaan aktual:**

Formulir tambah dan edit mengirimkan permintaan menggunakan `method="post"`, pemrosesan `POST` dijalankan sebelum keluaran HTML dengan `header("Location: ...")` dan `exit`, dan halaman hasil dimuat ulang dengan metode `GET`.

**Status:** Selesai

## H.2 Penentuan Tujuan Redirect

- Variabel pemeriksaan: `$updateGagal`
- Kondisi: Aksi `update` dan terdapat pesan kesalahan.
- Tujuan ketika UPDATE gagal: `index.php?id={id}#contact`
- Tujuan ketika UPDATE berhasil: `index.php#contact`
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`

**Hasil pemeriksaan aktual:**

Variabel `$updateGagal` mengecek `($aksiForm === "update" && count($_SESSION["form_errors"] ?? []) > 0)` dan menentukan `$tujuan` menuju `index.php?id=" . $idUpdate . "#contact"` saat UPDATE gagal atau `index.php#contact` saat berhasil maupun CREATE, diakhiri satu kali `header()` dan `exit`.

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## H.3 Pemertahanan Konteks Edit

**Hasil pemeriksaan kode:**

- Kondisi kegagalan UPDATE: Sesuai
- Primary key disertakan pada tujuan redirect ketika gagal: Ya
- Tujuan redirect ketika gagal: `index.php?id={id}#contact`
- Tujuan redirect ketika berhasil: `index.php#contact`

**Catatan hasil pemeriksaan:**

Seluruh kondisi gagal UPDATE setelah validasi primary key (validasi input gagal, record tidak ditemukan, prepare gagal, dan eksekusi gagal) mengisi `$_SESSION["form_errors"]`, sehingga `$updateGagal` mengarahkan pengguna kembali ke `index.php?id={id}#contact` sedangkan UPDATE berhasil mengarahkan ke `index.php#contact`.

**Status:** Selesai

## H.4 Penampilan Flash Message

- Variabel pesan kesalahan: `$errors`
- Variabel pesan keberhasilan: `$statusValidasi`
- Tampilan pesan kesalahan: `form-feedback-error`
- Tampilan pesan keberhasilan: `form-feedback-success`
- Fungsi penanganan keluaran: `bersihkan()`

**Hasil pemeriksaan aktual:**

- Pesan kesalahan: Tersedia
- Pesan keberhasilan: Tersedia
- Posisi pesan: Sebelum formulir

**Status:** Selesai

## H.5 Pengelolaan Flash Message dan Session

**Hasil pemeriksaan aktual:**

- Pengambilan `form_errors`: Sesuai
- Pengambilan `status_validasi`: Sesuai
- Pengambilan `old_input`: Sesuai
- Pemeriksaan `hasOldInput`: Belum ditambahkan pada tahap H.5 (ditambahkan pada tahap I.2 sesuai urutan modul)
- Pengambilan `blokir_form`: Sesuai
- Penghapusan session setelah diambil: Sesuai

**Status:** Selesai

**Catatan kendala:**

Tidak ada.

## I.1 Penyimpanan Nilai Masukan ke Session

**Hasil pemeriksaan kode:**

- Validasi gagal: Tersedia
- Record tidak ditemukan: Tersedia
- Kueri UPDATE gagal disiapkan: Tersedia
- Eksekusi UPDATE gagal: Tersedia

**Catatan hasil pemeriksaan:**

Seluruh keempat kondisi kegagalan di dalam blok `POST` telah menyimpan `$oldInput` ke `$_SESSION["old_input"]`.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**

Tidak ada.

## I.2 Pengambilan Nilai Masukan dari Session

**Hasil pemeriksaan kode:**

- Pengambilan `$oldInput`: Sesuai
- Deklarasi `$hasOldInput`: Sesuai
- Penghapusan `$_SESSION["old_input"]`: Sesuai
- Urutan penempatan kode: Sesuai

**Catatan hasil pemeriksaan:**

Variabel `$oldInput` dan `$hasOldInput = isset($_SESSION["old_input"]);` diambil sebelum `unset($_SESSION["old_input"]);` dan ditempatkan sebelum penentuan sumber nilai formulir.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**

Tidak ada.

## I.3 Penentuan Sumber Nilai Formulir

**Hasil pemeriksaan kode:**

- `$nilaiForm` menggunakan `$dataEdit` ketika record ditemukan dan tidak terdapat old input: Sesuai
- `$nilaiForm` menggunakan `$oldInput` ketika old input tersedia: Sesuai
- `$minatForm` menggunakan sumber nilai yang sesuai: Sesuai

**Catatan hasil pemeriksaan:**

Kedua variabel `$nilaiForm` dan `$minatForm` memakai kondisi `($recordDitemukan && !$hasOldInput)` dan ditempatkan setelah pengambilan nilai session.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**

Tidak ada.

## I.4 Pengujian Pemertahanan Nilai Formulir

**Data record yang diuji:**

- ID record: 8
- Nama: Aril Pratama

**Hasil pengujian:**

| Elemen formulir | Hasil tampilan |
| -------------------- | --------------------- |
| Nama | Sesuai |
| Email | Sesuai |
| Semester | Sesuai |
| Tanggal | Sesuai |
| Radio jenis pesan | Sesuai |
| Checkbox minat | Sesuai |
| Select program studi | Sesuai |
| Pesan | Sesuai |

**Catatan hasil pengujian:**

Pengujian UPDATE pada record ID `8` dengan `semester=0` serta perubahan nilai di seluruh delapan elemen (`nama="Aril Uji I4"`, `email="aril.i4@example.com"`, `tanggal="2026-12-22"`, `jenis_pesan="pertanyaan"`, `minat[]=["HTML"]`, `prodi="SI"`, `pesan="Uji pemertahanan I4 pada folder PWD."`) melakukan redirect kembali ke `index.php?id=8#contact`, menampilkan pesan `"Semester harus berupa angka 1 sampai 14."`, dan mempertahankan seluruh nilai masukan pada semua elemen formulir.

**Status pengujian:** Berhasil

**Catatan kendala:**

Tidak ada.

## I.5 Pengujian Primary Key dan Record Tidak Ditemukan

**Hasil pengujian primary key tidak valid:**

- ID yang diuji: `-90`, `0` (GET dan POST `aksi=update`)
- Pesan kesalahan: Ditampilkan
- Formulir: Diblokir melalui session pada POST (`$_SESSION["blokir_form"] = true;`; kondisi penampilan `if (!$blokirForm)` pada HTML diterapkan pada tahap J.3; pada GET `?id=-90` dan `?id=0` pesan `"ID data tidak valid."` tampil tanpa tombol pengiriman)

**Hasil pengujian record tidak ditemukan:**

- ID yang diuji: `99`
- Pesan kesalahan: Ditampilkan
- Formulir edit: Ditampilkan
- Tombol Simpan Perubahan: Tidak ditampilkan

**Catatan hasil pengujian:**

Pengujian GET `?id=-90` dan `?id=0` menampilkan pesan `"ID data tidak valid."` tanpa tombol kirim/simpan, serta POST `aksi=update` dengan `id=-90` melakukan redirect ke `index.php#contact` dan menampilkan `"ID data tidak valid. Perubahan tidak dapat disimpan."`. Pengujian GET dan POST `aksi=update` dengan `id=99` menampilkan `"Data dengan ID tersebut tidak ditemukan."` dan `"Data yang akan diubah tidak ditemukan atau tidak dapat diperiksa."`, formulir edit tetap tampil, dan tombol `Simpan Perubahan` tidak ditampilkan.

**Status pengujian:** Berhasil

**Catatan kendala:**

Tidak ada.

## J.1 Memastikan Pemisahan Aksi Formulir

**Hasil pemeriksaan formulir tambah:**

- Nilai `aksi`: tambah
- Primary key: Tidak dikirimkan

**Hasil pemeriksaan formulir edit:**

- Nilai `aksi`: update
- Primary key: 8

**Hasil pemeriksaan record tidak ditemukan:**

- Aksi UPDATE: Tidak dikirimkan
- Primary key UPDATE: Tidak dikirimkan

**Catatan hasil pemeriksaan:**

Pengujian pada `index.php`, `index.php?id=8#contact`, dan `index.php?id=99#contact` memastikan bahwa mode tambah hanya mengirim hidden input `aksi="tambah"`, mode edit dengan record ditemukan mengirim `aksi="update"` dan `id="8"`, dan mode edit dengan record tidak ditemukan tidak merender kedua hidden input tersebut.

**Status:** Selesai

## J.2 Memastikan Formulir Edit Berdasarkan Record

**Hasil pemeriksaan record ditemukan:**

- Data awal formulir: Ditampilkan
- Tombol Simpan Perubahan: Ditampilkan
- Tautan Batal: Ditampilkan

**Hasil pemeriksaan record tidak ditemukan:**

- Pesan data tidak ditemukan: Ditampilkan
- Tombol pengiriman formulir: Tidak ditampilkan

**Hasil pemeriksaan mode tambah:**

- Tombol Kirim: Ditampilkan
- Tombol Batal: Ditampilkan

**Catatan hasil pengujian:**

Pengujian pada `index.php?id=8#contact` menampilkan data awal record, tombol `Simpan Perubahan`, dan tautan `Batal` ke `index.php#contact`. Pada `index.php?id=99#contact`, pesan `"Data dengan ID tersebut tidak ditemukan."` ditampilkan dan tombol pengiriman tidak tersedia. Pada mode tambah `index.php`, tombol `Kirim` dan `Batal` tetap tampil.

**Status:** Selesai

## J.3 Menerapkan dan Menguji Kondisi Penampilan Formulir

- Kondisi penampilan: `if (!$blokirForm)`
- Pengujian kondisi normal: Formulir ditampilkan
- Pengujian sementara `$blokirForm = true`: Formulir disembunyikan
- Setelah perintah sementara dihapus: Formulir ditampilkan
- Perintah pengujian sementara: Sudah dihapus

**Catatan hasil pengujian:**

Saat kondisi normal, `#contactForm` ditampilkan. Ketika perintah sementara `$blokirForm = true; #sementara` ditambahkan sebelum `unset($_SESSION["blokir_form"])`, formulir disembunyikan sementara `#contact` dan daftar `#hasilKontak` tetap tampil. Setelah baris sementara dihapus, formulir tampil kembali dan pengiriman POST `aksi=update` dengan `id=0` juga memblokir form lalu memulihkannya pada pemuatan ulang berikutnya.

**Status:** Selesai

## J.4 Memverifikasi Hasil UPDATE melalui READ

**Data record yang diuji:**

- ID record: 8
- Nama sebelum UPDATE: Aril Pratama
- Nama setelah UPDATE: Aril Wijaya

**Hasil pengujian:**

- Proses UPDATE: Berhasil
- Pesan keberhasilan: Ditampilkan
- Data terbaru pada READ: Ditampilkan
- Kesesuaian data hasil READ: Sesuai

**Catatan hasil pengujian:**

Pengiriman perubahan pada record ID `8` (`nama` menjadi `Aril Wijaya`, `email` menjadi `aril.wijaya@gmail.com`, `semester` menjadi `3`, `jenis_pesan` menjadi `pertanyaan`, `minat` menjadi `HTML, CSS`, `prodi` menjadi `TI`, dan `pesan` menjadi `Pengujian UPDATE dan READ P14 berhasil disimpan.`) berhasil redirect ke `index.php#contact`, menampilkan flash message `"Perubahan data berhasil disimpan."`, memperbarui tampilan pada daftar READ `#hasilKontak` secara persisten saat dimuat ulang, tanpa mengubah record ID `1`–`7`, serta jalur validasi `aksi=tambah` tetap berjalan terpisah.

**Status:** Berhasil

**Catatan kendala:**

Tidak ada.