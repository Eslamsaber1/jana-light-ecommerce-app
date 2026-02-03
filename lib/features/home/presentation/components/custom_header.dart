import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/my_cart/presentation/ui_screen/my_cart_screen.dart';
import 'package:janalight/features/profile/presentation/ui_screen/profile_screen.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    //Get Screen Size And declare screen Dimantions
    final size = MediaQuery.of(context).size;
    final screenHeight = size.height;
    final screenWidth = size.width;

    return Container(
      // hight of header section
      padding: EdgeInsets.only(bottom: screenHeight * 0.01),
      decoration: const BoxDecoration(
        color: AppColors.primary, //
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.01),
            // Menu And Icons Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Scaffold.of(
                        context,
                      ).openDrawer(); // line for open drawer
                    },
                    child: Icon(
                      Icons.menu,
                      color: Colors.white,
                      size: screenWidth * 0.08,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.02),
                  // text field
                  Expanded(
                    child: Container(
                      height: screenHeight * 0.055,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          prefixIcon: Icon(
                            Icons.search,
                            color: AppColors.primary,
                            size: screenWidth * 0.06,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.02),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (c) => CartScreen()),
                      );
                    },
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      color: AppColors.white,
                      size: screenWidth * 0.06,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.02),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (c) => ProfilePage()),
                      );
                    },
                    child: Icon(
                      Icons.person_outline,
                      color: AppColors.white,
                      size: screenWidth * 0.06,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.10),
                child: Image.asset(
                  "images/logo-wide.png",
                  height: screenHeight * 0.09,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
