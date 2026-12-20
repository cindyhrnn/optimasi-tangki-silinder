# Optimasi Desain Tangki Silinder

Tugas Pemrosesan Sinyal dan Optimisasi, Kelas B, Semester Ganjil 2026/2027
Teknik Fisika ITS

- Firismanda Cindy Hurun Aini (5009231097)
- Olivia Apriliane Toim (5009231157)

Program mencari jari-jari `r` dan tinggi `h` tangki silinder tertutup bervolume 1 m^3
dengan luas permukaan terkecil. Solusi analitik dibandingkan dengan `fminbnd` dan
Genetic Algorithm.

## Cara menjalankan

Simpan semua file dalam satu folder, buka folder itu di MATLAB, lalu jalankan:

```matlab
optimasi_tangki
```

| File | Isi |
|---|---|
| `optimasi_tangki.m` | program utama: analitik, fminbnd, GA, tabel, dan grafik |
| `ga_manual.m` | Genetic Algorithm tanpa toolbox |

Jika Global Optimization Toolbox terpasang, program juga menampilkan hasil fungsi `ga`.
