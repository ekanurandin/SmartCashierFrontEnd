import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Laporan Penjualan Harian'),
            subtitle: const Text('Total penjualan hari ini: Rp 150,000'),
            onTap: () {
              // Navigate to detailed sales report
            },
          ),
          ListTile(
            title: const Text('Laporan Stok'),
            subtitle: const Text('Produk dengan stok rendah: 2'),
            onTap: () {
              // Navigate to inventory report
            },
          ),
          ListTile(
            title: const Text('Laporan Pelanggan'),
            subtitle: const Text('Total pelanggan aktif: 50'),
            onTap: () {
              // Navigate to customer report
            },
          ),
          ListTile(
            title: const Text('Laporan Keuangan'),
            subtitle: const Text('Pendapatan bulan ini: Rp 2,500,000'),
            onTap: () {
              // Navigate to financial report
            },
          ),
        ],
      ),
    );
  }
}