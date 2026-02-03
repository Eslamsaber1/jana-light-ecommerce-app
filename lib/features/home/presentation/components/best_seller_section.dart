import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';

class BestSellerSlider extends StatefulWidget {
  const BestSellerSlider({super.key});

  @override
  State<BestSellerSlider> createState() => _BestSellerSliderState();
}

class _BestSellerSliderState extends State<BestSellerSlider> {
  int _currentPage = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05, 
            vertical: size.height * 0.015
          ),
          child: const Text(
            "Best Seller",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3E2723),
            ),
          ),
        ),

        SizedBox(
          height: size.height * 0.18,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: 3, 
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    "images/Best_seller.jpeg", 
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        // Dots Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 6,
              width: _currentPage == index ? 22 : 8, 
              decoration: BoxDecoration(
                color: _currentPage == index 
                    ? AppColors.primary 
                    : Colors.orange.withOpacity(0.3),
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
        
        SizedBox(height: size.height * 0.03),
      ],
    );
  }
}