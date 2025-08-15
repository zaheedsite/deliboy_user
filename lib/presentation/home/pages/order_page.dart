import 'package:deliboy_user/data/models/response/auth_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:deliboy_user/core/core.dart';
import 'package:deliboy_user/data/models/request/order_request_model.dart';
import 'package:deliboy_user/presentation/home/bloc/checkout/checkout_bloc.dart';
import 'package:deliboy_user/presentation/home/bloc/order/order_bloc.dart';
import 'package:deliboy_user/presentation/home/bloc/current_restaurant/current_restaurant_bloc.dart';
import 'package:deliboy_user/presentation/home/models/order_item_model.dart';
import 'package:deliboy_user/presentation/home/widgets/order_card.dart';
import 'package:deliboy_user/presentation/home/widgets/order_delivery_address.dart';
import 'package:deliboy_user/presentation/home/widgets/order_summary.dart';
import 'payment_page.dart';

// Import tetap sama

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order')),
      body: BlocBuilder<CheckoutBloc, CheckoutState>(
        builder: (context, state) {
          List<OrderItemModel> orders = [];

          state.maybeWhen(
            success: (order, totalPrice, totalQuantity, deliveryCost) {
              orders = order;
            },
            orElse: () {},
          );

          if (orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.icons.alert.cartempty.image(width: 120, height: 120),
                  const SpaceHeight(20.0),
                  const Text(
                    'Belum ada Pesanan',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              const SpaceHeight(16.0),
              const OrderDeliveryAddress(),
              const SpaceHeight(20.0),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: orders.length,
                separatorBuilder: (context, index) => const SpaceHeight(10.0),
                itemBuilder: (context, index) => OrderCard(item: orders[index]),
              ),
              const SpaceHeight(40.0),
              const OrderSummary(),
              const SpaceHeight(36.0),

              BlocBuilder<CurrentRestaurantBloc, CurrentRestaurantState>(
                builder: (context, restState) {
                  int restaurantId = 0;
                  restState.maybeWhen(
                    success: (restaurant) {
                      restaurantId = restaurant.id ?? 0;
                    },
                    orElse: () {},
                  );

                  return BlocBuilder<CheckoutBloc, CheckoutState>(
                    builder: (context, checkState) {
                      int shippingCost = 0;
                      List<OrderItem> orderItems = [];

                      checkState.maybeWhen(
                        success: (order, totalPrice, totalQty, deliveryCost) {
                          orderItems =
                              order.map((e) => e.toOrderItem()).toList();
                          shippingCost = deliveryCost;
                        },
                        orElse: () {},
                      );

                      return BlocListener<OrderBloc, OrderState>(
                        listener: (context, orderState) {
                          orderState.maybeWhen(
                            success: (orderResponse) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) =>
                                          PaymentPage(order: orderResponse),
                                ),
                              );
                            },
                            error: (msg) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(msg)));
                            },
                            orElse: () {},
                          );
                        },
                        child: BlocBuilder<OrderBloc, OrderState>(
                          builder: (context, orderState) {
                            final isLoading = orderState.maybeWhen(
                              loading: () => true,
                              orElse: () => false,
                            );

                            return Button.filled(
                              onPressed: () {
                                if (isLoading) return;

                                print(">>> Kirim order: $restaurantId");
                                if (restaurantId == 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Restoran belum dipilih"),
                                    ),
                                  );
                                  return;
                                }

                                context.read<OrderBloc>().add(
                                  OrderEvent.processOrder(
                                    restaurantId,
                                    shippingCost,
                                    orderItems,
                                  ),
                                );
                              },
                              label:
                                  isLoading ? 'Memproses...' : 'Pesan Sekarang',
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
              const SpaceHeight(30.0),
            ],
          );
        },
      ),
    );
  }
}
