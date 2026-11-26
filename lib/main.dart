import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ticked/constants/pages.dart';
import 'package:ticked/constants/routes.dart';
import 'package:ticked/controllers/api_controller.dart';
import 'package:ticked/controllers/auth_controller.dart';
import 'package:ticked/controllers/utils_controller.dart';
import 'package:ticked/views/main_page.dart';
import 'package:ticked/views/auth/login_page.dart';
import 'package:ticked/views/auth/signup_page.dart';
import 'package:ticked/views/auth/splash_screen.dart';

void main() async {
  final utils = Get.put(AppUtils(), permanent: true);
  await utils.initPrefs();
  Get.put(ApiController(), permanent: true);
  Get.put(AuthController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Ticked',
      home: const SplashScreen(),
      themeMode: ThemeMode.light,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
