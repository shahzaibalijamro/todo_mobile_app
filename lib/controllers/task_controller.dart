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

  void addNewTask(Task newTask) {
    taskList.add(newTask);
    updateTasksInMemory();
  }

  void editTask(Task newTask, int index) {
    taskList[index] = newTask;
    updateTasksInMemory();
  }

  void toggleTaskStatus(int index) {
    taskList[index].isCompleted = !taskList[index].isCompleted;
    taskList.refresh();
    updateTasksInMemory();
  }

  void openModalSheet({bool forEdit = false, int? index}) {
    Get.bottomSheet(
      forEdit
          ? EditTaskSheet(
              onEditTask: editTask,
              currentTask: taskList[index!],
              index: index,
            )
          : AddTaskSheet(onCreateTask: addNewTask),
      isScrollControlled: true,
      ignoreSafeArea: false,
      isDismissible: false,
    );
  }
}
