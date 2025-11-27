import 'package:flutter/material.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  List<Map<String, dynamic>> inventory = [
    {'name': 'Produk A', 'stock': 50, 'minStock': 10},
    {'name': 'Produk B', 'stock': 5, 'minStock': 10}, // Low stock
    {'name': 'Produk C', 'stock': 100, 'minStock': 20},
  ];

  void _updateStock(int index) {
    showDialog(
      context: context,
      builder: (context) {
        int stock = inventory[index]['stock'];
        return AlertDialog(
          title: Text('Update Stok ${inventory[index]['name']}'),
          content: TextField(
            decoration: const InputDecoration(labelText: 'Stok Baru'),
            controller: TextEditingController(text: stock.toString()),
            keyboardType: TextInputType.number,
            onChanged: (value) => stock = int.tryParse(value) ?? 0,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  inventory[index]['stock'] = stock;
                });
                Navigator.of(context).pop();
              },
              child: const Text('Update'),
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
        title: const Text('Stok Barang'),
      ),
      body: ListView.builder(
        itemCount: inventory.length,
        itemBuilder: (context, index) {
          bool isLowStock = inventory[index]['stock'] <= inventory[index]['minStock'];
          return ListTile(
            title: Text(inventory[index]['name']),
            subtitle: Text('Stok: ${inventory[index]['stock']}, Min: ${inventory[index]['minStock']}'),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _updateStock(index),
            ),
            tileColor: isLowStock ? Colors.red[100] : null,
          );
        },
      ),
    );
  }
}