import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart'; 

class EmptyOrdersView extends StatelessWidget {
  final String message;
  const EmptyOrdersView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "images/empty_orders.png",
              width: screenWidth * 0.45,
              color: AppColors.primary.withOpacity(0.3), 
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.shopping_basket_outlined,
                size: screenWidth * 0.25,
                color: AppColors.primary.withOpacity(0.3),
              ),
            ),
            SizedBox(height: size.height * 0.03),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: screenWidth * 0.045,
                fontWeight: FontWeight.bold,
                color: AppColors.primary, 
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}