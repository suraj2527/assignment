import 'package:get/get.dart';
import 'package:quickcart/controllers/admin_navigation_controller.dart';
import 'package:quickcart/controllers/cart_controller.dart';
import 'package:quickcart/controllers/nav_controller.dart';
import 'package:quickcart/controllers/order_controller.dart';
import '../location_controller.dart';
import '../product_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LocationController());
    Get.put(ProductController());
    Get.put(CartController());
    Get.put(OrderController());
    Get.put(NavController());
    Get.put(AdminNavigationController());
  }
}
