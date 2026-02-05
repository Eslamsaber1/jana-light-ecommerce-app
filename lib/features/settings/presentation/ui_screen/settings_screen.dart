import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
//import 'package:janalight/features/navbar/presentation/ui_screen/nav_bar_section.dart';
import 'package:janalight/features/settings/presentation/ui_screen/password_setting_screen.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      extendBody: true,
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05,
              vertical: 30,
            ),
            children: [
              // 1. Password Setting
              _buildSettingsItem(
                icon: Icons.vpn_key_outlined,
                title: "Password Setting",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (c) => const PasswordSettingPage()),
                  );
                },
              ),

              const SizedBox(height: 10),

              // 2. Delete Account
              _buildSettingsItem(
                icon: Icons.person_outline,
                title: "Delete Account",
                onTap: () {},
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
//      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  //widget for build list item (delete account & passward setting)
  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 1.5),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      trailing: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    );
  }
}
