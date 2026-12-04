# UAS Sistem Basis Data — Skema Employees & Departments

Repository ini berisi hasil pengerjaan Ujian Akhir Semester (UAS) Mandiri mata kuliah **Sistem Basis Data**
## Identitas Mahasiswa

* **Nama:** Muhammad Ghassan Dzul Hannan
* **NIM:** 1251420089
* **Kelas:** 3C
* **Oracle Apex ID:** ID_B633_SQL_S27
* **Program Studi:** Teknik Informatika
* **Fakultas:** Sains dan Teknologi
* **Institusi:** Universitas Islam Negeri Syarif Hidayatullah Jakarta
* **Tahun:** 2026
* **Dosen Pengampu:** Rizal Broer Bahaweres, S.Si, M.Kom
* **Mata Kuliah:** Sistem Basis Data

## Struktur File Repository

* `UAS Mandiri.docx` — Laporan lengkap dokumentasi pengerjaan, penjelasan struktur DDL, hasil tangkapan layar Oracle Data Modeler & Oracle APEX, serta pembahasan soal.
* `schema_employees_clean.sql` — Skrip DDL dan DML yang telah dipilah khusus untuk skema `employees/departments` (8 tabel utama, 1 view, dan 3 sequence).
* `query_jawaban_uas.sql` — Kumpulan kueri SQL untuk menyelesaikan kelima soal *SQL Review Challenge Problems*.
* `Employee via Oracle Data Modeler.png` — Representasi tabel berdasarkan "schema_employees_clean.sql" menggunakan *Oracle Data Modeler*.

## Ringkasan Pengerjaan

1. **Pemilahan Skema DDL:** Menghapus tiga skema lain yang tidak digunakan (`WF_COUNTRIES`, `GLOBAL_FAST_FOODS`, dan `DJS_ON_DEMAND`) sehingga hanya menyisakan skema `employees/departments`.
2. **Validasi Struktur Model:** Melakukan *reverse engineering* pada Oracle SQL Developer Data Modeler untuk memastikan delapan tabel (`REGIONS`, `COUNTRIES`, `LOCATIONS`, `DEPARTMENTS`, `JOBS`, `EMPLOYEES`, `JOB_HISTORY`, dan `JOB_GRADES`) beserta relasi *foreign key*-nya terbentuk sesuai spesifikasi.
3. **Implementasi & Pengujian:** Menjalankan skrip bersih pada Oracle APEX (*SQL Scripts*) tanpa error dan mengeksekusi lima kueri analitik (*aggregate*, *filtering*, *join*, *self-join*, dan *hierarchical query*) pada *SQL Commands*.
