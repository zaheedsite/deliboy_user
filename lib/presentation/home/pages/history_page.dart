import 'package:flutter/material.dart';

import '../../../core/core.dart';
import '../models/product_model.dart';
import '../widgets/history_card.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    final orders = [
      [
        ProductModel(
          imageUrl: 'http://192.168.43.16:8000/outputs/products/1749573075.jpg',
          name: 'Sate Kambing',
          description: 'Ayam yang dibumbui dengan campuran rempah khas',
          price: 30000,
          quantity: 1,
          createdAt: DateTime.now().subtract(const Duration(seconds: 13)),
        ),
        ProductModel(
          imageUrl: 'http://192.168.43.16:8000/outputs/products/1749574776.jpg',
          name: 'Es Teh Jumbo',
          description: 'Ayam yang dibumbui dengan campuran rempah khas',
          price: 5000,
          quantity: 2,
          createdAt: DateTime.now().subtract(const Duration(seconds: 23)),
        ),
      ],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body:
          orders.isEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.icons.alert.empty.svg(),
                    const SpaceHeight(20.0),
                    const Text(
                      'Riwayat pesanan akan  kamu lihat di sini',
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              )
              : ListView.separated(
                padding: const EdgeInsets.all(20.0),
                itemCount: orders.length,
                separatorBuilder: (context, index) => const SpaceHeight(10.0),
                itemBuilder:
                    (context, index) => HistoryCard(histories: orders[index]),
              ),
    );
  }
}
