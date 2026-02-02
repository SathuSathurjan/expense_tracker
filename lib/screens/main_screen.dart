import 'package:expense_tracker/screens/home_screen.dart';
import 'package:expense_tracker/screens/profile_screen.dart';
import 'package:expense_tracker/screens/splash_screen.dart';
import 'package:expense_tracker/utils/theme/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PersistentTabView(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(() => const SplashScreen());
          },
          shape: const CircleBorder(side: BorderSide.none),
          backgroundColor: blue,
          foregroundColor: Colors.white,

          child: const Icon(Icons.add, size: 32.0),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        tabs: [
          bottomNavBtn(
            HomeScreen(),
            Icon(CupertinoIcons.home, fontWeight: FontWeight.w800),
          ),
          bottomNavBtn(
            ProfileScreen(),
            Icon(CupertinoIcons.person, fontWeight: FontWeight.w800),
          ),
        ],
        navBarBuilder:
            (navBarConfig) =>
                NeumorphicBottomNavBar(navBarConfig: navBarConfig),
        keepNavigatorHistory: false,
      ),
    );
  }

  PersistentTabConfig bottomNavBtn(screen, icon) {
    return PersistentTabConfig(
      screen: screen,
      item: ItemConfig(
        icon: icon,
        activeForegroundColor: blue,
        inactiveForegroundColor: lightgray,
        iconSize: 26.0,
      ),
    );
  }
}
