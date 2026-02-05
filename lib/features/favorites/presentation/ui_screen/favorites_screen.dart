import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/home/presentation/components/product_card.dart';
import 'package:janalight/features/home/presentation/ui_screen/main_navigation_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenHeight = size.height;
    final double screenWidth = size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () {
            MainNavigationScreen.of(context)?.changePage(0);
          },
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              "Favorites ",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            Icon(Icons.favorite, color: Colors.white),
          ],
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(top: screenHeight * 0.02),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(screenWidth * 0.1),
            topRight: Radius.circular(screenWidth * 0.1),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(screenWidth * 0.1),
            topRight: Radius.circular(screenWidth * 0.1),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              SizedBox(height: screenHeight * 0.04),

              Center(
                child: Text(
                  "It's time to buy your favorite Products.",
                  style: TextStyle(
                    color: Colors.orange.shade800,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.03),

              // Grid View For ProductCard
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: screenWidth * 0.02,
                    mainAxisSpacing: screenHeight * 0.02,
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      title: "Kitchen Extractor Fan",
                      price: "850.00",
                      image: "images/item10.jpeg",
                    );
                  },
                ),
              ),

              SizedBox(height: screenHeight * 0.15),
            ],
          ),
        ),
      ),
    );
  }
}