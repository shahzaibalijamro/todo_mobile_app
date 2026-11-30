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
