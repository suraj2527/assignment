// lib/controllers/admin_navigation_controller.dart
import 'package:get/get.dart';

enum AdminPage {
  dashboard,
  orders,
  users,
  products,
  reports,
}

class AdminNavigationController extends GetxController {
  var currentPage = AdminPage.dashboard.obs;

  void changePage(AdminPage page) {
    currentPage.value = page;
  }
}
