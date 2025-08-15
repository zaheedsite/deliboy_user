import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:deliboy_user/presentation/home/bloc/checkout/checkout_bloc.dart';
import 'package:deliboy_user/presentation/home/bloc/get_user/get_user_bloc.dart';
import 'package:deliboy_user/presentation/home/pages/change_address_page.dart';

import '../../../core/core.dart';
import '../bloc/current_restaurant/current_restaurant_bloc.dart';

class OrderDeliveryAddress extends StatefulWidget {
  const OrderDeliveryAddress({super.key});

  @override
  State<OrderDeliveryAddress> createState() => _OrderDeliveryAddressState();
}

class _OrderDeliveryAddressState extends State<OrderDeliveryAddress> {
  String restaurantLatlong = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Alamat Pengiriman',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Button.outlined(
                onPressed: () async {
                  // Navigasi ke halaman ubah alamat, lalu tunggu hasilnya
                  await context.push(const ChangeAddressPage());

                  // Setelah kembali dari halaman ubah alamat, ambil ulang data user
                  context.read<GetUserBloc>().add(const GetUserEvent.getUser());
                },
                label: 'Ubah',
                height: 30.0,
                width: 80.0,
                fontSize: 12.0,
                borderRadius: 32.0,
              ),
            ],
          ),
          const SpaceHeight(16.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipOval(
                child: ColoredBox(
                  color: AppColors.background,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Assets.icons.loc.image(width: 20, height: 20),
                  ),
                ),
              ),
              const SpaceWidth(8.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<CurrentRestaurantBloc, CurrentRestaurantState>(
                      builder: (context, state) {
                        state.maybeWhen(
                          orElse: () {},
                          success: (restaurant) {
                            restaurantLatlong = restaurant.latlong ?? '';
                          },
                        );
                        return BlocBuilder<GetUserBloc, GetUserState>(
                          builder: (context, state) {
                            String address = '-';
                            state.maybeWhen(
                              orElse: () {},
                              loaded: (user) {
                                // Cek jika address null atau kosong
                                address = user.address?.isNotEmpty == true ? user.address! : '-';

                                if (user.latlong != null &&
                                    user.latlong!.isNotEmpty) {
                                  context.read<CheckoutBloc>().add(
                                        CheckoutEvent.updateDeliveryCost(
                                          restaurantLatlong,
                                          user.latlong!,
                                        ),
                                      );
                                }
                              },
                            );
                            return Text(
                              address,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 12.0,
                                color: AppColors.gray3,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                            );
                          },
                        );
                      },
                    ),
                    const Text(
                      'Home',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.0,
                        color: AppColors.gray3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
