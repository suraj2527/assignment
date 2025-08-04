import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/bindings/initial_binding.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.login,
      getPages: AppRoutes.routes,
      title: 'Service App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
    );
  }
}
