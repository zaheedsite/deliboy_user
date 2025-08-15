import 'package:flutter/material.dart';
import 'package:deliboy_user/presentation/home/pages/profile_page.dart';

import '../../../core/core.dart';
import 'history_page.dart';
import 'home_page.dart';
import 'order_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  final _widgets = [
    const HomePage(),
    const OrderPage(),
    const HistoryPage(),
    // const OrderPage(),
    // const HistoryPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _widgets),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              useLegacyColorScheme: false,
              currentIndex: _selectedIndex,
              onTap: (value) => setState(() => _selectedIndex = value),
              type: BottomNavigationBarType.fixed,
              selectedLabelStyle: const TextStyle(color: AppColors.primary),
              selectedIconTheme: const IconThemeData(color: AppColors.primary),
              elevation: 0,
              items: [
                BottomNavigationBarItem(
                  icon: Assets.icons.nav.home.svg(
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 0
                          ? AppColors.primary
                          : AppColors.navPlaceholder,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Assets.icons.nav.order.svg(
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 1
                          ? AppColors.primary
                          : AppColors.navPlaceholder,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: 'Order',
                ),
                BottomNavigationBarItem(
                  icon: Assets.icons.nav.history.svg(
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 2
                          ? AppColors.primary
                          : AppColors.navPlaceholder,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: 'History',
                ),
                BottomNavigationBarItem(
                  icon: Assets.icons.nav.profile.svg(
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 3
                          ? AppColors.primary
                          : AppColors.navPlaceholder,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: 'Profile',
                ),
              ],
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.navPlaceholder,
              showUnselectedLabels: true,
            ),
          ),
        ),
      ),
    );
  }
}
