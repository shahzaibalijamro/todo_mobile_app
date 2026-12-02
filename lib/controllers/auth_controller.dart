import 'package:get/get.dart';
import 'package:ticked/constants/pref_keys.dart';
import 'package:ticked/constants/routes.dart';
import 'package:ticked/controllers/utils_controller.dart';
import 'package:ticked/models/user_model.dart';

class AuthController extends GetxController {
  final AppUtils utils = Get.find<AppUtils>();
  final RxnString errorMsg = RxnString();
  Rxn<User> user = Rxn<User>();
  RxBool rememberMe = false.obs;

  void checkUser() async {
    final String? userInMemory = utils.getStringFromPrefs(
      key: AppPrefKeys.user,
    );
    if (userInMemory != null) {
      user.value = User.fromJSON(userInMemory);
    }
  }

  void toggleRememberMe() => rememberMe.value = !rememberMe.value;

  void login({
    required String email,
    required String password,
  }) async {
    User? checkUser;
    final users = utils.getSavedUsersInMemory();
    for (final candidate in users) {
      if (candidate.email.toLowerCase() == email &&
          candidate.password == password) {
        checkUser = candidate;
        break;
      }
    }

    if (checkUser == null) {
      errorMsg.value = 'Email or password is incorrect';
      return;
    }

    if (rememberMe.value) {
      final userInString = checkUser.toJSON();
      await utils.storeStringInPrefs(
        key: AppPrefKeys.user,
        value: userInString,
      );
    }
    user.value = checkUser;
    Get.offAllNamed(AppRoutes.main);
  }

  void logOut() async {
    await utils.removeKeyFromPrefs(key: AppPrefKeys.user);
    Get.offAllNamed(AppRoutes.login);
    user.value = null;
  }

  Future<String?> updateProfile({
    required String name,
    required String email,
  }) async {
    final User? currentUser = user.value;
    if (currentUser == null) {
      return 'No active user found.';
    }

    final String trimmedName = name.trim();
    final String trimmedEmail = email.trim();
    final String oldEmail = currentUser.email;
    final bool hasEmailChanged =
        oldEmail.toLowerCase() != trimmedEmail.toLowerCase();

    final List<User> users = utils.getSavedUsersInMemory();
    if (hasEmailChanged) {
      final bool isDuplicate = users.any(
        (candidate) =>
            candidate.email.toLowerCase() == trimmedEmail.toLowerCase(),
      );
      if (isDuplicate) {
        return 'An account with this email already exists.';
      }
    }

    final User updatedUser = User(
      name: trimmedName,
      email: trimmedEmail,
      password: currentUser.password,
    );

    final int existingIndex = users.indexWhere(
      (candidate) => candidate.email.toLowerCase() == oldEmail.toLowerCase(),
    );
    if (existingIndex != -1) {
      users[existingIndex] = updatedUser;
    } else {
      users.add(updatedUser);
    }

    await utils.storeStringListInPrefs(
      key: AppPrefKeys.users,
      value: users.map((e) => e.toJSON()).toList(),
    );

    if (utils.getStringFromPrefs(key: AppPrefKeys.user) != null) {
      await utils.storeStringInPrefs(
        key: AppPrefKeys.user,
        value: updatedUser.toJSON(),
      );
    }

    if (oldEmail != trimmedEmail) {
      await _migrateUserPrefs(oldEmail: oldEmail, newEmail: trimmedEmail);
    }

    user.value = updatedUser;
    return null;
  }

  Future<void> _migrateUserPrefs({
    required String oldEmail,
    required String newEmail,
  }) async {
    final List<String> oldTasks = utils.getStringList(
      key: AppPrefKeys.userTasks(oldEmail),
    );
    if (oldTasks.isNotEmpty) {
      await utils.storeStringListInPrefs(
        key: AppPrefKeys.userTasks(newEmail),
        value: oldTasks,
      );
    }
    await utils.removeKeyFromPrefs(key: AppPrefKeys.userTasks(oldEmail));

    final bool? oldRemindersEnabled = utils.getBoolFromPrefs(
      key: AppPrefKeys.userRemindersEnabled(oldEmail),
    );
    if (oldRemindersEnabled != null) {
      await utils.storeBoolInPrefs(
        key: AppPrefKeys.userRemindersEnabled(newEmail),
        value: oldRemindersEnabled,
      );
      await utils.removeKeyFromPrefs(
        key: AppPrefKeys.userRemindersEnabled(oldEmail),
      );
    }

    final int? oldHour = utils.getIntFromPrefs(
      key: AppPrefKeys.userDefaultReminderHour(oldEmail),
    );
    if (oldHour != null) {
      await utils.storeIntInPrefs(
        key: AppPrefKeys.userDefaultReminderHour(newEmail),
        value: oldHour,
      );
      await utils.removeKeyFromPrefs(
        key: AppPrefKeys.userDefaultReminderHour(oldEmail),
      );
    }

    final int? oldMinute = utils.getIntFromPrefs(
      key: AppPrefKeys.userDefaultReminderMinute(oldEmail),
    );
    if (oldMinute != null) {
      await utils.storeIntInPrefs(
        key: AppPrefKeys.userDefaultReminderMinute(newEmail),
        value: oldMinute,
      );
      await utils.removeKeyFromPrefs(
        key: AppPrefKeys.userDefaultReminderMinute(oldEmail),
      );
    }
  }

  void signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    if (fullName.trim() == "" || password.trim() == "" || email.trim() == "") {
      errorMsg.value = 'Cannot have empty fields!';
      return;
    }
    final users = utils.getSavedUsersInMemory();
    User? user;
    for (final candidate in users) {
      if (candidate.email == email && candidate.password == password) {
        user = candidate;
        break;
      }
    }
    if (user != null) {
      errorMsg.value = 'User already exists!';
      return;
    } else {
      final newUser = User(name: fullName, email: email, password: password);
      users.add(newUser);
      utils.storeStringListInPrefs(
        key: AppPrefKeys.users,
        value: users
            .map(
              (e) => e.toJSON(),
            )
            .toList(),
      );
      utils.storeStringInPrefs(key: AppPrefKeys.user, value: newUser.toJSON());
      Get.offAllNamed(AppRoutes.login);
    }
  }

  void goToSignUp() {
    errorMsg.value = null;
    Get.toNamed(AppRoutes.register);
  }

  void goToForgotPass() {
    errorMsg.value = null;
    Get.toNamed(AppRoutes.forgotPass);
  }

  void goToLogin() {
    errorMsg.value = null;
    Get.back();
  }
}
