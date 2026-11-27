import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/models/task_model.dart';
import 'package:ticked/utils/date_time_utils.dart';
import 'package:ticked/widgets/category_pill.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.currentTask,
    required this.currentIndex,
    required this.toggleTaskStatus,
    required this.openModalSheet,
  });
  final void Function(int index) toggleTaskStatus;
  final void Function({bool forEdit, int? index}) openModalSheet;
  final Task currentTask;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.whiteCards,
      ),
      padding: const EdgeInsetsGeometry.all(15),
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 15,
        children: [
          Obx(
            () => Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: currentTask.isCompleted
                    ? AppColors.primaryPurple
                    : Colors.transparent,
                border: BoxBorder.all(
                  width: currentTask.isCompleted ? 0 : 1,
                  color: AppColors.mutedText,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
              child: IconButton(
                iconSize: 20,
                onPressed: () => toggleTaskStatus(currentIndex),
                icon: Icon(
                  Icons.check,
                  color: currentTask.isCompleted
                      ? Colors.white
                      : Colors.transparent,
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Obx(
                  () => Text(
                    currentTask.name,
                    style: GoogleFonts.googleSansFlex(
                      fontSize: 16,
                      fontWeight: const FontWeight(600),
                      color: currentTask.isCompleted
                          ? AppColors.mutedText
                          : AppColors.darkNavyText,

                      decoration: currentTask.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      size: 16,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      formatDateTimeIntoTime(currentTask.day),
                      style: GoogleFonts.googleSansFlex(
                        color: AppColors.mutedText,
                      ),
                    ),
                    const SizedBox(width: 18),
                    categoryPill(currentTask.category),
                  ],
                ),
              ],
            ),
          ),
          // TextButton(
          //   onPressed: () {},
          //   style: TextButton.styleFrom(
          //     padding: EdgeInsets.symmetric(horizontal: 0),

          //   ),
          //   child: Icon(
          //     Icons.more_vert,
          //     color: AppColors.mutedText,
          //     // size: 25,
          //     fontWeight: FontWeight(500),
          //   ),
          // ),
          InkWell(
            onTap: () => openModalSheet(
              forEdit: true,
              index: currentIndex,
            ),
            child: const Icon(
              Icons.more_vert,
              color: AppColors.mutedText,
              size: 25,
              fontWeight: FontWeight(500),
            ),
          ),
        ],
      ),
    );
  }
}
