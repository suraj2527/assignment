import 'package:get/get.dart';
import 'package:quickcart/screens/admin/admin_home_screen.dart';
import 'package:quickcart/screens/admin/products_page.dart';
import 'package:quickcart/screens/admin/reports_page.dart';
import 'package:quickcart/screens/admin/users_page.dart';
import 'package:quickcart/screens/user/cart/order_screen.dart';
import 'package:quickcart/screens/auth/login_screen.dart';
import 'package:quickcart/widgets/bottom_navbar.dart';
import 'package:quickcart/screens/user/cart/cart_screen.dart';

class AppRoutes {
  static const String home = '/home';
  static const cart = '/cart';
  static const order = '/order';
  static const admin = '/admin';
  static const login = '/login';



  static final routes = [
    GetPage(name: home, page: () => BottomNavScreen()),
    GetPage(name: cart, page: () => CartScreen()),
    GetPage(name: order, page: () => OrdersPage()),
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: admin, page: () => AdminHomePage()),
    GetPage(name: '/admin/orders', page: () => const OrdersPage()),
    GetPage(name: '/admin/users', page: () => const UsersPage()),
    GetPage(name: '/admin/products', page: () => const ProductsPage()),
    GetPage(name: '/admin/reports', page: () => const ReportsPage()),


  ];
}
