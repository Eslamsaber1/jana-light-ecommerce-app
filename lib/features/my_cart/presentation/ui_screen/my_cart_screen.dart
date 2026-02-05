import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/my_cart/presentation/ui_screen/confirm_order_screen.dart';
//import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenHeight = size.height;
    final double screenWidth = size.width;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.primary,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              "My Cart",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.shopping_cart_outlined, color: Colors.white),
          ],
        ),
      ),
//      bottomNavigationBar: const CustomBottomNavBar(),
      body: Container(
        margin: EdgeInsets.only(top: screenHeight * 0.02),
        width: double.infinity,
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
          child: Stack(
            children: [
              ListView.builder(
                padding: EdgeInsets.fromLTRB(
                  screenWidth * 0.05,
                  screenHeight * 0.03,
                  screenWidth * 0.05,
                  screenHeight * 0.25 + bottomPadding,
                ),
                itemCount: 7,
                itemBuilder: (context, index) {
                  if (index < 6) {
                    return _buildCartItem(screenWidth, screenHeight);
                  } else {
                    return _buildInlineTotalSection(screenWidth);
                  }
                },
              ),

              // checkout buttom
              Positioned(
                bottom: screenHeight * 0.11 + bottomPadding,
                left: screenWidth * 0.2,
                right: screenWidth * 0.2,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CheckoutScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,

                    minimumSize: Size(0, screenHeight * 0.06),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 8,
                    shadowColor: Colors.black.withOpacity(0.3),
                  ),
                  child: const Text(
                    "Checkout",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // total section
  Widget _buildInlineTotalSection(double screenWidth) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 20,
        horizontal: screenWidth * 0.02,
      ),
      child: Column(
        children: [
          const Divider(thickness: 1),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Total",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                "\$300.00",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(double screenWidth, double screenHeight) {
    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.02),
      padding: EdgeInsets.all(screenWidth * 0.03),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          // container for image
          Container(
            height: screenHeight * 0.09,
            width: screenHeight * 0.09,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset("images/item7.jpeg", fit: BoxFit.contain),
            ),
          ),
          SizedBox(width: screenWidth * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Spot Light ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "\$50.00",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const Text(
                  "29 Nov, 01:20 pm",
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
                SizedBox(height: screenHeight * 0.015),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [_deleteBtn(), _qtyController()],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _deleteBtn() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.orange.shade800,
      borderRadius: BorderRadius.circular(12),
    ),
    child: const Text(
      "Delete",
      style: TextStyle(color: Colors.white, fontSize: 10),
    ),
  );

  Widget _qtyController() => Row(
    children: [
      _circleBtn(Icons.remove),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Text("2"),
      ),
      _circleBtn(Icons.add),
    ],
  );

  Widget _circleBtn(IconData icon) => Container(
    padding: const EdgeInsets.all(2),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.orange.shade800,
    ),
    child: Icon(icon, color: Colors.white, size: 14),
  );
}
