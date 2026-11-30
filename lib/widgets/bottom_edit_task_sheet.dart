import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/task_controller.dart';
import 'package:ticked/models/task_model.dart';
import 'package:ticked/widgets/category_selector.dart';
import 'package:ticked/widgets/custom_toggle.dart';
import 'package:ticked/widgets/date_picker.dart';
import 'package:ticked/widgets/text_field.dart';
import 'package:ticked/widgets/time_picker.dart';

class EditTaskSheet extends StatefulWidget {
  const EditTaskSheet({super.key});

  @override
  State<EditTaskSheet> createState() => _EditTaskSheetState();
}

class _EditTaskSheetState extends State<EditTaskSheet> {
  final TaskController controller = Get.find<TaskController>();
  final taskNameController = TextEditingController();
  final notesController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  bool remindMe = true;

  Category selectedCategory = Category.work;

  @override
  void initState() {
    super.initState();
    final currentTask = controller.selectedTask!;
    taskNameController.text = currentTask.name;
    notesController.text = currentTask.notes ?? "";
    selectedDate = currentTask.day;
    selectedTime = TimeOfDay(
      hour: currentTask.day.hour,
      minute: currentTask.day.minute,
    );
    remindMe = currentTask.reminder;
    selectedCategory = currentTask.category;
  }

  @override
  void dispose() {
    taskNameController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
        padding: const EdgeInsets.fromLTRB(20, 8.5, 20, 6),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.dragHandleColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                margin: const EdgeInsets.only(bottom: 16),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Edit task",
                    style: GoogleFonts.figtree(
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                    ),
                  ),
                  InkWell(
                    onTap: Get.back,
                    child: const Icon(
                      Icons.close,
                      color: AppColors.lightNavyText,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                spacing: 4,
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Task name",
                    style: GoogleFonts.figtree(
                      color: AppColors.darkNavyText,
                      fontWeight: const FontWeight(600),
                      fontSize: 15,
                      height: 1.25,
                    ),
                  ),
                  CustomTextField(
                    controller: taskNameController,
                    hint: "What do you need to do?",
                    autoFocused: false,
                    minLines: 1,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Notes (optional)",
                    style: GoogleFonts.figtree(
                      color: AppColors.darkNavyText,
                      fontWeight: const FontWeight(600),
                      fontSize: 15,
                      height: 1.25,
                    ),
                  ),
                  CustomTextField(
                    controller: notesController,
                    hint: "Add a few details...",
                    autoFocused: false,
                    minLines: 3,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 8),
                ],
              ),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: TaskDatePicker(
                      onDateSelected: (date) {
                        selectedDate = date;
                      },
                      selectedDate: selectedDate,
                    ),
                  ),
                  Expanded(
                    child: TaskTimePicker(
                      onTimeSelected: (time) {
                        selectedTime = time;
                      },
                      selectedTime: selectedTime,
                    ),
                  ),
                  // TaskTimePicker(),
                ],
              ),
              CategorySelector(
                selectedCategory: selectedCategory,
                onTap: (selectedCategory) {
                  setState(() {
                    this.selectedCategory = selectedCategory;
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.notifications, color: AppColors.mutedText),
                  const SizedBox(width: 10),
                  Text(
                    "Remind me",
                    style: GoogleFonts.googleSansFlex(
                      fontSize: 14,
                      fontWeight: const FontWeight(500),
                      color: AppColors.darkNavyText,
                    ),
                  ),
                  const Spacer(),
                  CustomToggle(
                    value: remindMe,
                    onChanged: (value) {
                      setState(() {
                        remindMe = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () => controller.editTask(
                  name: taskNameController.text,
                  notes: notesController.text,
                  selectedDate: selectedDate,
                  selectedTime: selectedTime,
                  reminder: remindMe,
                  category: selectedCategory,
                ),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: AppColors.primaryPurple,
                  ),
                  width: double.infinity,
                  child: Row(
                    spacing: 5,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.add,
                        size: 25,
                        color: AppColors.whiteCards,
                      ),
                      Text(
                        "Create Task",
                        style: GoogleFonts.figtree(
                          fontSize: 16,
                          fontWeight: const FontWeight(600),
                          color: AppColors.whiteCards,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
