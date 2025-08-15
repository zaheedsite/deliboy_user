import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:deliboy_user/core/constants/variables.dart';
import 'package:deliboy_user/presentation/home/bloc/checkout/checkout_bloc.dart';
import 'package:deliboy_user/presentation/home/models/order_item_model.dart';

import '../../../core/core.dart';
import '../models/product_model.dart';

class OrderCard extends StatefulWidget {
  final OrderItemModel item;
  const OrderCard({super.key, required this.item});

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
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
            borderRadius: BorderRadius.circular(16.0),
            child: CachedNetworkImage(
              imageUrl:
                  '${Variables.baseUrl}/outputs/products/${widget.item.product.image!}',
              fit: BoxFit.cover,
              width: 90.0,
              height: 90.0,
              placeholder:
                  (context, url) =>
                      const Center(child: CircularProgressIndicator()),
            ),
          ),
          const SpaceWidth(28.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.item.product.name ?? '',
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SpaceHeight(4.0),
              SizedBox(
                width: context.deviceWidth - 182.0,
                child: Text(
                  widget.item.product.description ?? '',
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
                    width: context.deviceWidth - 293.0,
                    child: Text(
                      widget.item.product.price!.currencyFormatRp,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      context.read<CheckoutBloc>().add(
                        CheckoutEvent.removeItem(widget.item.product),
                      );
                    },
                    icon: Assets.icons.minus.image(width: 30, height: 30),
                  ),
                  SizedBox(
                    width: 18.0,
                    height: 18.0,
                    child: Center(
                      child: Text(
                        '${widget.item.quantity}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      context.read<CheckoutBloc>().add(
                        CheckoutEvent.addItem(widget.item.product),
                      );
                    },
                    icon: Assets.icons.plus.image(width: 30, height: 30),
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
