import 'package:get/get.dart';
import '../models/order_model.dart';

class OrderController extends GetxController {
  var orders = <OrderModel>[].obs;

  void addOrders(List<OrderModel> newOrders) {
    orders.addAll(newOrders);
  }
}
