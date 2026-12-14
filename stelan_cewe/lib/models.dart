import 'package:flutter/material.dart';

class Product {
  final String name;
  final String category;
  final int price;
  final int? oldPrice;
  final double rating;
  final List<Color> colors;
  final IconData icon;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.rating,
    required this.colors,
    required this.icon,
  });

  int? get discountPercent => oldPrice == null
      ? null
      : (((oldPrice! - price) / oldPrice!) * 100).round();
}

class Promo {
  final String title;
  final String subtitle;
  final String badge;
  final List<Color> colors;
  final IconData icon;

  const Promo({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.colors,
    required this.icon,
  });
}

String formatRupiah(int value) {
  final s = value.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}

const promos = [
  Promo(
    title: 'Diskon Akhir Tahun 40%',
    subtitle: 'Stelan pilihan harga spesial sampai 31 Desember',
    badge: 'PROMO',
    colors: [Color(0xFFD6336C), Color(0xFFFF8FB1)],
    icon: Icons.local_offer,
  ),
  Promo(
    title: 'Gratis Ongkir Se-Indonesia',
    subtitle: 'Min. belanja Rp 250.000, tanpa kode',
    badge: 'ONGKIR',
    colors: [Color(0xFF7B2D8E), Color(0xFFC77DFF)],
    icon: Icons.local_shipping,
  ),
  Promo(
    title: 'Koleksi Baru: Satin Set',
    subtitle: 'Tampil elegan untuk kerja dan acara santai',
    badge: 'NEW',
    colors: [Color(0xFFE76F51), Color(0xFFF4A261)],
    icon: Icons.auto_awesome,
  ),
];

const products = [
  Product(
    name: 'Stelan Satin Blazer Set',
    category: 'Formal',
    price: 249000,
    oldPrice: 349000,
    rating: 4.8,
    colors: [Color(0xFFFFC2D1), Color(0xFFFF8FB1)],
    icon: Icons.checkroom,
  ),
  Product(
    name: 'Stelan Linen Kemeja & Celana',
    category: 'Kasual',
    price: 199000,
    oldPrice: 279000,
    rating: 4.7,
    colors: [Color(0xFFE9D8A6), Color(0xFFCCB26B)],
    icon: Icons.dry_cleaning,
  ),
  Product(
    name: 'Stelan Knit Lounge Set',
    category: 'Santai',
    price: 169000,
    rating: 4.9,
    colors: [Color(0xFFCDB4DB), Color(0xFFA06CD5)],
    icon: Icons.bedroom_baby,
  ),
  Product(
    name: 'Stelan Rok & Crop Top',
    category: 'Pesta',
    price: 229000,
    oldPrice: 289000,
    rating: 4.6,
    colors: [Color(0xFFBDE0FE), Color(0xFF7CB9E8)],
    icon: Icons.celebration,
  ),
  Product(
    name: 'Stelan Kulot Cargo Set',
    category: 'Kasual',
    price: 189000,
    rating: 4.5,
    colors: [Color(0xFFB7E4C7), Color(0xFF74C69D)],
    icon: Icons.style,
  ),
  Product(
    name: 'Stelan Piyama Katun',
    category: 'Santai',
    price: 139000,
    oldPrice: 179000,
    rating: 4.8,
    colors: [Color(0xFFFFD6A5), Color(0xFFFFB563)],
    icon: Icons.nightlight_round,
  ),
];
