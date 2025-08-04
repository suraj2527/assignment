import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcart/controllers/cart_controller.dart';
import '../../controllers/location_controller.dart';
import '../../controllers/product_controller.dart';

class HomeScreen extends StatelessWidget {
  final locationController = Get.find<LocationController>();
  final productController = Get.find<ProductController>();
  final TextEditingController _locationSearchController = TextEditingController();
  final CartController cartController = Get.find<CartController>();

  final Color appBackground = Color.fromARGB(255, 41, 102, 109);
  final Color cardColor = Color(0xFF184E54);
  final Color accentColor = Color.fromARGB(255, 0, 0, 0);
  final Color textColor = Color.fromARGB(255, 215, 243, 247);
  final Color quantityButtonColor = Color(0xFF3FB8AF);
  final Color successGreen = Color(0xFF184E54);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 5, 37, 43),
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Obx(() {
            final city = locationController.currentCity.value;
            return Row(
              children: [
                Icon(Icons.location_on, color: Colors.redAccent),
                SizedBox(width: 6),
                Text(
                  city.isEmpty ? "Fetching..." : city,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 36,
                    width: 20,
                    child: TextField(
                      
                      controller: _locationSearchController,
                      onSubmitted: (value) {
                        final newCity = value.trim();
                        if (newCity.isNotEmpty) {
                          locationController.setLocation(newCity);
                          productController.loadProducts(newCity);
                        }
                      },
                      style: TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        hintText: 'Search location...',
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                        contentPadding: EdgeInsets.symmetric(vertical: 0),
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart_checkout_rounded, color: Colors.white),
            onPressed: () {
              Get.toNamed('/cart');
            },
          ),
        ],
      ),
      body: Obx(() {
        final position = locationController.currentPosition.value;
        final city = locationController.currentCity.value;

        if (position == null) {
          return Center(child: CircularProgressIndicator());
        }

        if (city.isNotEmpty && productController.productList.isEmpty) {
          productController.loadProducts(city);
        }

        if (productController.productList.isEmpty) {
          return Center(
            child: Text(
              "No items found in $city",
              style: TextStyle(fontSize: 16, color: Colors.grey[400]),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            itemCount: productController.productList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.70,
            ),
            itemBuilder: (context, index) {
              final product = productController.productList[index];

              return Obx(() {
                final cartItem = cartController.cartItems
                    .firstWhereOrNull((item) => item['name'] == product.name);
                final quantity = cartItem != null ? cartItem['quantity'] as int : 1;

                return Card(
                  color: cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          product.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.grey[300]),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          '₹${product.price}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green[300],
                          ),
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: Icon(Icons.remove_circle_outline, color: quantityButtonColor),
                              onPressed: quantity > 0
                                  ? () => cartController.decreaseQuantity(product.name)
                                  : null,
                            ),
                            Text(
                              '$quantity',
                              style: TextStyle(fontSize: 16, color: textColor),
                            ),
                            IconButton(
                              icon: Icon(Icons.add_circle_outline, color: quantityButtonColor),
                              onPressed: () => cartController.increaseQuantity(product.name),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accentColor,
                            minimumSize: Size(double.infinity, 36),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: Icon(Icons.shopping_cart_outlined, size: 18, color: Colors.white),
                          label: Text('Add to Cart', style: TextStyle(color: Colors.white)),
                          onPressed: () {
                            cartController.addItem({
                              'name': product.name,
                              'price': product.price,
                              'quantity': 1,
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${product.name} added to cart",
                                  style: TextStyle(color: Colors.white),
                                ),
                                backgroundColor: successGreen,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              });
            },
          ),
        );
      }),
    );
  }
}
