import 'package:deliboy_user/data/models/response/products_response_model.dart';

import '../../../data/models/request/order_request_model.dart';

class OrderItemModel {
  Product product;
  int quantity;
  OrderItemModel({
    required this.product,
    required this.quantity,
  });

  //toOrderItem
  OrderItem toOrderItem() {
    return OrderItem(
      productId: product.id!,
      quantity: quantity,
    );
  }
}
