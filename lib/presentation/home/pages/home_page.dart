import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:deliboy_user/data/models/response/all_restaurant_response_model.dart';
import 'package:deliboy_user/presentation/home/bloc/get_restaurants/get_restaurants_bloc.dart';

import '../../../core/core.dart';
import '../bloc/get_user/get_user_bloc.dart';
import '../widgets/resto_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchController = TextEditingController();
  final images = [
    Assets.images.bannerdeliboy.path,
    Assets.images.bannerdeliboy.path,
  ];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<GetRestaurantsBloc>().add(const GetRestaurantsEvent.getAll());
    context.read<GetUserBloc>().add(const GetUserEvent.getUser());

    searchController.addListener(() {
      setState(() {}); // Trigger UI rebuild saat ketikan berubah
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Hello,',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                        fontSize: 12.0,
                      ),
                    ),
                    BlocBuilder<GetUserBloc, GetUserState>(
                      builder: (context, state) {
                        String name = '';
                        state.maybeWhen(
                          loaded: (data) {
                            name = data.name ?? '';
                          },
                          orElse: () {},
                        );
                        return Text(
                          name,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 20.0,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {},
                  icon: Assets.icons.notification.image(width: 50, height: 35),
                ),
              ],
            ),
            const SpaceHeight(10.0),

            // Search
            CustomTextField(
              controller: searchController,
              label: 'Cari resto di sini',
              showLabel: false,
              borderRadius: 32.0,
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Assets.icons.search.svg(),
              ),
            ),

            const SpaceHeight(40.0),

            // Carousel
            StatefulBuilder(
              builder:
                  (context, setIndexCarousel) => Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: CarouselSlider(
                          options: CarouselOptions(
                            height: 150.0,
                            autoPlay: true,
                            viewportFraction: 1.0,
                            onPageChanged: (index, reason) {
                              setIndexCarousel(() {
                                _currentIndex = index;
                              });
                            },
                          ),
                          items:
                              images.map((imagePath) {
                                return Builder(
                                  builder: (BuildContext context) {
                                    return InkWell(
                                      onTap: () {},
                                      child: SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        child: Image.asset(
                                          imagePath,
                                          fit: BoxFit.cover,
                                          height: 150.0,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }).toList(),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            images.asMap().entries.map((entry) {
                              return Container(
                                width: 70.0,
                                height: 4.0,
                                margin: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                  horizontal: 2.0,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2.0),
                                  color:
                                      _currentIndex == entry.key
                                          ? AppColors.white
                                          : AppColors.gray1,
                                ),
                              );
                            }).toList(),
                      ),
                    ],
                  ),
            ),

            const SpaceHeight(20.0),

            // Section Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Rekomendasi Resto',
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
                ),
                InkWell(
                  onTap: () {},
                  child: const Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.gray4,
                    ),
                  ),
                ),
              ],
            ),

            const SpaceHeight(10.0),

            // Resto List
            BlocBuilder<GetRestaurantsBloc, GetRestaurantsState>(
              builder: (context, state) {
                return state.maybeWhen(
                  loading:
                      () => const Center(child: CircularProgressIndicator()),
                  loaded: (restaurants) {
                    final query = searchController.text.toLowerCase();
                    final filteredRestaurants =
                        restaurants.where((resto) {
                          final name =
                              resto.restaurantName?.toLowerCase() ?? '';
                          final address =
                              resto.restaurantAddress?.toLowerCase() ?? '';

                          return name.contains(query) ||
                              address.contains(query);
                        }).toList();

                    if (filteredRestaurants.isEmpty) {
                      return const Center(child: Text('No restaurant found.'));
                    }

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16.0,
                            crossAxisSpacing: 26.0,
                          ),
                      itemCount: filteredRestaurants.length,
                      itemBuilder: (context, index) {
                        return RestoCard(item: filteredRestaurants[index]);
                      },
                    );
                  },
                  error: (message) => Center(child: Text(message)),
                  orElse: () => const SizedBox(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
