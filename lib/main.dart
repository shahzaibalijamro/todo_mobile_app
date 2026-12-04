import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ticked/constants/pages.dart';
import 'package:ticked/controllers/api_controller.dart';
import 'package:ticked/controllers/auth_controller.dart';
import 'package:ticked/controllers/utils_controller.dart';
import 'package:ticked/firebase_options.dart';
import 'package:ticked/views/auth/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  debugPrint('Firebase initialized successfully!');
  debugPrint('Project ID: ${Firebase.app().options.projectId}');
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
      theme: ThemeData(splashColor: Colors.transparent),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
