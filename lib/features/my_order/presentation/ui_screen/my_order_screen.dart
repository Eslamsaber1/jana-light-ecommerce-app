import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/my_order/presentation/components/empty_orders_view.dart';
import 'package:janalight/features/my_order/presentation/components/leave_review_screen.dart';
import 'package:janalight/features/my_order/presentation/components/order_card.dart';
import 'package:janalight/features/my_order/presentation/components/order_tap_button.dart';
import 'package:janalight/features/my_order/presentation/ui_screen/cancel_order_screen.dart';
//import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({super.key});

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage> {
  int selectedTab = 0; // 0: Active / 1: Completed / 2: Cancelled

  // بيانات Active
  final List activeOrders = [
    {
      "title": "Gray wall mounted power track UK standard socket",
      "items": "2 items",
      "price": "\$20.00",
      "date": "29 Nov, 01:20 pm",
      "image": "images/product_6.jpeg",
    },
  ];

  // this data for completed
  final List completedOrders = [
    {
      "title": "Electrical panel",
      "items": "2 items",
      "price": "\$50.00",
      "date": "29 Nov, 01:20 pm",
      "image": "images/product_6.jpeg",
      "status": "Order delivered",
    },
    {
      "title": "Smart Switch",
      "items": "1 item",
      "price": "\$35.00",
      "date": "25 Nov, 10:00 am",
      "image": "images/product_6.jpeg",
      "status": "Order delivered",
    },
  ];

  final List cancelledOrders = [];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenHeight = size.height;
    final double screenWidth = size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      extendBody: true,

      appBar: AppBar(
        title: Text(
          "My Orders",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: screenWidth * 0.05,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: screenWidth * 0.05,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(top: screenHeight * 0.01),
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF8F8F8),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(screenWidth * 0.1),
            topRight: Radius.circular(screenWidth * 0.1),
            bottomLeft: Radius.circular(screenWidth * 0.1),
            bottomRight: Radius.circular(screenWidth * 0.1),
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.03),

            // Tabs Buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OrderTabButton(
                    title: "Active",
                    isSelected: selectedTab == 0,
                    onTap: () => setState(() => selectedTab = 0),
                  ),
                  OrderTabButton(
                    title: "Completed",
                    isSelected: selectedTab == 1,
                    onTap: () => setState(() => selectedTab = 1),
                  ),
                  OrderTabButton(
                    title: "Cancelled",
                    isSelected: selectedTab == 2,
                    onTap: () => setState(() => selectedTab = 2),
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.015),

            Expanded(child: _buildBody()),
          ],
        ),
      ),
  //    bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildBody() {
    final double screenHeight = MediaQuery.of(context).size.height;

    // Select list for selected tap 
    List currentList;
    if (selectedTab == 0) {
      currentList = activeOrders;
    } else if (selectedTab == 1) {
      currentList = completedOrders;
    } else {
      currentList = cancelledOrders;
    }

    if (currentList.isEmpty) {
      String emptyMsg = selectedTab == 0
          ? "You don't have any active orders"
          : selectedTab == 1
          ? "No completed orders yet"
          : "No cancelled orders";
      return EmptyOrdersView(message: emptyMsg);
    }

    return ListView.builder(
      padding: EdgeInsets.only(top: 10, bottom: screenHeight * 0.15),
      itemCount: currentList.length,
      itemBuilder: (context, index) {

        return OrderCard(
          orderData: currentList[index],
          isCompleted: selectedTab == 1, //for show leave a review buttom
          onCancel: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const CancelOrderPage()),
            );
          },

          onLeaveReview: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    LeaveAReviewPage(orderData: currentList[index]),
              ),
            );
          },

          onOrderAgain: () {
          },
        );
      },
    );
  }
}
