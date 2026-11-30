import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/task_controller.dart';
import 'package:ticked/widgets/tasks_section.dart';
import 'package:ticked/widgets/app_bar.dart';
import 'package:ticked/widgets/progress_section.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final TaskController controller = Get.find<TaskController>();

  @override
  Widget build(BuildContext context) {
    // if (controller.isLoading.value) {
    //   return const Scaffold(
    //     backgroundColor: AppColors.backgroundColor,
    //     body: Center(child: CircularProgressIndicator()),
    //   );
    // }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: 13,
            ),
            const MyAppBar(),
            const SizedBox(
              height: 18,
            ),
            ProgressSection(),
            const SizedBox(
              height: 18,
            ),
            Expanded(child: TasksSection()),
          ],
        ),
      ),
    );
  }
}
