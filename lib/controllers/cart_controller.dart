import 'package:get/get.dart';

class CartController extends GetxController {
  var cartItems = <Map<String, dynamic>>[].obs;
  var placedOrders = <Map<String, dynamic>>[].obs;

  void addItem(Map<String, dynamic> item) {
    int index = cartItems.indexWhere((e) => e['name'] == item['name']);
    if (index != -1) {
      cartItems[index]['quantity'] += 1;
      cartItems.refresh();
    } else {
      cartItems.add({...item, 'quantity': 1});
    }
  }

  void removeItem(String name) {
    cartItems.removeWhere((item) => item['name'] == name);
  }

  void increaseQuantity(String name) {
    int index = cartItems.indexWhere((item) => item['name'] == name);
    if (index != -1) {
      cartItems[index]['quantity'] += 1;
      cartItems.refresh();
    }
  }

  void decreaseQuantity(String name) {
    int index = cartItems.indexWhere((item) => item['name'] == name);
    if (index != -1) {
      if (cartItems[index]['quantity'] > 1) {
        cartItems[index]['quantity'] -= 1;
      } else {
        cartItems.removeAt(index);
      }
      cartItems.refresh();
    }
  }

  double get total => cartItems.fold(
        0,
        (sum, item) => sum + item['price'] * item['quantity'],
      );

  void placeOrder({required String deliveryLocation}) {
    if (cartItems.isNotEmpty) {
      placedOrders.add({
        'items': List<Map<String, dynamic>>.from(cartItems),
        'totalAmount': total,
        'timestamp': DateTime.now().toString(),
        'deliveryLocation': deliveryLocation,
        'estimatedDelivery': DateTime.now().add(Duration(minutes: 30)).toString(),
      });
      cartItems.clear();
    }
  }
}
