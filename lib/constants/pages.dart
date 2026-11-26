import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/constants/routes.dart';
import 'package:ticked/views/auth/login_page.dart';
import 'package:ticked/views/auth/signup_page.dart';
import 'package:ticked/views/auth/splash_screen.dart';
import 'package:ticked/views/main_page.dart';

class AppPages {
  AppPages._();

  static const String initial = AppRoutes.splash;

  static final List<GetPage> routes = [
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.register, page: () => const SignUpScreen()),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainScreen(),
      transition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 400),
    ),
  ];

  static final List<BottomNavigationBarItem> bottomNavItems = [
    BottomNavigationBarItem(
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.home_filled),
          Text(
            "Home",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
      label: "Home",
      activeIcon: Column(
        children: [
          const Icon(Icons.home_filled),
          Text(
            "Home",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.primaryPurple,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.primaryPurple,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    ),
    BottomNavigationBarItem(
      icon: Column(
        children: [
          const Icon(Icons.calendar_today_outlined),
          Text(
            "Calendar",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
      label: "Calendar",
      activeIcon: Column(
        children: [
          const Icon(Icons.calendar_today_outlined),
          Text(
            "Calendar",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.primaryPurple,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.primaryPurple,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    ),
    BottomNavigationBarItem(
      icon: Column(
        children: [
          const Icon(PhosphorIconsBold.crosshair),
          Text(
            "Focus",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
      label: "Focus",
      activeIcon: Column(
        children: [
          const Icon(PhosphorIconsBold.crosshair),
          Text(
            "Focus",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.primaryPurple,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.primaryPurple,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    ),
    BottomNavigationBarItem(
      icon: Column(
        children: [
          const Icon(Icons.person),
          Text(
            "Profile",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
      label: "Profile",
      activeIcon: Column(
        children: [
          const Icon(Icons.person),
          Text(
            "Profile",
            style: GoogleFonts.googleSansFlex(
              fontWeight: const FontWeight(600),
              color: AppColors.primaryPurple,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 25,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.primaryPurple,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    ),
  ];
}
