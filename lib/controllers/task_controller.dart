import 'package:flutter/material.dart' show TimeOfDay;
import 'package:get/get.dart';
import 'package:ticked/constants/pref_keys.dart';
import 'package:ticked/controllers/auth_controller.dart';
import 'package:ticked/controllers/utils_controller.dart';
import 'package:ticked/models/task_model.dart';
import 'package:ticked/widgets/bottom_add_task_sheet.dart';
import 'package:ticked/widgets/bottom_edit_task_sheet.dart';

class TaskController extends GetxController {
  final AppUtils utils = Get.find<AppUtils>();
  final AuthController authController = Get.find<AuthController>();
  RxList<Task> taskList = <Task>[].obs;
  RxBool isLoading = true.obs;
  RxnInt selectedTaskIndex = RxnInt();

  Task? get selectedTask =>
      selectedTaskIndex.value != null ? taskList[selectedTaskIndex.value!] : null;

  int get totalTasks => taskList.length;

  int get completedTasks =>
      taskList.where((element) => element.isCompleted).length;

  double get progress => totalTasks == 0 ? 0 : completedTasks / totalTasks;

  @override
  void onInit() {
    super.onInit();
    getTasksSavedInMemory();
  }

  void updateTasksInMemory() async {
    await utils.storeStringListInPrefs(
      key: AppPrefKeys.userTasks(authController.user.value!.email),
      value: taskList.map((e) {
        return e.toJSON();
      }).toList(),
    );
  }

  void getTasksSavedInMemory() {
    final List<String> tasksInMemory = utils.getStringList(
      key: AppPrefKeys.userTasks(authController.user.value!.email),
    );
    final List<Task> tasks = tasksInMemory
        .map((e) => Task.fromJSON(e))
        .toList();
    taskList.value = tasks;
  }

  DateTime _combineDateAndTime(DateTime date, TimeOfDay time) {
    return DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
  }

  void addNewTask({
    required String name,
    required String notes,
    required DateTime selectedDate,
    required TimeOfDay selectedTime,
    required bool reminder,
    required Category category,
  }) {
    if (name.trim().isEmpty) {
      return;
    }

    taskList.add(
      Task(
        name: name,
        notes: notes,
        day: _combineDateAndTime(selectedDate, selectedTime),
        reminder: reminder,
        category: category,
      ),
    );
    updateTasksInMemory();
    Get.back();
  }

  void editTask({
    required String name,
    required String notes,
    required DateTime selectedDate,
    required TimeOfDay selectedTime,
    required bool reminder,
    required Category category,
  }) {
    final int? index = selectedTaskIndex.value;
    if (name.trim().isEmpty || index == null) {
      return;
    }

    taskList[index] = Task(
      name: name,
      notes: notes,
      day: _combineDateAndTime(selectedDate, selectedTime),
      reminder: reminder,
      category: category,
      isCompleted: taskList[index].isCompleted,
    );
    updateTasksInMemory();
    Get.back();
  }

  void toggleTaskStatus(int index) {
    taskList[index].isCompleted = !taskList[index].isCompleted;
    taskList.refresh();
    updateTasksInMemory();
  }

  void openModalSheet({bool forEdit = false, int? index}) {
    if (forEdit) {
      selectedTaskIndex.value = index;
    }
    Get.bottomSheet(
      forEdit ? const EditTaskSheet() : const AddTaskSheet(),
      isScrollControlled: true,
      ignoreSafeArea: false,
      isDismissible: false,
    );
  }
}
