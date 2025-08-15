import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:deliboy_user/data/models/response/all_restaurant_response_model.dart';

import '../../../core/constants/variables.dart';
import '../../../core/core.dart';

class RestoHeader extends StatelessWidget {
  final Restaurant restaurant;
  const RestoHeader({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: Stack(
        children: [
          // Background image
          SizedBox(
            height: 220,
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl: '${Variables.baseUrl}/images/${restaurant.photo!}',
              fit: BoxFit.cover,
              placeholder:
                  (context, url) =>
                      const Center(child: CircularProgressIndicator()),
              errorWidget:
                  (context, url, error) =>
                      const Center(child: Icon(Icons.error)),
            ),
          ),

          // Overlay gelap agar teks terbaca
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.5),
                  Colors.black.withOpacity(0.2),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Card dengan konten
          Positioned(
            top: 100,
            left: 18,
            right: 18,
            child: Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),
                    blurRadius: 20.0,
                    color: Colors.black.withOpacity(0.1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logo thumbnail
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.0),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: CachedNetworkImage(
                            imageUrl:
                                '${Variables.baseUrl}/images/${restaurant.photo!}',
                            fit: BoxFit.cover,
                            placeholder:
                                (context, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                            errorWidget:
                                (context, url, error) =>
                                    const Icon(Icons.error),
                          ),
                        ),
                      ),
                      const SpaceWidth(12.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              restaurant.restaurantName ?? 'Tanpa Nama',
                              style: const TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SpaceHeight(4.0),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Assets.icons.location.svg(
                                  colorFilter: const ColorFilter.mode(
                                    Color.fromARGB(255, 77, 170, 207),
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SpaceWidth(6.0),
                                Expanded(
                                  child: Text(
                                    restaurant.restaurantAddress ?? '',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.gray2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SpaceHeight(20.0),
                  // Rating dan Delivery Fee
                  // Row(
                  //   children: [
                  //     Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: const [
                  //         Row(
                  //           children: [
                  //             Icon(
                  //               Icons.star,
                  //               color: AppColors.yellow,
                  //               size: 20.0,
                  //             ),
                  //             SizedBox(width: 4.0),
                  //             Text(
                  //               '4.9',
                  //               style: TextStyle(fontWeight: FontWeight.w700),
                  //             ),
                  //           ],
                  //         ),
                  //         SizedBox(height: 4.0),
                  //         Text(
                  //           '190+ Pesanan',
                  //           style: TextStyle(
                  //             fontWeight: FontWeight.w500,
                  //             color: AppColors.gray2,
                  //             fontSize: 12.0,
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //     const Spacer(),
                  //     // Column(
                  //     //   crossAxisAlignment: CrossAxisAlignment.end,
                  //     //   children: [
                  //     //     Text(
                  //     //       10000.currencyFormatRp,
                  //     //       style: const TextStyle(fontWeight: FontWeight.w700),
                  //     //     ),
                  //     //     const Text(
                  //     //       'Delivery Fee',
                  //     //       style: TextStyle(
                  //     //         fontWeight: FontWeight.w500,
                  //     //         color: AppColors.gray2,
                  //     //         fontSize: 12.0,
                  //     //       ),
                  //     //     ),
                  //     //   ],
                  //     // ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
