import 'package:flutter/material.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  List<Map<String, dynamic>> transactions = [
    {
      'id': '001',
      'date': '2023-11-27',
      'items': ['Produk A', 'Produk B'],
      'total': 30000.0,
      'customer': 'John Doe'
    },
    {
      'id': '002',
      'date': '2023-11-26',
      'items': ['Produk C'],
      'total': 15000.0,
      'customer': 'Jane Smith'
    },
  ];

  void _viewTransactionDetail(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Detail Transaksi ${transactions[index]['id']}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tanggal: ${transactions[index]['date']}'),
              Text('Pelanggan: ${transactions[index]['customer']}'),
              const Text('Item:'),
              ...transactions[index]['items'].map<Widget>((item) => Text('- $item')).toList(),
              Text('Total: Rp ${transactions[index]['total']}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
      ),
      body: ListView.builder(
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Transaksi ${transactions[index]['id']}'),
            subtitle: Text('${transactions[index]['date']} - Rp ${transactions[index]['total']}'),
            onTap: () => _viewTransactionDetail(index),
          );
        },
      ),
    );
  }
}