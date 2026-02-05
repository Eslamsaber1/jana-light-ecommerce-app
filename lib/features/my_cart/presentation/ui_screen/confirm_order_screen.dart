import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
//import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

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
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Confirm Order",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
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
              ListView(
                padding: EdgeInsets.fromLTRB(
                  screenWidth * 0.05,
                  screenHeight * 0.03,
                  screenWidth * 0.05,
                  screenHeight * 0.25 + bottomPadding,
                ),
                children: [
                  _buildSectionTitle("Shipping Address", hasEditIcon: true),
                  _buildAddressCard(screenWidth),

                  SizedBox(height: screenHeight * 0.03),

                  _buildSectionTitle("Order Summary", hasEditBadge: false),
                  _buildCartItem(screenWidth, screenHeight),
                  _buildCartItem(screenWidth, screenHeight),

                  SizedBox(height: screenHeight * 0.02),

                  // description for Total account
                  _buildPriceRow("Subtotal", "\$100.00"),
                  _buildPriceRow("Tax and Fees", "\$5.00"),
                  _buildPriceRow("Delivery", "\$15.00"),
                  const Divider(thickness: 1, height: 25),
                  _buildPriceRow("Total", "\$120.00", isTotal: true),

                  SizedBox(height: screenHeight * 0.02),

                  // Payment Section
                  _buildPaymentMethod(),
                ],
              ),

              //Confirm Order buttom
              Positioned(
                bottom: screenHeight * 0.11 + bottomPadding,
                left: screenWidth * 0.2,
                right: screenWidth * 0.2,
                child: ElevatedButton(
                  onPressed: () {
                    // كود إتمام الطلب
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    minimumSize: Size(0, screenHeight * 0.06),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 8,
                  ),
                  child: const Text(
                    "Confirm Order",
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

  // widget for control and show icons and buttons
  Widget _buildSectionTitle(
    String title, {
    bool hasEditIcon = false,
    bool hasEditBadge = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          if (hasEditIcon)
            const Icon(Icons.edit_note, color: Colors.orange, size: 28),
          if (hasEditBadge)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "Edit",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAddressCard(double screenWidth) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.orange.shade800,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        "Apartment 14, Building 6, Mostafa El-Nahas Street, Nasr City, Cairo, Egypt",
        style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isTotal ? Colors.black : Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: FontWeight.bold,
              color: isTotal ? Colors.black : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethod() {
    return Row(
      children: [
        Icon(
          Icons.account_balance_wallet,
          color: Colors.brown.shade400,
          size: 30,
        ),
        const SizedBox(width: 10),
        const Text(
          "Cash On Delivery",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildCartItem(double screenWidth, double screenHeight) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              "images/item7.jpeg",
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Electrical panel",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "\$50.00",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const Text(
                  "29 Nov, 01:20 pm",
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade800,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "Delete From Cart",
                        style: TextStyle(color: Colors.white, fontSize: 9),
                      ),
                    ),
                    _qtyController(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyController() => Row(
    children: [
      _circleBtn(Icons.remove),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 6),
        child: Text("2", style: TextStyle(fontSize: 12)),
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
    child: Icon(icon, color: Colors.white, size: 12),
  );
}