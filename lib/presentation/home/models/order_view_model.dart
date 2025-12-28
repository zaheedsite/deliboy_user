import 'dart:math';

import '../../../core/core.dart';
import 'package:deliboy_user/core/constants/variables.dart';
import 'product_model.dart';

class OrderView {
  final String orderNumber;
  final DateTime createdAt;
  final List<ProductModel> products;
  final int price; // sum of item prices
  final int shippingCost;
  final int totalBill;
  final String? customerName;

  OrderView({
    required this.orderNumber,
    required this.createdAt,
    required this.products,
    required this.price,
    required this.shippingCost,
    required this.totalBill,
    this.customerName,
  });

  factory OrderView.fromOrderHistory(dynamic order) {
    // order is OrderHistory model from backend
    final List<dynamic> items = List.from(order.orderItems ?? []);
    final products = items.map((dynamic it) {
      final prod = it.product;
      return ProductModel(
        imageUrl: '${Variables.baseUrl}/outputs/products/${prod?.image ?? ''}',
        name: prod?.name ?? '',
        description: prod?.description ?? '',
        price: it.price ?? prod?.price ?? 0,
        quantity: it.quantity ?? 0,
        createdAt: order.createdAt ?? DateTime.now(),
      );
    }).toList();

    final sumPrice = items.fold<int>(0, (int prev, dynamic it) {
      final num priceNum = (it.price ?? 0);
      final num qtyNum = (it.quantity ?? 1);
      return prev + (priceNum * qtyNum).toInt();
    });
    final shipping = order.shippingCost ?? 0;
    final total = order.totalBill ?? order.totalPrice ?? (sumPrice + shipping);

    // Use backend id when available for stable order number, fallback to random
    final idPart = order.id != null ? order.id.toString() : Random().nextInt(999999).toString();
    final orderNumber = 'ORD-$idPart';

    final customerName = order.user?.name ?? order.restaurant?.name ?? null;

    return OrderView(
      orderNumber: orderNumber,
      createdAt: order.createdAt?.toLocal() ?? DateTime.now(),
      products: products,
      price: sumPrice,
      shippingCost: shipping,
      totalBill: total,
      customerName: customerName,
    );
  }
}
