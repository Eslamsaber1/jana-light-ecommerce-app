import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String title;
  final String price;
  final String image;

  const ProductDetailsScreen({
    super.key,
    required this.title,
    required this.price,
    required this.image,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;
    final double screenHeight = size.height;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.primary,
      extendBody: true,
      appBar: AppBar(
        title: const Text(
          "Product Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(screenWidth * 0.1),
            topRight: Radius.circular(screenWidth * 0.1),
          ),
        ),
        child: Stack(
          children: [
            // 1. المحتوى القابل للتمرير
            SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 180 + bottomPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Image.asset(
                          widget.image,
                          height: screenHeight * 0.25,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            4,
                            (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              width: index == 1 ? 20 : 10,
                              height: 5,
                              decoration: BoxDecoration(
                                color: index == 1
                                    ? AppColors.primary
                                    : Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${widget.price} EGP",
                        style: const TextStyle(
                          fontSize: 22,
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          _buildQtyBtn(Icons.remove, isMinus: true),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              "1",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          _buildQtyBtn(Icons.add),
                        ],
                      ),
                    ],
                  ),
                  const Text(
                    "SKU : 19104013",
                    style: TextStyle(color: AppColors.primary, fontSize: 13),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Availability: In Stock",
                        style: TextStyle(color: Colors.orange, fontSize: 13),
                      ),
                      Row(
                        children: List.generate(
                          5,
                          (index) => const Icon(
                            Icons.star_border,
                            color: Colors.orange,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    "Category: Distribution Panels",
                    style: TextStyle(color: Colors.orange, fontSize: 13),
                  ),

                  const SizedBox(height: 20),

                  TabBar(
                    controller: _tabController,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: AppColors.primary,
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    labelPadding: EdgeInsets.zero,
                    tabs: const [
                      Tab(text: "Description"),
                      Tab(text: "Specifications"),
                      Tab(text: "More Details"),
                    ],
                  ),

                  SizedBox(
                    height: screenHeight * 0.4,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildDescriptionTab(),
                        _buildSpecificationsTab(),
                        _buildMoreDetailsTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            //  Add to Cart (Floating)
            Positioned(
              // الحسبة دي بتخلي الزرار فوق الـ NavBar مهما كان نوع الموبايل
              bottom: 90 + bottomPadding,
              left: 100,
              right: 100,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.white,
                ),
                label: const Text(
                  "Add to Cart",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  shadowColor: AppColors.primary.withOpacity(0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, {bool isMinus = false}) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: isMinus ? Colors.orange.shade100 : AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }

  Widget _buildDescriptionTab() {
    return const Padding(
      padding: EdgeInsets.only(top: 15),
      child: SingleChildScrollView(
        child: Text(
          "• ABB Primo distribution board is designed to provide safe and organized electrical power distribution.\n"
          "1- It features a strong metal enclosure with corrosion-resistant coating for long-lasting durability.\n"
          "2- The sturdy hinged door allows easy access for installation, inspection, and maintenance tasks.",
          style: TextStyle(height: 1.6, color: Colors.black87),
        ),
      ),
    );
  }

  Widget _buildSpecificationsTab() {
    final specs = {
      "Weight": "4.64 kg",
      "Dimensions": "52 x 34 x 11.5 cm",
      "Body Color": "Silver",
      "Body Material": "Sheet steel",
    };
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: Column(
        children: specs.entries
            .map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.key, style: const TextStyle(color: Colors.grey)),
                    Text(
                      e.value,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildMoreDetailsTab() {
    return const Padding(
      padding: EdgeInsets.only(top: 15),
      child: Text(
        "3 Phase Meter Panel 12 Lines Electronic Card Eco...",
        style: TextStyle(height: 1.5),
      ),
    );
  }
}
