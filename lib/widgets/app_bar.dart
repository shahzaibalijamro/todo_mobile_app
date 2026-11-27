import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/auth_controller.dart';
import 'package:ticked/controllers/main_controller.dart';
import 'package:ticked/utils/date_time_utils.dart';

class MyAppBar extends StatefulWidget {
  const new({super.key});

  @override
  State<MyAppBar> createState() => _MyAppBarState();
}

class _MyAppBarState extends State<MyAppBar> {
  final MainController mainController = Get.find<MainController>();
  final AuthController authController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 15, bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Obx(
                () {
                  final currentScreen = mainController.currentScreenIndex.value;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentScreen == 0
                            ? "Good ${isMorningOrAfterNoon()}, ${authController.user.value!.name}"
                            : currentScreen == 1
                            ? "Calendar"
                            : currentScreen == 2
                            ? "Focus"
                            : "Profile",
                        maxLines: 2,
                        style: GoogleFonts.googleSansFlex(
                          fontWeight: FontWeight.w700,
                          fontSize: 22,
                          color: AppColors.darkNavyText,
                        ),
                      ),
                      Text(
                        currentScreen == 0
                            ? getCurrentDay()
                            : currentScreen == 1
                            ? "Plan your day, one task at a time."
                            : currentScreen == 2
                            ? "One task at a time."
                            : "Make this space yours.",
                        style: GoogleFonts.googleSansFlex(
                          fontWeight: FontWeight.w500,
                          color: AppColors.mutedText,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Obx(() {
              final currentScreen = mainController.currentScreenIndex.value;
              if (currentScreen == 3) {
                return const SizedBox.shrink();
              }
              return InkWell(
                onTap: () => mainController.switchScreens(3),
                child: const CircleAvatar(
                  backgroundColor: AppColors.paleLavender,
                  radius: 32,
                  child: Icon(
                    Icons.person,
                    size: 46,
                    color: AppColors.primaryPurple,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
