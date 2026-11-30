import 'package:flutter/material.dart' show Widget;
import 'package:get/state_manager.dart';
import 'package:ticked/views/calendar/calendar_page.dart';
import 'package:ticked/views/focus/focus_page.dart';
import 'package:ticked/views/home/home_page.dart';
import 'package:ticked/views/profile/profile_page.dart';

class MainController extends GetxController {
  final RxInt currentScreenIndex = 0.obs;

  void switchScreens(int index) => currentScreenIndex.value = index;

  List<Widget> get screens => [
    HomeScreen(),
    const CalendarScreen(),
    const FocusScreen(),
    const ProfileScreen(),
  ];
}
