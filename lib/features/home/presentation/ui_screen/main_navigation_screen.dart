// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:janalight/features/category_and_Filter/presentation/ui_screen/category_screen.dart';
import 'package:janalight/features/favorites/presentation/ui_screen/favorites_screen.dart';
import 'package:janalight/features/home/presentation/components/custom_menu_drawer.dart';
import 'package:janalight/features/home/presentation/ui_screen/home_screen.dart';
import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';
import 'package:janalight/features/support/presentation/ui_screen/contact_us_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();

  static _MainNavigationScreenState? of(BuildContext context) {
    return context.findAncestorStateOfType<_MainNavigationScreenState>();
  }
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const CategoriesScreen(),
    const FavoritesScreen(),
    const ContactUsPage(),
  ];

  void changePage(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_currentIndex != 0) {
          changePage(0);
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        // 1. الـ Drawer هنا هيفتح فوق الـ Body بالكامل (بما فيه الـ Navbar اللي هنضيفه في الـ Stack)
        drawer: const CustomMenuDrawer(),

        body: Stack(
          children: [
            // pages body
            IndexedStack(index: _currentIndex, children: _pages),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: CustomBottomNavBar(
                selectedIndex: _currentIndex,
                onItemTapped: (index) {
                  changePage(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
