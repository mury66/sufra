import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../features/auth/view/profile_view.dart';
import '../features/cart/view/cart_view.dart';
import '../features/home/view/home_view.dart';
import '../features/orderHistory/view/order_history_view.dart';

class Root extends StatefulWidget {
  Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  final PersistentTabController _controller =
  PersistentTabController(initialIndex: 0);

  List<Widget> _buildScreens() {
    return [
      HomeView(),
      CartView(),
      OrderHistoryView(),
      ProfileView(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home),
        title: "Home",
        activeColorPrimary: AppColors.secondaryColor,
        inactiveColorPrimary: AppColors.secondaryColor,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.shopping_cart),
        title: "Cart",
        activeColorPrimary: AppColors.secondaryColor,
        inactiveColorPrimary: AppColors.secondaryColor,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.history),
        title: "Orders",
        activeColorPrimary: AppColors.secondaryColor,
        inactiveColorPrimary: AppColors.secondaryColor,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.person),
        title: "Profile",
        activeColorPrimary: AppColors.secondaryColor,
        inactiveColorPrimary: AppColors.secondaryColor,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: PersistentTabView(
        context,
        controller: _controller,
        screens: _buildScreens(),
        items: _navBarsItems(),
        backgroundColor: AppColors.primaryColor,
        handleAndroidBackButtonPress: true,
        resizeToAvoidBottomInset: true,
        stateManagement: true,
        bottomScreenMargin: 0,
        animationSettings: NavBarAnimationSettings(
          navBarItemAnimation: ItemAnimationSettings( // Navigation Bar's items animation properties.
            duration: Duration(milliseconds: 300),
            curve: Curves.easeIn,
        )),
        decoration: NavBarDecoration(
          colorBehindNavBar: Colors.transparent,
          borderRadius: BorderRadius.all(
            Radius.circular(16),
          ),
        ),
        navBarStyle: NavBarStyle.style1,

      ),
    );
  }
}
