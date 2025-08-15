import 'package:deliboy_user/data/models/response/products_response_model.dart';

class CachedProductModel extends Product {
  final int quantity;
  final DateTime createdAt;

  CachedProductModel({
    required String imageUrl,
    required String name,
    required String description,
    required int price,
    required this.quantity,
    required this.createdAt,
  }) : super(
          image: imageUrl,
          name: name,
          description: description,
          price: price,
        );
}

class OrderHistoryCache {
  static final OrderHistoryCache _instance = OrderHistoryCache._internal();

  factory OrderHistoryCache() => _instance;

  OrderHistoryCache._internal();

  final List<List<CachedProductModel>> _orders = [];

  List<List<CachedProductModel>> get orders => _orders;

  void addOrder(List<CachedProductModel> order) {
    _orders.insert(0, order); // terbaru di atas
  }

  void clear() => _orders.clear();
}
