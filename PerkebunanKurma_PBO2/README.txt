PERKEBUNAN KURMA - PBO 2
========================

Aplikasi Java Swing (NetBeans) untuk mengelola tabel k_tanaman
pada database MySQL perkebunan_kurma.

CARA PAKAI
1. Buka Laragon, klik Start All (MySQL harus berjalan).
2. Buka phpMyAdmin (Laragon > Menu > MySQL > phpMyAdmin), tab "Import",
   pilih file perkebunan_kurma.sql, lalu klik Import.
   (Database perkebunan_kurma dibuat otomatis. Hanya 4 tabel miliknya
   yang dibuat ulang, database lain tidak tersentuh.)
3. Ekstrak PerkebunanKurma_PBO2.zip.
4. Di NetBeans: File > Open Project > pilih folder PerkebunanKurma_PBO2.
5. Klik Run Project (F6). Jendela utama tampil, klik tombol
   "halaman tanaman" untuk membuka halaman data k_tanaman.

KONEKSI DATABASE (src/konfigdb/crud.java)
  Host localhost, port 3306, database perkebunan_kurma,
  user root, password kosong.
  Library: lib/mysql-connector-j-8.0.33.jar (path relatif di dalam proyek).

CATATAN PENGGUNAAN
- ID K Tanaman dibuat otomatis oleh database. Saat Simpan, field ID
  boleh dikosongkan (kalau terisi, diabaikan).
- ID Investor harus ada di tabel investor (INV001-INV005) dan
  ID Kavling harus ada di tabel kavling (KVL001-KVL005).
- Ubah dan Hapus: klik dulu satu baris di tabel agar ID terisi.
