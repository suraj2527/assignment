import 'package:get/get.dart';
import 'package:quickcart/dummy_data/dummy_products.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var productList = <ProductModel>[].obs;

  void loadProducts(String city) {
    productList.value =
        dummyProducts.toList();
  }
}
