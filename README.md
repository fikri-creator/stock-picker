# HungryHub Engineering Assignment - Stock Picker

Repository ini berisi penyelesaian tantangan algoritma **Stock Picker** yang diimplementasikan menggunakan bahasa pemrograman **Ruby**.

## Deskripsi Tugas

Method `#stock_picker` menerima sebuah array berisi harga saham (di mana setiap elemen mewakili harga pada hari yang berurutan). Method ini mengembalikan sepasang hari (berupa index array dimulai dari 0) yang mewakili **hari terbaik untuk membeli** dan **hari terbaik untuk menjual** demi mendapatkan keuntungan (_profit_) maksimal.

### Ketentuan Utama:

1. Anda harus membeli saham terlebih dahulu sebelum bisa menjualnya (`hari_beli < hari_jual`).
2. Mampu menangani _edge cases_ seperti ketika harga terendah berada di hari terakhir atau harga tertinggi berada di hari pertama.

---

## Logika Algoritma

Algoritma ini menggunakan pendekatan _nested loop_ (perulangan bersarang) untuk mengecek setiap kombinasi hari pembelian dan penjualan:

1. Loop pertama menentukan `buy_day` (hari beli).
2. Loop kedua menentukan `sell_day` (hari jual) yang dimulai dari `buy_day + 1` (karena tidak bisa menjual di hari yang sama atau hari sebelumnya).
3. Setiap kombinasi dihitung profitnya (`harga_jual - harga_beli`). Jika profitnya lebih besar dari profit maksimum sebelumnya, sistem akan mencatat pasangan hari tersebut.

---

## Cara Menjalankan Project

### Prasyarat

Pastikan Anda sudah menginstal **Ruby** di komputer Anda (versi `2.7.x` ke atas direkomendasikan).

### Langkah Menjalankan

1. Buka terminal di dalam folder project ini.
2. Jalankan perintah berikut:
   ```bash
   ruby stock_picker.rb
   ```
