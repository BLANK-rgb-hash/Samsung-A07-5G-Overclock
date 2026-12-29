# OC MT6835: Galaxy A07 5G (SM-A076*), Linux 6.18

Port dari modul overclock MT6789 (lihat CREDITS.md, lisensi GPL-2.0). **Belum diuji di HP.**

## Build
Push ke GitHub lalu jalankan workflow `build.yml`. Isi `kernel_release` dengan hasil `uname -r` HP lu.
Hasilnya zip KernelSU (`oc_mt6835_a07`).

## Yang berubah
- MFGPLL_CON1: 0x26C -> 0x3C4, plus cek register sebelum ditulis.
- GPU: maks 900 mV (batas signoff driver) dan 1.3 GHz.
- CPU: big stock 2.4 GHz, maks 2.5; little maks 2.2. Tulis voltase mati.
- Default tidak overclock (AUTO_APPLY=0, AUTO_GPU=0, AUTO_CPU=0).
- `config/Module.symvers` cuma berisi simbol yang dipakai.

## Urutan tes
1. `selftest.sh` (cek saja).
2. Dump `cpu_lut_table`, `gpu_opp_table`, `gpu_signed_opp_table` di
   `/sys/module/overclock_mt6835/parameters/`. Cocokkan dengan clock stock.
3. Naikkan satu step, jalankan `selftest.sh apply`, pantau suhu dan `dmesg`.

## Belum terverifikasi
- Register dan batas GPU diambil dari source MT6835 kernel 5.15 (realme), bukan Samsung.
- Alamat Mali `13000000.mali`.
- Apakah firmware benar-benar mengikuti tulisan LUT CPU (cek benchmark, jangan cuma angka sysfs).
