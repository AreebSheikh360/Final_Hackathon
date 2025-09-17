import 'package:flutter/material.dart';
import 'package:rebuy_app/screens/login_screen.dart';
import 'package:rebuy_app/screens/profile_screen.dart';

class SidebarScreen extends StatelessWidget {
  final bool isDarkMode;
  
  const SidebarScreen({super.key, required this.isDarkMode});

  void _performLogout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(100),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF5A5F)),
                ),
                SizedBox(height: 16),
                Text(
                  "Logging out...",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        );
      },
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isDarkMode ? Colors.grey[900] : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final tileColor = isDarkMode ? (Colors.grey[800] ?? Colors.grey) : const Color(0xFFE8F4F8);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ✅ Header
          Padding(
            padding: const EdgeInsets.only(bottom: 20, top: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "ReBuy",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: textColor),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // ✅ Sidebar Options
          _buildSidebarButton(
            context: context,
            icon: Icons.person,
            title: "My Account",
            subtitle: "Edit your details, account settings",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
            tileColor: tileColor,
            textColor: textColor,
          ),
          _buildSidebarButton(
            context: context,
            icon: Icons.shopping_bag,
            title: "My Orders",
            subtitle: "View all your orders",
            onTap: () {
              // TODO: Navigate to Orders Screen
            },
            tileColor: tileColor,
            textColor: textColor,
          ),
          _buildSidebarButton(
            context: context,
            icon: Icons.sell,
            title: "My Listings",
            subtitle: "View your products listing for sale",
            onTap: () {
              // TODO: Navigate to Listings Screen
            },
            tileColor: tileColor,
            textColor: textColor,
          ),
          _buildSidebarButton(
            context: context,
            icon: Icons.favorite,
            title: "Liked Items",
            subtitle: "See the products you have wishlisted",
            onTap: () {
              // TODO: Navigate to Liked Items Screen
            },
            tileColor: tileColor,
            textColor: textColor,
          ),

          const SizedBox(height: 25),

          // ✅ Feedback + Sign out
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: textColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: Text(
                  "Feedback",
                  style: TextStyle(color: textColor, fontSize: 14),
                ),
              ),
              ElevatedButton(
                onPressed: () => _performLogout(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF5A5F),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Sign out",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          // ✅ Footer
          Center(
            child: Column(
              children: [
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF5A5F),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(60),
                      topRight: Radius.circular(60),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "ReBuy Inc. Version 1.0",
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarButton({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required Color tileColor,
    required Color textColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        onTap: onTap,
        tileColor: tileColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        leading: Icon(icon, color: textColor),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey[700]),
        ),
      ),
    );
  }
}