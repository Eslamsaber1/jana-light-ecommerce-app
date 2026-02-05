import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
//import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class LeaveAReviewPage extends StatefulWidget {
  final Map orderData;
  const LeaveAReviewPage({super.key, required this.orderData});

  @override
  State<LeaveAReviewPage> createState() => _LeaveAReviewPageState();
}

class _LeaveAReviewPageState extends State<LeaveAReviewPage> {
  int rating = 0;
  final TextEditingController _reviewController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;
    final double screenHeight = size.height;

    return Scaffold(
      backgroundColor: AppColors.primary, 
      extendBody: true, 
      appBar: AppBar(
        title: const Text(
          "Leave a Review",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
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
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.04),
              
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    widget.orderData['image'],
                    height: screenHeight * 0.15,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              
              SizedBox(height: screenHeight * 0.02),
              
              Text(
                widget.orderData['title'],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              
              SizedBox(height: screenHeight * 0.04),
              
              const Text(
                "We'd love to know what you\nthink of your dish.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.4),
              ),
              
              SizedBox(height: screenHeight * 0.02),
              
              // Stars for rate
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < rating ? Icons.star : Icons.star_border,
                      color: AppColors.primary,
                      size: screenWidth * 0.1,
                    ),
                    onPressed: () => setState(() => rating = index + 1),
                  );
                }),
              ),
              
              SizedBox(height: screenHeight * 0.02),
              
              const Text(
                "Leave us your comment!",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              
              SizedBox(height: screenHeight * 0.015),
              
              TextField(
                controller: _reviewController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Write Review...",
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                  filled: true,
                  fillColor: Colors.grey[50],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                  ),
                ),
              ),
              
              SizedBox(height: screenHeight * 0.04),
              
              // Cancel & Submit Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFEBD8), 
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        padding: const EdgeInsets.symmetric(vertical: 12), 
                      ),
                      child: const Text("Cancel", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // أكشن الإرسال
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text("Submit", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: screenHeight * 0.05),
            ],
          ),
        ),
      ),
  //    bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}