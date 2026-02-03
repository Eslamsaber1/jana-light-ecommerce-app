import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';

class CancelSuccessPage extends StatefulWidget {
  const CancelSuccessPage({super.key});

  @override
  State<CancelSuccessPage> createState() => _CancelSuccessPageState();
}

class _CancelSuccessPageState extends State<CancelSuccessPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        // Close Success Page
        Navigator.of(context).pop();
        // Close Success Page
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 3),
            Container(
              padding: EdgeInsets.all(screenWidth * 0.06),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
              ),
              child: Icon(
                Icons.close,
                color: Colors.white,
                size: screenWidth * 0.18,
              ),
            ),

            SizedBox(height: size.height * 0.05),

            Text(
              "Order Cancelled!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: screenWidth * 0.07,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: size.height * 0.02),

            Text(
              "Your order has been successfully cancelled",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: screenWidth * 0.045,
              ),
            ),

            const Spacer(flex: 4),
            Text(
              "If you have any question reach directly to our customer support",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: screenWidth * 0.035,
              ),
            ),

            SizedBox(height: size.height * 0.05),
          ],
        ),
      ),
    );
  }
}
