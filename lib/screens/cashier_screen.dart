import 'package:flutter/material.dart';

class CashierScreen extends StatefulWidget {
  const CashierScreen({super.key});

  @override
  State<CashierScreen> createState() => _CashierScreenState();
}

class _CashierScreenState extends State<CashierScreen> {
  List<Map<String, dynamic>> cart = [];
  double total = 0.0;

  void addToCart(String product, double price) {
    setState(() {
      cart.add({'product': product, 'price': price});
      total += price;
    });
  }

  void removeFromCart(int index) {
    setState(() {
      total -= cart[index]['price'];
      cart.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasir'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(cart[index]['product']),
                  subtitle: Text('Rp ${cart[index]['price']}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () => removeFromCart(index),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Total: Rp $total',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Implement checkout logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Checkout berhasil!')),
              );
              setState(() {
                cart.clear();
                total = 0.0;
              });
            },
            child: const Text('Checkout'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show dialog to add product
          showDialog(
            context: context,
            builder: (context) {
              String product = '';
              double price = 0.0;
              return AlertDialog(
                title: const Text('Tambah Produk'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: const InputDecoration(labelText: 'Produk'),
                      onChanged: (value) => product = value,
                    ),
                    TextField(
                      decoration: const InputDecoration(labelText: 'Harga'),
                      keyboardType: TextInputType.number,
                      onChanged: (value) => price = double.tryParse(value) ?? 0.0,
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Batal'),
                  ),
                  TextButton(
                    onPressed: () {
                      if (product.isNotEmpty && price > 0) {
                        addToCart(product, price);
                        Navigator.of(context).pop();
                      }
                    },
                    child: const Text('Tambah'),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}