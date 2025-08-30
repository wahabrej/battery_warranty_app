import 'dart:convert';

import 'package:bettery_warranty/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  // Save a string
  static Future<void> saveToken(
      {required String key, required String value}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  // Get a string
  static Future<String?> getToken({required String key}) async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString(key);
    return token;
  }

  static Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove("userToken");
  }
}

class HiveServices {
  static Future<void> saveToHive(
      {required String boxName, required dynamic data}) async {
    try {
      //       var box = await Hive.openBox('userBox'); // Open Hive box
      // await box.put('user_key', userModel.toJson()); // Store as Map
      await Hive.initFlutter();

      await Hive.openBox("userBox");
      var box = Hive.box("userBox");

      String jsonData = jsonEncode(data.toJson());

      await box.put("userData", jsonData);
    } catch (error) {
      debugPrint("Error while hive save : $error");
    }
  }

  static Future<dynamic> getFromHive({required String boxName}) async {
    try {
      await Hive.initFlutter();
      await Hive.openBox("userBox");
      var box = Hive.box("userBox");
      var data = await box.get("userData");
      String jsonString = data.toString().trim();

      if (jsonString.isNotEmpty) {
        var decodedData = json.decode(jsonString);
        if (decodedData is Map<String, dynamic>) {
          return decodedData;
        } else {
          debugPrint(
              "\n\nError while fetch hive data, decoded data is not Map\n\n");
          return null;
        }
      } else {
        return null;
      }
    } catch (error) {
      debugPrint("Error while hive save : $error");
      return null;
    }
  }

  static Future<void> removeFromHive({required String boxName}) async {
    try {
      await Hive.deleteBoxFromDisk('userBox');
      // final box = Hive.box("user");
      //
      // await box.delete("userData");
      // await box.deleteFromDisk();
    } catch (error) {
      debugPrint("Error while removing box : $error");
    }
  }
}
