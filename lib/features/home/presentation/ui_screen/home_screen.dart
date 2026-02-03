import 'package:flutter/material.dart';
import 'package:janalight/features/home/presentation/components/categories_section.dart';
import 'package:janalight/features/home/presentation/components/best_seller_section.dart';
import 'package:janalight/features/home/presentation/components/brands_section.dart';
import 'package:janalight/features/home/presentation/components/custom_header.dart';
import 'package:janalight/features/home/presentation/components/custom_menu_drawer.dart';
import 'package:janalight/features/home/presentation/components/discounts_section.dart';
import 'package:janalight/features/home/presentation/components/recommend_section.dart';
import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Get Screen Size
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
     // extendBody: true,
      drawer: const CustomMenuDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            const CustomHeader(),

            // Space Between Header Section And Categories Section
            SizedBox(height: screenHeight * 0.01),
            // screen content
            const CustomCategorySection(),
            const DiscountsSection(),
            const RecommendSection(),
            const BestSellerSlider(),
            const BrandsSection(),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
