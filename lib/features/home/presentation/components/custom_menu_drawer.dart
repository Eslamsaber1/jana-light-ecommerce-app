import 'package:flutter/material.dart';
import 'package:janalight/core/theme/app_colors.dart';
import 'package:janalight/features/Delivery_Address/presentation/ui_screen/delivery_address_screen.dart';
import 'package:janalight/features/home/presentation/ui_screen/main_navigation_screen.dart';
import 'package:janalight/features/my_order/presentation/ui_screen/my_order_screen.dart';
import 'package:janalight/features/profile/presentation/ui_screen/profile_screen.dart';
import 'package:janalight/features/settings/presentation/ui_screen/settings_screen.dart';
import 'package:janalight/features/support/presentation/ui_screen/help_faqs_screen.dart';

class CustomMenuDrawer extends StatelessWidget {
  const CustomMenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width * 0.78,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(80),
          bottomRight: Radius.circular(80),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 60),
          // Profile
          ListTile(
            leading: const CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("images/profile_image.png"),
            ),
            title: const Text(
              "Peter Toni",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: AppColors.primary,
              ),
            ),
            subtitle: const Text(
              "Peter_Toni@email.com",
              style: TextStyle(fontSize: 12, color: AppColors.primary),
            ),
          ),
          const Divider(indent: 20, endIndent: 20, thickness: 1),

          // Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              physics: const BouncingScrollPhysics(),
              children: [
                _drawerItem(
                  icon: Icons.shopping_bag_outlined,
                  color: AppColors.icon,
                  title: "My Orders",
                  onTap: () {
                    Navigator.pop(context);
                    _navigate(context, const MyOrdersPage());
                  },
                ),
                _drawerItem(
                  icon: Icons.person_outline,
                  color: AppColors.icon,
                  title: "My Profile",
                  onTap: () {
                    Navigator.pop(context);
                    _navigate(context, const ProfilePage());
                  },
                ),
                _drawerItem(
                  icon: Icons.location_on_outlined,
                  color: AppColors.icon,
                  title: "Delivery Address",
                  onTap: () {
                    Navigator.pop(context);
                    _navigate(context, const DeliveryAddressPage());
                  },
                ),
                _drawerItem(
                  icon: Icons.phone_in_talk_outlined,
                  color: AppColors.icon,
                  title: "Contact Us",
                  onTap: () {
                    // close the menu
                    Navigator.pop(context);
                    MainNavigationScreen.of(context)?.changePage(3);
                  },
                ),
                _drawerItem(
                  icon: Icons.chat_bubble_outline,
                  color: AppColors.icon,
                  title: "Help & FAQs",
                  onTap: () {
                    Navigator.pop(context);
                    _navigate(context, const HelpFaqScreen());
                  },
                ),
                _drawerItem(
                  icon: Icons.settings_outlined,
                  color: AppColors.icon,
                  title: "Settings",
                  onTap: () {
                    Navigator.pop(context);
                    _navigate(context, const SettingsPage());
                  },
                ),
              ],
            ),
          ),

          const Divider(indent: 20, endIndent: 20, thickness: 1),
          _drawerItem(
            icon: Icons.logout,
            color: AppColors.icon,
            title: "Log Out",
            onTap: () => _showLogoutDialog(context),
          ),
          const SizedBox(height: 55),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = const Color(0xFFE65100),
  }) {
    return ListTile(
      leading: Icon(icon, color: color, size: 26),
      title: Text(
        title,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      onTap: onTap,
    );
  }

  void _navigate(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  void _showLogoutDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(30),
          decoration: const BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40),
              topRight: Radius.circular(40),
            ),
          ),
          height: 250,
          child: Column(
            children: [
              const Text(
                "Are you sure you want\nto log out?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white, width: 2),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Text(
                        "Yes, logout",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
