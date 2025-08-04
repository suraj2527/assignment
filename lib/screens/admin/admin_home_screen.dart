import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcart/controllers/admin_navigation_controller.dart';
import 'package:quickcart/screens/admin/orders_page.dart';
import 'package:quickcart/screens/admin/products_page.dart';
import 'package:quickcart/screens/admin/reports_page.dart';
import 'package:quickcart/screens/admin/users_page.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  static const Color appBackground = Color.fromARGB(255, 41, 102, 109);
  static const Color appBarColor = Color.fromARGB(255, 5, 37, 43);

  @override
  Widget build(BuildContext context) {
    final AdminNavigationController navController = Get.put(
      AdminNavigationController(),
    );

    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        backgroundColor: appBarColor,
        elevation: 0,
        title: const Text('Admin Panel', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const AdminDrawer(),
      body: Obx(() {
        return _buildPage(navController.currentPage.value);
      }),
    );
  }

  Widget _buildPage(AdminPage page) {
    switch (page) {
      case AdminPage.dashboard:
        return const AdminDashboard();
      case AdminPage.orders:
        return const OrdersPage();
      case AdminPage.users:
        return const UsersPage();
      case AdminPage.products:
        return const ProductsPage();
      case AdminPage.reports:
        return const ReportsPage();
    }
  }
}

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({super.key});

  static const Color drawerColor = Color.fromARGB(255, 5, 37, 43);
  static const Color drawerText = Color.fromARGB(255, 215, 243, 247);

  @override
  Widget build(BuildContext context) {
    final AdminNavigationController navController = Get.find();

    return Drawer(
      backgroundColor: drawerColor,
      child: Column(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: drawerColor),
            child: Text(
              'Admin Panel',
              style: TextStyle(color: drawerText, fontSize: 24),
            ),
          ),
          _buildDrawerItem(
            Icons.dashboard,
            "Dashboard",
            AdminPage.dashboard,
            navController,
          ),
          _buildDrawerItem(
            Icons.shopping_bag,
            "Orders",
            AdminPage.orders,
            navController,
          ),
          _buildDrawerItem(
            Icons.people,
            "Users",
            AdminPage.users,
            navController,
          ),
          _buildDrawerItem(
            Icons.category,
            "Products",
            AdminPage.products,
            navController,
          ),
          _buildDrawerItem(
            Icons.bar_chart,
            "Reports",
            AdminPage.reports,
            navController,
          ),
          const Spacer(),

          /// 🔴 Logout Button
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white),
            title: const Text('Logout', style: TextStyle(color: Colors.white)),
            onTap: () {
              showDialog(
                context: context,
                builder:
                    (ctx) => AlertDialog(
                      backgroundColor: drawerColor,
                      title: const Text(
                        'Confirm Logout',
                        style: TextStyle(color: Colors.white),
                      ),
                      content: const Text(
                        'Are you sure you want to logout?',
                        style: TextStyle(color: Colors.white70),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            Get.offAllNamed(
                              '/login',
                            ); 
                          },
                          child: const Text(
                            'Logout',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        ),
                      ],
                    ),
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    IconData icon,
    String title,
    AdminPage page,
    AdminNavigationController controller,
  ) {
    return Obx(
      () => ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        selected: controller.currentPage.value == page,
        selectedTileColor: Colors.blueGrey.shade700,
        onTap: () {
          controller.changePage(page);
          Get.back(); // close drawer
        },
      ),
    );
  }
}

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  String selectedMonth = 'August';

  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  final Map<String, int> orderStats = {
    'Today\'s Orders': 12,
    'Total Orders': 120,
    'Completed Orders': 95,
    'Cancelled Orders': 5,
  };

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = const Color.fromARGB(255, 5, 37, 43);
    final Color cardColor = const Color.fromARGB(255, 14, 55, 63);
    final Color textColor = Colors.white;
    final Color accentColor = const Color.fromARGB(255, 0, 191, 255);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Dashboard",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              DropdownButton<String>(
                dropdownColor: backgroundColor,
                value: selectedMonth,
                iconEnabledColor: accentColor,
                style: TextStyle(color: textColor),
                onChanged: (value) {
                  setState(() {
                    selectedMonth = value!;
                  });
                },
                items:
                    months.map((month) {
                      return DropdownMenuItem<String>(
                        value: month,
                        child: Text(month),
                      );
                    }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = constraints.maxWidth > 400 ? 2 : 1;
                return GridView.count(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.4,
                  children:
                      orderStats.entries.map((entry) {
                        return Card(
                          color: cardColor,
                          elevation: 6,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  entry.key,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: textColor.withOpacity(0.9),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  entry.value.toString(),
                                  style: TextStyle(
                                    fontSize: 32,
                                    color: accentColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
