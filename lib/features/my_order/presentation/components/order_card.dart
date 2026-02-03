import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';

class OrderCard extends StatelessWidget {
  final Map orderData;
  final VoidCallback onCancel;
  // this boolean variable for the state and action if needed
  final bool isCompleted; 
  final VoidCallback? onLeaveReview;
  final VoidCallback? onOrderAgain;

  const OrderCard({
    super.key,
    required this.orderData,
    required this.onCancel,
    this.isCompleted = false, // the value for active state
    this.onLeaveReview,
    this.onOrderAgain,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: size.height * 0.01,
      ),
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  orderData['image'],
                  width: screenWidth * 0.18,
                  height: screenWidth * 0.18,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: screenWidth * 0.18,
                    height: screenWidth * 0.18,
                    color: Colors.grey[200],
                    child: Icon(Icons.image_not_supported, size: screenWidth * 0.06),
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.03),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      orderData['title'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.038,
                        color: AppColors.textPrimary, 
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: size.height * 0.005),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          orderData['items'],
                          style: TextStyle(color: Colors.grey, fontSize: screenWidth * 0.032),
                        ),
                        Text(
                          orderData['price'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.042,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      orderData['date'],
                      style: TextStyle(color: Colors.grey, fontSize: screenWidth * 0.03),
                    ),

                    // "Order delivered" show this line for completed order state
                    if (isCompleted) ...[
                      SizedBox(height: size.height * 0.005),
                      Row(
                        children: [
                          Icon(Icons.check_circle_outline, color: AppColors.primary, size: screenWidth * 0.035),
                          SizedBox(width: 4),
                          Text(
                            "Order delivered",
                            style: TextStyle(color: AppColors.primary, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          
          SizedBox(height: size.height * 0.02),

          // change buttons with state
          if (!isCompleted)
            // cancel order in active state
            _actionButton(
              context,
              "Cancel Order",
              AppColors.primary,
              Colors.white,
              onCancel,
              isFullWidth: true,
            )
          else
            // "Leave Review" & "Order Again"  in completed state
            Row(
              children: [
                Expanded(
                  child: _actionButton(
                    context,
                    "Leave a review",
                    AppColors.primary,
                    Colors.white,
                    onLeaveReview ?? () {},
                  ),
                ),
                SizedBox(width: screenWidth * 0.03),
                Expanded(
                  child: _actionButton(
                    context,
                    "Order Again",
                    const Color(0xFFFFEBD8), 
                    AppColors.primary, 
                    onOrderAgain ?? () {},
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _actionButton(
    BuildContext context,
    String title,
    Color bg,
    Color txt,
    VoidCallback onTap, {
    bool isFullWidth = false,
  }) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isFullWidth ? double.infinity : null,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.012,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(25),  
        ),
        child: Text(
          title,
          style: TextStyle(
            color: txt,
            fontSize: screenWidth * 0.035,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}