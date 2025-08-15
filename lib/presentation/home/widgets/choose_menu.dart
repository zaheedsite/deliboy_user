import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:deliboy_user/core/constants/variables.dart';

import 'package:deliboy_user/data/models/response/all_restaurant_response_model.dart';
import 'package:deliboy_user/data/models/response/products_response_model.dart';
import 'package:deliboy_user/presentation/home/bloc/checkout/checkout_bloc.dart';
import 'package:deliboy_user/presentation/home/bloc/get_products/get_products_bloc.dart';

import '../../../core/core.dart';
import '../models/product_model.dart';
import '../pages/order_page.dart';

class ChooseMenu extends StatefulWidget {
  final Restaurant restaurant;
  const ChooseMenu({super.key, required this.restaurant});

  @override
  State<ChooseMenu> createState() => _ChooseMenuState();
}

class _ChooseMenuState extends State<ChooseMenu> {
  Product? _pendingProduct; // Produk yang menunggu navigasi

  @override
  void initState() {
    context.read<GetProductsBloc>().add(
      GetProductsEvent.getProductsByRestaurantId(widget.restaurant.id!),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutBloc, CheckoutState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (_, __, ___, ____) {
            if (_pendingProduct != null) {
              context.push(const OrderPage());
              _pendingProduct = null;
            }
          },
          orElse: () {},
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih Menu',
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            ),
            const SpaceHeight(15.0),
            BlocBuilder<GetProductsBloc, GetProductsState>(
              builder: (context, state) {
                List<Product> products = [];
                state.maybeWhen(
                  orElse: () {},
                  loaded: (data) {
                    products = data;
                  },
                );
                if (products.isEmpty) {
                  return const Center(child: Text('No data found'));
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  separatorBuilder: (context, index) => const SpaceHeight(11.0),
                  itemBuilder:
                      (context, index) => MenuCard(
                        item: products[index],
                        onOrderTap: (product) {
                          // Simpan produk, trigger event
                          _pendingProduct = product;
                          context.read<CheckoutBloc>().add(
                            CheckoutEvent.addItem(product),
                          );
                        },
                      ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final Product item;
  final void Function(Product) onOrderTap;

  const MenuCard({super.key, required this.item, required this.onOrderTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 0),
            blurRadius: 8.0,
            spreadRadius: 0,
            color: AppColors.black.withOpacity(0.2),
            blurStyle: BlurStyle.outer,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: CachedNetworkImage(
              imageUrl: '${Variables.baseUrl}/outputs/products/${item.image!}',
              fit: BoxFit.cover,
              width: 90.0,
              height: 70.0,
              placeholder:
                  (context, url) =>
                      const Center(child: CircularProgressIndicator()),
            ),
          ),
          const SpaceWidth(20.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name ?? '',
                style: const TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SpaceHeight(0.0),
              SizedBox(
                width: context.deviceWidth - 182.0,
                child: Text(
                  item.description ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray2,
                  ),
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width: context.deviceWidth - 230.0,
                    child: Text(
                      item.price!.currencyFormatRp,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => onOrderTap(item),
                    icon: Assets.icons.cartt.image(width: 30, height: 30),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
