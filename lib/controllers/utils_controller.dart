import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ticked/constants/pref_keys.dart';
import 'package:ticked/models/user_model.dart';

class AppUtils extends GetxController {
  SharedPreferences? prefs;

  Future<void> initPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  String? getStringFromPrefs({required String key}) {
    return prefs!.getString(key);
  }

  int? getIntFromPrefs({required String key}) {
    return prefs!.getInt(key);
  }

  bool? getBoolFromPrefs({required String key}) {
    return prefs!.getBool(key);
  }

  Future<bool> storeBoolInPrefs({
    required String key,
    required bool value,
  }) async {
    return (await prefs!.setBool(key, value));
  }

  Future<bool> storeStringInPrefs({
    required String key,
    required String value,
  }) async {
    return await prefs!.setString(key, value);
  }

  Future<bool> storeStringListInPrefs({
    required String key,
    required List<String> value,
  }) async {
    return await prefs!.setStringList(key, value);
  }

  Future<bool> storeIntInPrefs({
    required String key,
    required int value,
  }) async {
    return (await prefs!.setInt(key, value));
  }

  Future<bool> removeKeyFromPrefs({required String key}) async {
    return await prefs!.remove(key);
  }

  Future<bool> clearPrefs() async {
    return await prefs!.clear();
  }

  List<User> getSavedUsersInMemory() {
    final List<String> usersInMemory = getStringList(key: AppPrefKeys.users);
    print(usersInMemory);
    return usersInMemory.map((i) => User.fromJSON(i)).toList();
  }

  List<String> getStringList({required String key}) {
    return prefs!.getStringList(key) ?? [];
  }
}
