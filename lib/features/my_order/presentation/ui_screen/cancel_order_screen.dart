import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/my_order/presentation/components/CancelSuccessPage.dart';
//import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class CancelOrderPage extends StatefulWidget {
  const CancelOrderPage({super.key});

  @override
  State<CancelOrderPage> createState() => _CancelOrderPageState();
}

class _CancelOrderPageState extends State<CancelOrderPage> {
  String? selectedReason; 
  final TextEditingController _othersController = TextEditingController();

  final List<String> reasons = [
    "I waiting for long time",
    "I want to change the product",
    "High shipping cost",
    "I found better price",
    "The product is not as described",
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;
    final double screenHeight = size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8), 
      
      // for scroll screen with keyboard
      resizeToAvoidBottomInset: true, 

      appBar: AppBar(
        title: const Text(
          "Cancel Order",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary, 
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          Container(
            height: 20,
            width: double.infinity,
            color: AppColors.primary,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F8F8),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(screenWidth * 0.1),
                  topRight: Radius.circular(screenWidth * 0.1),
                ),
              ),
            ),
          ),
          
          // The content area 
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: screenHeight * 0.02),
                  Text(
                    "Please select the reason for cancellation. We are sorry to see you go.",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: screenWidth * 0.035,
                      height: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 30),

                  // reasons list
                  Column(
                    children: reasons
                        .map((reason) => _buildReasonItem(reason, screenWidth))
                        .toList(),
                  ),

                  SizedBox(height: screenHeight * 0.03),
                  Text(
                    "Others",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.04,
                      color: AppColors.primary,
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.015),
                  TextField(
                    controller: _othersController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: "Others reason...",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.04),

                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CancelSuccessPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.2,
                          vertical: screenHeight * 0.015,
                        ),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: const Text("Submit", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.1),
                ],
              ),
            ),
          ),
        ],
      ),

//      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildReasonItem(String title, double screenWidth) {
    return InkWell(
      onTap: () => setState(() => selectedReason = title),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(fontSize: screenWidth * 0.038, color: AppColors.primary)),
            Icon(
              selectedReason == title ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selectedReason == title ? AppColors.primary : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}