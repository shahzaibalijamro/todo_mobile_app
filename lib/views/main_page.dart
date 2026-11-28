import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/main_controller.dart';
import 'package:ticked/controllers/task_controller.dart';

enum Screen { home, calendar, focus, profile }

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final MainController controller = Get.put(MainController());
  final TaskController taskController = Get.put(TaskController());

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
          taskController.openModalSheet();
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
          final screens = controller.screens;
          final currentIndex = controller.currentScreenIndex.value;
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
        currentIndex: controller.currentScreenIndex.value,
        onTap: controller.switchScreens,
        items: controller.navItems,
      ),
    );
  }
}
