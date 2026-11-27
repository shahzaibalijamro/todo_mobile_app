import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ticked/constants/animations.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/task_controller.dart';
import 'package:ticked/models/task_model.dart';
import 'package:ticked/widgets/task_tiles.dart';

class TasksSection extends StatelessWidget {
  TasksSection({
    super.key,
  });
  final TaskController controller = Get.find<TaskController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "My Tasks",
              style: GoogleFonts.googleSansFlex(
                fontWeight: FontWeight.w700,
                fontSize: 22,
                color: AppColors.darkNavyText,
              ),
            ),
            Row(
              children: [
                TextButton.icon(
                  style: TextButton.styleFrom(
                    iconAlignment: IconAlignment.end,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                  ),
                  onPressed: () {},
                  label: Text(
                    "See all",
                    style: GoogleFonts.googleSansFlex(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryPurple,
                      fontSize: 16,
                    ),
                  ),
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.primaryPurple,
                    size: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
        Obx(() {
          final taskList = controller.taskList;
          if (taskList.isEmpty) {
            return Column(
              children: [
                const SizedBox(height: 20),
                Center(
                  child: Lottie.asset(
                    AppAnimations.nothingAnimation,
                    height: 250,
                  ),
                ),
                Center(
                  child: Text(
                    "No tasks yet",
                    style: GoogleFonts.googleSansFlex(
                      color: AppColors.mutedText,
                      fontSize: 24,
                    ),
                  ),
                ),
                const SizedBox(height: 50),
              ],
            );
          }

          return ListView.builder(
            // This list is inside the page's main ListView. Let it take only
            // the space its rows need and let the parent handle scrolling.
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.only(top: 10, bottom: 50),
            itemBuilder: (context, index) {
              final Task currentTask = taskList[index];
              return TaskTile(
                currentTask: currentTask,
                currentIndex: index,
                toggleTaskStatus: controller.toggleTaskStatus,
                openModalSheet: controller.openModalSheet,
              );
            },
            itemCount: taskList.length,
          );
        }),
      ],
    );
  }
}
