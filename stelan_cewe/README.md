# Stelan Cewe

Landing page penjualan baju stelan cewe dengan Flutter.

## Fitur
- Carousel iklan/promo (auto-slide + indikator)
- Navbar bawah: Beranda, About, Contact
- Card produk (grid), card keunggulan, card info kontak

## Cara menjalankan
Folder platform (android/ios/web) belum disertakan. Jalankan di dalam folder ini:

```bash
flutter create .
flutter pub get
flutter run
```

## Struktur
```
lib/
  main.dart            # app + navbar
  theme.dart           # warna & tema
  models.dart          # data produk & promo (dummy)
  pages/               # home, about, contact
  widgets/             # promo_carousel, product_card
```

Gambar produk memakai placeholder gradien + ikon, jadi tidak perlu internet.
Ganti dengan foto asli lewat `Image.asset` di `product_card.dart`.
