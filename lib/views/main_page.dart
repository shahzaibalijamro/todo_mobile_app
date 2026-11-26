import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/main_controller.dart';
import 'package:ticked/utils/user_utils.dart';
import 'package:ticked/views/calendar/calendar_page.dart';
import 'package:ticked/views/focus/focus_page.dart';
import 'package:ticked/views/home/home_page.dart';
import 'package:ticked/views/auth/login_page.dart';
import 'package:ticked/views/profile/profile_page.dart';
import 'package:ticked/models/user_model.dart';

enum Screen { home, calendar, focus, profile }

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final MainController controller = Get.find<MainController>();
  int currentIndex = 0;
  bool isLoading = true;

  final List<Widget> screens = [
    HomeScreen(),
    const CalendarScreen(),
    const FocusScreen(),
    ProfileScreen(),
  ];

  // User? getUser (String email) async => await findUser(email: email);

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryPurple,
        shape: const CircleBorder(),
        onPressed: () {
          // openModalSheet();
        },
        child: const Icon(
          Icons.add,
          color: AppColors.whiteCards,
          size: 35,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Obx(() {
          return screens[currentIndex];
        }),
      ),
      bottomNavigationBar: BottomNavigationBar(
        enableFeedback: true,
        showSelectedLabels: false,
        selectedItemColor: AppColors.primaryPurple,
        unselectedItemColor: AppColors.mutedText,
        showUnselectedLabels: false,
        iconSize: 30,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.whiteCards,
        currentIndex: currentIndex,
        onTap: controller.switchScreens,
        items: controller.navItems,
      ),
    );
  }
}
