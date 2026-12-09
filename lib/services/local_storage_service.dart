import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {

  Future<void> saveData(String name) async {
    final prefs = await SharedPreferences.getInstance();

    log("Kaydedilen isim: $name");

    await prefs.setString("ls_username", name);
  }

  Future<String> getData() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("ls_username") ?? "";
  }

  Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("ls_username");
  }
}