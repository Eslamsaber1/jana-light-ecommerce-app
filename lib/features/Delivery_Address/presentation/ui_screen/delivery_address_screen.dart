import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/Delivery_Address/presentation/components/add_new_address.dart';
import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';

class DeliveryAddressPage extends StatefulWidget {
  const DeliveryAddressPage({super.key});

  @override
  State<DeliveryAddressPage> createState() => _DeliveryAddressPageState();
}

class _DeliveryAddressPageState extends State<DeliveryAddressPage> {
  // متغير لتحديد العنوان المختار حالياً (Home هو الافتراضي مثلاً)
  String selectedAddress = "My home";

  // قائمة العناوين (بيانات تجريبية تحاكي ما يضيفه المستخدم)
  final List<Map<String, String>> addresses = [
    {
      "title": "My home",
      "address":
          "Apartment 14, Building 6, Mostafa El-Nahas Street, Nasr City, Cairo, Egypt",
    },
    {
      "title": "My Office",
      "address":
          "778 Locust Office 302, Building B, Smart Village, 26th of July Corridor, Giza, Egypt",
    },
    {
      "title": "Parent's House",
      "address":
          "Apartment 3, Building 12, El-Horreya Road, Sidi Gaber, Alexandria, Egypt",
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
        title: const Text(
          "Delivery Address",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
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
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.only(
                  top: size.height * 0.04,
                  left: screenWidth * 0.06,
                  right: screenWidth * 0.06,
                  bottom: 20,
                ),
                itemCount: addresses.length,
                separatorBuilder: (context, index) =>
                    const Divider(height: 40, color: Colors.black12),
                itemBuilder: (context, index) {
                  final item = addresses[index];
                  bool isSelected = selectedAddress == item['title'];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAddress = item['title']!;
                      });
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.home_outlined,
                          color: AppColors.primary,
                          size: screenWidth * 0.08,
                        ),
                        SizedBox(width: screenWidth * 0.04),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item['address']!,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary,
                              width: 2,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 6,
                            backgroundColor: isSelected
                                ? AppColors.primary
                                : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.only(bottom: size.height * 0.12),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (c) => AddNewAddressPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.1,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  "Add New Address",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
