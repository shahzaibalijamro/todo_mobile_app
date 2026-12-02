import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/task_controller.dart';
import 'package:ticked/models/task_model.dart';

class CalendarController extends GetxController {
  final TaskController taskController = Get.find<TaskController>();

  static DateTime _normalizeDate(DateTime d) =>
      DateTime(d.year, d.month, d.day);

  static DateTime _computeWeekStart(DateTime d) {
    final monday = d.subtract(Duration(days: d.weekday - 1));
    return _normalizeDate(monday);
  }

  final Rx<DateTime> selectedDate = _normalizeDate(DateTime.now()).obs;
  final Rx<DateTime> weekStart = _computeWeekStart(DateTime.now()).obs;

  List<DateTime> get weekDays =>
      List.generate(7, (i) => weekStart.value.add(Duration(days: i)));

  List<Task> get tasksForSelectedDate {
    final selected = selectedDate.value;
    return taskController.taskList.where((task) {
      final d = task.day;
      return d.year == selected.year &&
          d.month == selected.month &&
          d.day == selected.day;
    }).toList();
  }

  List<Color> dotsForDay(DateTime day) {
    final seen = <Category>{};
    final colors = <Color>[];
    for (final task in taskController.taskList) {
      if (colors.length == 3) break;
      final d = task.day;
      if (d.year == day.year && d.month == day.month && d.day == day.day) {
        if (seen.add(task.category)) {
          colors.add(_categoryColor(task.category));
        }
      }
    }
    return colors;
  }

  Color _categoryColor(Category category) {
    switch (category) {
      case Category.health:
        return AppColors.healthIndicatorColor;
      case Category.work:
        return AppColors.workIndicatorColor;
      case Category.personal:
        return AppColors.personalIndicatorColor;
      case Category.learning:
        return AppColors.learningIndicatorColor;
    }
  }

  void selectDay(DateTime day) => selectedDate.value = day;

  void goToPreviousWeek() {
    weekStart.value = weekStart.value.subtract(const Duration(days: 7));
    selectedDate.value = selectedDate.value.subtract(const Duration(days: 7));
  }

  void goToNextWeek() {
    weekStart.value = weekStart.value.add(const Duration(days: 7));
    selectedDate.value = selectedDate.value.add(const Duration(days: 7));
  }

  String get monthYearLabel =>
      DateFormat('MMMM yyyy').format(selectedDate.value);

  String get selectedDayLabel =>
      DateFormat('EEEE, MMM d').format(selectedDate.value);
}
