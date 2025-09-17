import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rebuy_app/theme.controller.dart';
import 'screens/splash_screen.dart';

void main() {
  // Register ThemeController
  Get.put(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ReBuy App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system, // Default
      home: const SplashScreen(),
    );
  }
}
