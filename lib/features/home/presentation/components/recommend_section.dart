import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/home/presentation/components/product_card.dart';

class RecommendSection extends StatelessWidget {
  const RecommendSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        // header of recommend section
        Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recommend",
                style: TextStyle(
                  fontSize: size.width * 0.05,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3E2723),
                ),
              ),
              const Text(
                "View All",
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // product vertical list
        SizedBox(
          height: size.height * 0.28, // hight of section
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(left: size.width * 0.05),
            children:  [
              ProductCard(
                title: "Spot Light - 7 Watt - Warm",
                price: "120.00",
                image: "images/product_6.jpeg",
              ),
              ProductCard(
                title: "LED Panel - 18 Watt - White",
                price: "250.00",
                image: "images/item1.jpeg",
              ),
              ProductCard(
                title: "LED Panel - 18 Watt - White",
                price: "250.00",
                image: "images/item2.jpeg",
              ),
              ProductCard(
                title: "LED Panel - 18 Watt - White",
                price: "250.00",
                image: "images/item3.jpeg",
              ),
              ProductCard(
                title: "LED Panel - 18 Watt - White",
                price: "250.00",
                image: "images/item4.jpeg",
              ),
              ProductCard(
                title: "LED Panel - 18 Watt - White",
                price: "250.00",
                image: "images/item5.jpeg",
              ),
               ProductCard(
                title: "LED Panel - 18 Watt - White",
                price: "250.00",
                image: "images/item6.jpeg",
              ),
            ],
          ),
        ),
      ],
    );
  }
}