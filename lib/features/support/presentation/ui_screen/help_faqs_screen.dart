import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
//import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class HelpFaqScreen extends StatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  State<HelpFaqScreen> createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends State<HelpFaqScreen> {
  // List Of FAQs Questions
  final List<Map<String, String>> faqs = [
    {
      "question": "What is the warranty on Janalight LED products?",
      "answer": "Most of our LED fixtures come with a 2 to 5-year replacement warranty, covering manufacturing defects and brightness stability."
    },
    {
      "question": "Do you provide smart home lighting solutions?",
      "answer": "Yes, we offer a wide range of smart switches and Wi-Fi enabled LED controllers that are compatible with Google Home and Alexa."
    },
    {
      "question": "How can I calculate the number of spots needed for a room?",
      "answer": "It depends on the room size and ceiling height. Generally, we recommend one 7W spot every 1 to 1.5 meters for balanced distribution."
    },
    {
      "question": "Are your electrical panels and breakers certified?",
      "answer": "Absolutely. All our distribution boards and circuit breakers meet international safety standards (IEC) to ensure maximum protection for your home."
    },
    {
      "question": "What is the return policy for lighting fixtures?",
      "answer": "You can return or exchange any item within 14 days, provided it's in its original packaging and has not been installed or modified."
    },
    {
      "question": "How do I choose between Warm White and Cool White?",
      "answer": "Warm White (3000K) is ideal for cozy areas like bedrooms. Cool White (6500K) is better for high-visibility areas like kitchens and offices."
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      extendBody: true,
      appBar: AppBar(
        title: const Column(
          children: [
            Text(
              "Help & FAQs",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            Text(
              "How Can We Help You?",
              style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06, vertical: 25),
            children: [
              
              _buildSearchBar(),
              const SizedBox(height: 25),

              // Call List FAQs Items
              ...faqs.map((faq) => _buildFAQItem(faq['question']!, faq['answer']!)),
              
              const SizedBox(height: 100), 
            ],
          ),
        ),
      ),
//        bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  // Custom Search Bar Item
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: "Search for products or services...",
          hintStyle: const TextStyle(color: Colors.white70, fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Colors.white70),
          suffixIcon: Container(
            margin: const EdgeInsets.all(5),
            decoration: const BoxDecoration(
              color: Colors.white24,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.tune, color: Colors.white, size: 20),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  // Custom FAQs Item
  Widget _buildFAQItem(String question, String answer) {
    return Column(
      children: [
        Theme(
          data: ThemeData().copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(
              question,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            iconColor: AppColors.primary,
            collapsedIconColor: AppColors.primary,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Text(
                  answer,
                  style: const TextStyle(color: Colors.black54, height: 1.5, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.black12, thickness: 1),
      ],
    );
  }
}