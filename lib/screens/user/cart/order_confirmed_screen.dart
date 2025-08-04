import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:quickcart/controllers/order_controller.dart';
import 'package:quickcart/models/order_model.dart';

class OrderConfirmedScreen extends StatefulWidget {
  final List<Map<String, dynamic>> orderedItems;

  const OrderConfirmedScreen({Key? key, required this.orderedItems})
    : super(key: key);

  @override
  _OrderConfirmedScreenState createState() => _OrderConfirmedScreenState();
}

class _OrderConfirmedScreenState extends State<OrderConfirmedScreen> {
  String userLocation = "Fetching location...";
  String estimatedTime = "30 - 45 mins";
  final OrderController orderController = Get.put(OrderController());

  @override
  void initState() {
    super.initState();
    fetchLocation();
    Future.delayed(const Duration(seconds: 1), () {
      final orders =
          widget.orderedItems.map((item) {
            return OrderModel(
              name: item['name'],
              description: item['description'] ?? 'No Description',
            );
          }).toList();

      orderController.addOrders(orders);
      Get.back();
    });
  }

  Future<void> fetchLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => userLocation = "Location services are disabled.");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          setState(() => userLocation = "Permission denied.");
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      Placemark place = placemarks.first;

      setState(() {
        userLocation =
            "${place.name}, ${place.street}, ${place.locality}, ${place.postalCode}, ${place.administrativeArea}, ${place.country}";
      });
    } catch (e) {
      setState(() => userLocation = "Failed to get location.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.check_circle_outline, size: 80, color: Colors.green),
              SizedBox(height: 20),
              Text(
                "Thank you for your order!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                "Redirecting to your Orders...",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
