import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcart/controllers/nav_controller.dart';
import 'package:quickcart/screens/user/cart/order_screen.dart';
import 'package:quickcart/screens/user/home_screen.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final NavController navController = Get.put(NavController());

  final List<Widget> _pages = [
    HomeScreen(),
    OrdersPage(),
    const ProfilePage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: navController.currentIndex.value,
          children: _pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Color.fromARGB(255, 5, 37, 43),
          currentIndex: navController.currentIndex.value,
          selectedItemColor: Color(0xFF3FB8AF),
          unselectedItemColor: Colors.white,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          onTap: navController.changeTab,
          items: [
            _buildNavItem(icon: Icons.home, label: 'Home', index: 0),
            _buildNavItem(icon: Icons.shopping_bag, label: 'Orders', index: 1),
            _buildNavItem(icon: Icons.person, label: 'Profile', index: 2),
            _buildNavItem(icon: Icons.settings, label: 'Settings', index: 3),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = navController.currentIndex.value == index;
    return BottomNavigationBarItem(
      label: label,
      icon: AnimatedScale(
        scale: isSelected ? 1.2 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Icon(icon),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  final Color appBackground = const Color.fromARGB(255, 41, 102, 109);

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color.fromARGB(255, 5, 37, 43),
        title: const Text("Logout",style: TextStyle(color: Colors.white),),
        content: const Text("Are you sure you want to logout?",style: TextStyle(color: Colors.white),),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(), 
            child: const Text("Cancel",style: TextStyle(color: Colors.white),),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Get.offAllNamed("/login"); 
            },
            child: const Text("Logout",style: TextStyle(color: Colors.red),),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 5, 37, 43),
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Profile Page",
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () => _showLogoutDialog(context),
                icon: const Icon(Icons.logout),
                label: const Text("Logout"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  final Color appBackground = const Color.fromARGB(255, 41, 102, 109);

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 5, 37, 43),
        title: const Text("Setting", style: TextStyle(color: Colors.white)),
      ),

      body: Center(
        child: Text("⚙️ Settings Page", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
