# TODO - Restore & Perbaikan Database aw-laundry

- [x] Analisis struktur SQL vs migration Laravel (users/pelanggans/hargas/transaksis + kolom tambahan).
- [x] Pastikan nama database target adalah `aw_laundry`.
- [x] Buat file full restore baru: `database_full_aw_laundry.sql` (match untuk web + tabel default Laravel).
- [ ] (Instruksi eksekusi) Import `database_full_aw_laundry.sql` ke MySQL (database `aw_laundry`).
- [ ] Cek apakah aplikasi perlu run migration: `php artisan migrate`.
- [ ] Login/akses role dan CRUD transaksi (verifikasi halaman berfungsi).

