import 'package:double_o/core/constants/color_constant.dart';
import 'package:double_o/features/screens/cart_screen.dart';
import 'package:double_o/features/screens/category_screen.dart';
import 'package:double_o/features/screens/home_screen.dart';
import 'package:double_o/features/screens/profile_screen.dart';
import 'package:double_o/features/screens/wishlist_screen.dart';
import 'package:double_o/models/screen_notifier.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class NavigationbarWidget extends StatefulWidget {
  const NavigationbarWidget({super.key});

  @override
  State<NavigationbarWidget> createState() => _NavigationbarWidgetState();
}

class _NavigationbarWidgetState extends State<NavigationbarWidget> { 
  List<Widget> screens = [
    HomeScreen(),
    CategoryScreen(),
    CartScreen(),
    WishlistScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: seletedPageNotifier,
      builder: (_, seletedPage, _) {
        return Scaffold(
          body: screens.elementAt(seletedPage),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Container(
                decoration: BoxDecoration(
                  color: colorScheme.onPrimary,
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [
                    const BoxShadow(
                      color: Colors.grey,
                      blurRadius: 4,
                      offset: Offset(0, 2.5),
                    ),
                  ],
                ),
                child: GNav(
                  selectedIndex: seletedPage,
                  onTabChange: (int value) {
                    seletedPageNotifier.value = value;
                  },
                  activeColor: colorScheme.onPrimary,
                  duration: Duration(milliseconds: 800),
                  backgroundColor: Colors.transparent,
                  style: GnavStyle.google,
                  gap: 0,
                  tabs: [
                    GButton(
                      margin: const EdgeInsets.only(left: 5, top: 5, bottom: 5),
                      icon: Icons.home,
                      iconColor: colorScheme.onTertiary,
                      text: "home",
                      backgroundColor: colorScheme.primary,
                      padding: const EdgeInsets.all(8),
                    ),
                    GButton(
                      icon: Icons.category_rounded,
                      iconColor: colorScheme.onTertiary,
                      text: "Category",
                      backgroundColor: colorScheme.primary,
                      padding: const EdgeInsets.all(8),
                    ),
                    GButton(
                      icon: Icons.shopping_cart_rounded,
                      iconColor: colorScheme.onTertiary,
                      text: "Cart",
                      backgroundColor: colorScheme.primary,
                      padding: const EdgeInsets.all(8),
                    ),
                    GButton(
                      icon: Icons.favorite_outlined,
                      iconColor: colorScheme.onTertiary,
                      text: "Wishlist",
                      backgroundColor: colorScheme.primary,
                      padding: const EdgeInsets.all(8),
                    ),
                    GButton(
                      margin: const EdgeInsets.only(
                        right: 5,
                        top: 5,
                        bottom: 5,
                      ),
                      icon: Icons.person_3,
                      iconColor: colorScheme.onTertiary,
                      text: "Profile",
                      backgroundColor: colorScheme.primary,
                      padding: const EdgeInsets.all(8),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
