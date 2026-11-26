import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:ticked/constants/pages.dart';
import 'package:ticked/views/calendar/calendar_page.dart';
import 'package:ticked/views/focus/focus_page.dart';
import 'package:ticked/views/home/home_page.dart';
import 'package:ticked/views/profile/profile_page.dart';

class NavigationTab {
  final Widget screen;
  final BottomNavigationBarItem barItem;

  const NavigationTab({required this.screen, required this.barItem});
}

class MainController extends GetxController {
  final RxInt currentScreenIndex = 0.obs;

  void switchScreens(int index) => currentScreenIndex.value = index;

  List<NavigationTab> get appTabs => [
    NavigationTab(
      screen: const HomeScreen(),
      barItem: AppPages.bottomNavItems[0],
    ),
    NavigationTab(
      screen: const CalendarScreen(),
      barItem: AppPages.bottomNavItems[1],
    ),
    NavigationTab(
      screen: const FocusScreen(),
      barItem: AppPages.bottomNavItems[2],
    ),
    NavigationTab(
      screen: ProfileScreen(),
      barItem: AppPages.bottomNavItems[3],
    ),
  ];

  List<Widget> get screens => appTabs
      .map(
        (e) => e.screen,
      )
      .toList();

  List<BottomNavigationBarItem> get navItems => appTabs
      .map(
        (e) => e.barItem,
      )
      .toList();
}
