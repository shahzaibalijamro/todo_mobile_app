import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/constants/vectors.dart';
import 'package:ticked/controllers/task_controller.dart';

class ProgressSection extends StatelessWidget {
  ProgressSection({super.key});
  final TaskController controller = Get.find<TaskController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today",
          style: GoogleFonts.figtree(
            fontWeight: FontWeight.w800,
            fontSize: 28,
            color: AppColors.darkNavyText,
            height: 1.25,
          ),
        ),
        Obx(
          () {
            final totalTasks = controller.totalTasks;
            final completedTasks = controller.completedTasks;
            return Text(
              "$totalTasks tasks · $completedTasks completed",
              style: GoogleFonts.figtree(
                fontWeight: FontWeight.w500,
                color: AppColors.mutedText,
                fontSize: 16,
                height: 1.25,
              ),
            );
          },
        ),
        Container(
          margin: const EdgeInsets.only(top: 12.5),
          padding: const EdgeInsets.only(
            top: 14.5,
            bottom: 14.5,
            left: 16,
            right: 13,
          ),
          decoration: const BoxDecoration(
            color: AppColors.paleLavender,
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Daily progress",
                      style: GoogleFonts.figtree(
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        color: AppColors.darkNavyText,
                        height: 1.35,
                      ),
                    ),
                    Obx(
                      () {
                        final totalTasks = controller.totalTasks;
                        final completedTasks = controller.completedTasks;
                        return Text(
                          "$completedTasks of $totalTasks tasks done",
                          style: GoogleFonts.figtree(
                            fontWeight: FontWeight.w500,
                            color: AppColors.mutedText,
                            fontSize: 16,
                            height: 1.25,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    Obx(
                      () => LinearProgressIndicator(
                        borderRadius: BorderRadius.circular(12),
                        value: controller.progress,
                        minHeight: 14,
                        color: AppColors.primaryPurple,
                        backgroundColor: AppColors.secondaryBackgroundColor,
                      ),
                    ),

                    // progress
                  ],
                ),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  const CircleAvatar(
                    backgroundColor: AppColors.secondaryBackgroundColor,
                    // backgroundImage: AssetImage("assets/images/image.png"),
                    radius: 27,
                    child: Icon(
                      Icons.check,
                      size: 40,
                      color: AppColors.primaryPurple,
                    ),
                  ),
                  Positioned(
                    top: -8,
                    left: -15,
                    child: Transform.rotate(
                      angle: -0.15,
                      child: Center(
                        child: Image.asset(
                          AppVectors.twoPills,
                          height: 20,
                          width: 25,
                          color: AppColors.primaryPurple,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
