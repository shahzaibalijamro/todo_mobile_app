import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/constants/pref_keys.dart';
import 'package:ticked/controllers/auth_controller.dart';
import 'package:ticked/controllers/utils_controller.dart';
import 'package:ticked/models/user_model.dart';
import 'package:ticked/utils/date_time_utils.dart';
import 'package:ticked/widgets/edit_profile_field_sheet.dart';

class ProfileController extends GetxController {
  static const TimeOfDay initialDefaultReminderTime = TimeOfDay(
    hour: 9,
    minute: 0,
  );

  final AuthController authController = Get.find<AuthController>();
  final AppUtils utils = Get.find<AppUtils>();

  final RxBool isRemindersEnabled = true.obs;
  final Rx<TimeOfDay> defaultReminderTime = initialDefaultReminderTime.obs;

  Worker? _userWorker;

  String get userName => authController.user.value?.name ?? 'Guest';

  String get userEmail => authController.user.value?.email ?? 'Not signed in';

  String get formattedReminderTime {
    final TimeOfDay time = defaultReminderTime.value;
    return formatDateTimeIntoTime(
      DateTime(2000, 1, 1, time.hour, time.minute),
    );
  }

  @override
  void onInit() {
    super.onInit();
    loadPreferences();
    _userWorker = ever<User?>(
      authController.user,
      (_) => loadPreferences(),
    );
  }

  void loadPreferences() {
    final String? email = authController.user.value?.email;
    if (email == null || email.isEmpty) {
      isRemindersEnabled.value = true;
      defaultReminderTime.value = initialDefaultReminderTime;
      return;
    }

    final bool? savedRemindersEnabled = utils.getBoolFromPrefs(
      key: AppPrefKeys.userRemindersEnabled(email),
    );
    final int? savedHour = utils.getIntFromPrefs(
      key: AppPrefKeys.userDefaultReminderHour(email),
    );
    final int? savedMinute = utils.getIntFromPrefs(
      key: AppPrefKeys.userDefaultReminderMinute(email),
    );

    isRemindersEnabled.value = savedRemindersEnabled ?? true;
    if (savedHour != null && savedMinute != null) {
      defaultReminderTime.value = TimeOfDay(
        hour: savedHour,
        minute: savedMinute,
      );
    } else {
      defaultReminderTime.value = initialDefaultReminderTime;
    }
  }

  void toggleReminders({required bool isEnabled}) async {
    isRemindersEnabled.value = isEnabled;
    final String? email = authController.user.value?.email;
    if (email == null || email.isEmpty) return;

    await utils.storeBoolInPrefs(
      key: AppPrefKeys.userRemindersEnabled(email),
      value: isEnabled,
    );
  }

  void pickDefaultReminderTime({required BuildContext context}) async {
    if (!isRemindersEnabled.value) return;

    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: defaultReminderTime.value,
    );

    if (pickedTime == null) return;

    defaultReminderTime.value = pickedTime;
    final String? email = authController.user.value?.email;
    if (email == null || email.isEmpty) return;

    await utils.storeIntInPrefs(
      key: AppPrefKeys.userDefaultReminderHour(email),
      value: pickedTime.hour,
    );
    await utils.storeIntInPrefs(
      key: AppPrefKeys.userDefaultReminderMinute(email),
      value: pickedTime.minute,
    );

    _showSnackbar(message: 'Default reminder time updated');
  }

  void openEditNameSheet() {
    Get.bottomSheet(
      EditProfileFieldSheet(
        title: 'Edit name',
        label: 'Full name',
        hint: 'Enter your name',
        initialValue: authController.user.value?.name ?? '',
        prefixIcon: Icons.person_outline,
        onSave: (value) => updateName(name: value),
      ),
      isScrollControlled: true,
      ignoreSafeArea: false,
    );
  }

  void openEditEmailSheet() {
    Get.bottomSheet(
      EditProfileFieldSheet(
        title: 'Edit email',
        label: 'Email address',
        hint: 'Enter your email',
        initialValue: authController.user.value?.email ?? '',
        prefixIcon: Icons.email_outlined,
        onSave: (value) => updateEmail(email: value),
      ),
      isScrollControlled: true,
      ignoreSafeArea: false,
    );
  }

  Future<bool> updateName({required String name}) async {
    final String trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      _showSnackbar(message: 'Name cannot be empty', isError: true);
      return false;
    }

    final String? error = await authController.updateProfile(
      name: trimmedName,
      email: userEmail,
    );
    if (error != null) {
      _showSnackbar(message: error, isError: true);
      return false;
    }

    Get.back();
    _showSnackbar(message: 'Name updated');
    return true;
  }

  Future<bool> updateEmail({required String email}) async {
    final String trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty) {
      _showSnackbar(message: 'Email cannot be empty', isError: true);
      return false;
    }
    if (!GetUtils.isEmail(trimmedEmail)) {
      _showSnackbar(
        message: 'Please enter a valid email address',
        isError: true,
      );
      return false;
    }

    final String? error = await authController.updateProfile(
      name: userName,
      email: trimmedEmail,
    );
    if (error != null) {
      _showSnackbar(message: error, isError: true);
      return false;
    }

    Get.back();
    _showSnackbar(message: 'Email updated');
    return true;
  }

  void confirmLogOut() {
    Get.dialog(
      Dialog(
        backgroundColor: AppColors.whiteCards,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: AppColors.errorBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: AppColors.logoutRed,
                  size: 28,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Log out?',
                textAlign: TextAlign.center,
                style: GoogleFonts.figtree(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkNavyText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to log out of your account?',
                textAlign: TextAlign.center,
                style: GoogleFonts.figtree(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.mutedText,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: Get.back,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        decoration: BoxDecoration(
                          color: AppColors.paleLavender,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.figtree(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPurple,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Get.back();
                        authController.logOut();
                      },
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        decoration: BoxDecoration(
                          color: AppColors.logoutRed,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Text(
                            'Log out',
                            style: GoogleFonts.figtree(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.whiteCards,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  void _showSnackbar({required String message, bool isError = false}) {
    Get.rawSnackbar(
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      backgroundColor: isError ? AppColors.errorBg : AppColors.primaryPurple,
      borderRadius: 12,
      messageText: Text(
        message,
        style: GoogleFonts.figtree(
          color: isError ? AppColors.errorText : AppColors.whiteCards,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      barBlur: 50,
      margin: const EdgeInsets.all(12),
    );
  }

  @override
  void onClose() {
    _userWorker?.dispose();
    super.onClose();
  }
}
