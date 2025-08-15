import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:deliboy_user/presentation/home/bloc/checkout/checkout_bloc.dart';

import '../../../core/core.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rincian Pesanan',
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SpaceHeight(16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Harga',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray3,
                ),
              ),
              BlocBuilder<CheckoutBloc, CheckoutState>(
                builder: (context, state) {
                  int totalPrice = 0;
                  state.maybeWhen(
                    orElse: () {},
                    success: (order, total, quantity, deliveryCost) {
                      totalPrice = total;
                    },
                  );
                  return Text(
                    totalPrice.currencyFormatRp,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray3,
                    ),
                  );
                },
              ),
            ],
          ),
          const SpaceHeight(8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Biaya Pengiriman',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray3,
                ),
              ),
              BlocBuilder<CheckoutBloc, CheckoutState>(
                builder: (context, state) {
                  int deliveryCost = 0;
                  state.maybeWhen(
                    orElse: () {},
                    success: (order, total, quantity, delivery) {
                      deliveryCost = delivery;
                    },
                  );
                  return Text(
                    deliveryCost.currencyFormatRp,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray3,
                    ),
                  );
                },
              ),
            ],
          ),
          const SpaceHeight(8.0),
          const Divider(),
          const SpaceHeight(8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Belanja',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              BlocBuilder<CheckoutBloc, CheckoutState>(
                builder: (context, state) {
                  int total = 0;
                  state.maybeWhen(
                    orElse: () {},
                    success: (order, totalPrice, quantity, deliveryCost) {
                      total = totalPrice + deliveryCost;
                    },
                  );
                  return Text(
                    total.currencyFormatRp,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
