import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';

class OrderTabButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const OrderTabButton({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05, 
          vertical: size.height * 0.01,
        ),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppColors.primary 
              : const Color(0xFFFFE0B2).withOpacity(0.4),
          borderRadius: BorderRadius.circular(screenWidth * 0.05), 
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: screenWidth * 0.035, 
          ),
        ),
      ),
    );
  }
}