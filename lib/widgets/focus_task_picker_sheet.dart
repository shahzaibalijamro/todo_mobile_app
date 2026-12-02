import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ticked/constants/animations.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/focus_controller.dart';
import 'package:ticked/models/task_model.dart';
import 'package:ticked/utils/date_time_utils.dart';
import 'package:ticked/widgets/category_pill.dart';

class FocusTaskPickerSheet extends StatelessWidget {
  FocusTaskPickerSheet({super.key});

  final FocusController controller = Get.find<FocusController>();

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset(
            AppAnimations.nothingAnimation,
            height: 150,
          ),
          Text(
            'No pending tasks',
            style: GoogleFonts.figtree(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.darkNavyText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Add a new task or run a general focus session.',
            textAlign: TextAlign.center,
            style: GoogleFonts.figtree(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 18),
          InkWell(
            onTap: controller.openAddTaskFromEmptySheet,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.primaryPurple,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  'Add a task',
                  style: GoogleFonts.figtree(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteCards,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(Task task, bool isSelected) {
    return InkWell(
      onTap: () => controller.selectTask(task: task),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.whiteCards,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primaryPurple : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Text(
                    task.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.figtree(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkNavyText,
                    ),
                  ),
                  Row(
                    spacing: 12,
                    children: [
                      Row(
                        spacing: 4,
                        children: [
                          const Icon(
                            Icons.schedule,
                            size: 15,
                            color: AppColors.mutedText,
                          ),
                          Text(
                            formatDateTimeIntoTime(task.day),
                            style: GoogleFonts.figtree(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                      categoryPill(task.category),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: isSelected ? AppColors.primaryPurple : AppColors.mutedText,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double maxListHeight = MediaQuery.of(context).size.height * 0.48;

    return SafeArea(
      top: true,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 5,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.dragHandleColor,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select task',
                  style: GoogleFonts.figtree(
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                    color: AppColors.darkNavyText,
                  ),
                ),
                InkWell(
                  onTap: Get.back,
                  borderRadius: BorderRadius.circular(20),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.close,
                      color: AppColors.lightNavyText,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Obx(() {
              final List<Task> tasks = controller.incompleteTasks;
              final Task? currentTask = controller.selectedTask.value;

              if (tasks.isEmpty) {
                return _buildEmptyState();
              }

              return ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxListHeight),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: tasks.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final Task task = tasks[index];
                    return _buildTaskItem(task, task == currentTask);
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
