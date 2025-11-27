import 'package:flutter/material.dart';

class AiRecommendationScreen extends StatefulWidget {
  const AiRecommendationScreen({super.key});

  @override
  State<AiRecommendationScreen> createState() => _AiRecommendationScreenState();
}

class _AiRecommendationScreenState extends State<AiRecommendationScreen> {
  List<Map<String, dynamic>> recommendations = [
    {'product': 'Produk A', 'reason': 'Berdasarkan pembelian sebelumnya', 'confidence': 0.85},
    {'product': 'Produk C', 'reason': 'Populer di kalangan pelanggan serupa', 'confidence': 0.72},
    {'product': 'Produk D', 'reason': 'Tren penjualan meningkat', 'confidence': 0.68},
  ];

  void _refreshRecommendations() {
    // Simulate AI processing
    setState(() {
      recommendations = [
        {'product': 'Produk B', 'reason': 'Rekomendasi berdasarkan waktu', 'confidence': 0.90},
        {'product': 'Produk A', 'reason': 'Berdasarkan pembelian sebelumnya', 'confidence': 0.85},
        {'product': 'Produk E', 'reason': 'Produk baru dengan potensi tinggi', 'confidence': 0.75},
      ];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Rekomendasi diperbarui!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Rekomendasi Produk'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshRecommendations,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: recommendations.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(recommendations[index]['product']),
              subtitle: Text(recommendations[index]['reason']),
              trailing: Text('${(recommendations[index]['confidence'] * 100).toStringAsFixed(0)}%'),
            ),
          );
        },
      ),
    );
  }
}