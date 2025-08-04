import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationController extends GetxController {
  Rx<Position?> currentPosition = Rx<Position?>(null);
  RxString currentCity = ''.obs;
  RxString selectedCity = ''.obs;
  RxBool isFetchingLocation = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCurrentLocation();
  }

  Future<void> fetchCurrentLocation() async {
    try {
      isFetchingLocation.value = true;

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        isFetchingLocation.value = false;
        return Future.error('Location services are disabled.');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          isFetchingLocation.value = false;
          return Future.error('Location permissions are denied.');
        }
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      currentPosition.value = position;
      await _getCityFromCoordinates(position);
    } catch (e) {
      print('Error getting current location: $e');
    } finally {
      isFetchingLocation.value = false;
    }
  }

  Future<void> _getCityFromCoordinates(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        String city = placemarks.first.locality ?? 'Unknown City';
        currentCity.value = city;
        selectedCity.value = city;
      }
    } catch (e) {
      print('Error getting city: $e');
      currentCity.value = 'Unknown';
      selectedCity.value = 'Unknown';
    }
  }

  void setLocation(String cityName) {
    selectedCity.value = cityName;
  }

  void resetToCurrentCity() {
    selectedCity.value = currentCity.value;
  }

  String get selectedLocation => selectedCity.value;
}
