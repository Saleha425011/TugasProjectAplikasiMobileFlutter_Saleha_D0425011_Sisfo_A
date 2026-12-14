import 'package:flutter/material.dart';

import '../theme.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.accent],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            children: [
              Icon(Icons.checkroom, size: 56, color: Colors.white),
              SizedBox(height: 12),
              Text(
                'Stelan Cewe',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Fashion setelan wanita sejak 2024',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Tentang Kami',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Stelan Cewe adalah toko baju setelan wanita yang membantu kamu '
          'tampil rapi dan stylish tanpa bingung mix and match. Setiap set '
          'sudah dipadukan oleh tim kami, dari model formal untuk kerja, '
          'kasual untuk jalan, sampai lounge set untuk santai di rumah.',
          style: TextStyle(height: 1.5, color: AppColors.textMuted),
        ),
        const SizedBox(height: 20),
        const Row(
          children: [
            Expanded(child: _Stat(value: '5K+', label: 'Pelanggan')),
            SizedBox(width: 10),
            Expanded(child: _Stat(value: '120+', label: 'Model')),
            SizedBox(width: 10),
            Expanded(child: _Stat(value: '4.8', label: 'Rating')),
          ],
        ),
        const SizedBox(height: 20),
        const Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.check_circle, color: AppColors.primary),
                title: Text('Bahan nyaman dan berkualitas'),
              ),
              ListTile(
                leading: Icon(Icons.check_circle, color: AppColors.primary),
                title: Text('Ukuran S sampai XXL'),
              ),
              ListTile(
                leading: Icon(Icons.check_circle, color: AppColors.primary),
                title: Text('Pengiriman cepat ke seluruh Indonesia'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
