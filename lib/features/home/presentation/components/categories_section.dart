import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/category_and_Filter/presentation/ui_screen/category_screen.dart';
import 'package:janalight/features/home/presentation/components/category_item.dart';

class CustomCategorySection extends StatelessWidget {
  // this variable for show the class open new page
  final bool isNavigable;

  const CustomCategorySection({super.key, this.isNavigable = true});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: 10,
          ),
          child: Text(
            "Categories",
            style: TextStyle(
              fontSize: screenWidth * 0.05,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),

        SizedBox(
          height: screenHeight * 0.15,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
            children: [
              _buildCategoryItem(
                context,
                title: "Ironworks & Paints",
                imagePath: "images/Ironworks&paints.jpeg",
              ),
              _buildCategoryItem(
                context,
                title: "Lighting Decorations",
                imagePath: "images/Lighting_Decorations.jpeg",
              ),
              _buildCategoryItem(
                context,
                title: "Security Systems",
                imagePath: "images/Security_Systems.jpeg",
              ),
              _buildCategoryItem(
                context,
                title: "Smart Control",
                imagePath: "images/Smart_home.jpeg",
              ),
              _buildCategoryItem(
                context,
                title: "Electrical Finishing",
                imagePath: "images/Electrical_Finishing.jpeg",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryItem(
    BuildContext context, {
    required String title,
    required String imagePath,
  }) {
    return GestureDetector(
      onTap: () {
        if (isNavigable) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => const CategoriesScreen()),
          );
        } else {
          debugPrint("now you in category screen");
        }
      },
      child: CategoryItem(title: title, imagePath: imagePath),
    );
  }
}
