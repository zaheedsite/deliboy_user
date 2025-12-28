import 'package:flutter/material.dart';

import '../../../core/core.dart';
import '../models/product_model.dart';
import '../widgets/history_product_card.dart';
import 'order_status.dart';
import '../models/order_view_model.dart';

class HistoryDetailPage extends StatelessWidget {
  final OrderView order;
  const HistoryDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20.0),
        children: [
          const Text(
            'Metode Pembayaran',
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700),
          ),
          const SpaceHeight(12.0),
          Image.asset(
            alignment: Alignment.centerLeft,
            Assets.images.payments.ovo.path,
            height: 30.0,
          ),
          const SpaceHeight(6.0),
          const Text(
            'Bayar melalui ewallet',
            style: TextStyle(fontSize: 12.0, color: AppColors.gray3),
          ),
          const SpaceHeight(30.0),
          const Text(
            'Pesanan Kamu',
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700),
          ),
          const SpaceHeight(20.0),
          const DottedDivider(),
          const SpaceHeight(18.0),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: order.products.length,
            separatorBuilder: (context, index) => const Divider(height: 36.0),
            itemBuilder: (context, index) => HistoryProductCard(item: order.products[index]),
          ),
          const SpaceHeight(18.0),
          const Divider(),
          const SpaceHeight(24.0),
          const Text(
            'Detail Pesanan',
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700),
          ),
          const SpaceHeight(20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('No Pesanan', style: TextStyle(color: AppColors.gray3)),
              Text(order.orderNumber, style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
          const SpaceHeight(20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tanggal Pesanan',
                style: TextStyle(color: AppColors.gray3),
              ),
              Text(
                order.createdAt.toFormattedDateTime(),
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SpaceHeight(20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Atas Nama', style: TextStyle(color: AppColors.gray3)),
              Text(order.customerName ?? '-', style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
          const SpaceHeight(40.0),
          const Text(
            'Rincian Biaya',
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700),
          ),
          const SpaceHeight(20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Harga', style: TextStyle(color: AppColors.gray3)),
              Text(
                order.price.currencyFormatRp,
                style: const TextStyle(color: AppColors.gray3),
              ),
            ],
          ),
          const SpaceHeight(20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Ongkos Kirim',
                style: TextStyle(color: AppColors.gray3),
              ),
              Text(
                order.shippingCost.currencyFormatRp,
                style: const TextStyle(color: AppColors.gray3),
              ),
            ],
          ),
          const SpaceHeight(20.0),
          const DottedDivider(),
          const SpaceHeight(20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Pembayaran',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700),
              ),
              Text(
                order.totalBill.currencyFormatRp,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SpaceHeight(30.0),
          // Button.filled(
          //   onPressed: () {
          //     context.push(const OrderStatus());
          //   },
          //   label: 'Lihat Pesanan',
          // ),
        ],
      ),
    );
  }
}
