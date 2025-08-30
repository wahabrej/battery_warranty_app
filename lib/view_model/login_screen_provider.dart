import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/services/local_storage_services.dart';
import 'package:flutter/material.dart';
import '../model/user_model.dart';

class LoginScreenProvider with ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool _isSuccessful = false;

  bool get isSuccessful => _isSuccessful;

  final ValueNotifier<bool> canSubmit = ValueNotifier(false);

  String _email = "";

  String _password = "";

  void _checkSubmit() {
    final newCanSubmit = _email.isNotEmpty &&
        _password.isNotEmpty &&
        _email.contains('@') &&
        _password.length >= 6;

    debugPrint("\n Email : $_email\n password : $_password\n");

    if (newCanSubmit != canSubmit.value) {
      canSubmit.value = newCanSubmit;
      notifyListeners();
    }
  }

  bool _isObscureText = true;

  bool get isObscureText => _isObscureText;

  void onObscureButtonPressed() {
    _isObscureText = !_isObscureText;
    notifyListeners();
  }

  String? _emailError;

  String? get emailError => _emailError;

  void setEmailError(String? error) {
    _emailError = error;
    notifyListeners();
  }

  void onTextChanged(String eml, String pass) {
    _email = eml;
    _password = pass;
    _checkSubmit();
  }

  UserModel? _userData;

  UserModel? get userData => _userData;

  void setUserData(var userData) {
    // final decodedData = jsonDecode(userData);
    _userData = UserModel.fromJson(userData);
    notifyListeners();
  }

  void updateUserData(
      String? name, String? phone, String? address, var image) async {
    _userData!.user!.name = name;
    _userData!.user!.phone = phone;
    _userData!.user!.address = address;
    _userData!.user!.image = image;
    notifyListeners();
    await HiveServices.saveToHive(boxName: 'user', data: _userData);
  }

  Future<void> loginUser(final String email, final String password) async {
    _isLoading = true;
    _isSuccessful = false;
    notifyListeners();

    // Body: { email, password }
    var body = {"email": email, "password": password};

    try {
      final response = await ApiServices.postToApi(
          url: '${ApiServices.baseUrl}/users/login', body: body);

      var jsonResponse = jsonDecode(response.body);

      debugPrint("\n\nLogin response : ${jsonResponse}\n\n");

      // final jsonResponse = {
      //   "success" : true,
      //   "token" : "abcd",
      //   "user":{
      //     "id": 1,
      //     "name": "Shakin",
      //     "email": "nahidulislamshakin926@gmail.com",
      //     "password": "123456",
      //     "address":"abcd",
      //     "role":"abcd",
      //     "googleLogin": false,
      //     "image": "no image",
      //   }
      //
      // };
      if (jsonResponse["success"] == true &&
          jsonResponse["user"]["role"] == "USER") {
        _isSuccessful = true;
        _userData = UserModel.fromJson(jsonResponse);

        // if (jsonResponse["user"]["fcmToken"] == null) {
        //   debugPrint(
        //       "\nUser Fcm token is null. Calling updateUserFcmToken() method...\n");
        await updateUserFcmToken();

        // } else {
        //   debugPrint(
        //       "\nFcm token is not null, fcm token = ${_userData?.user?.fcmToken}\n");
        await HiveServices.saveToHive(boxName: "user", data: _userData);

        //   debugPrint("\n\nUser token : ${userData!.token}\n\n");
        // }
      } else {
        _isSuccessful = false;
      }
    } catch (error) {
      _isSuccessful = false;
      _isLoading = false;
      notifyListeners();
      debugPrint("Error :$error");
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateUserFcmToken() async {
    try {
      String? fcmToken =
          await SharedPreferencesService.getToken(key: "fcmToken");
      debugPrint("\nFcm token is $fcmToken\n");
      if (fcmToken != null && fcmToken.isNotEmpty) {
        // Define the URI
        var uri = Uri.parse('${ApiServices.baseUrl}/users/edit-profile');

        // Create a MultipartRequest
        var request = http.MultipartRequest('PATCH', uri);

        // Add headers
        request.headers['Authorization'] = _userData?.token ?? "";
        // Create a MultipartRequest

        // Add text fields
        request.fields['fcmToken'] = fcmToken;
        // Send the request
        var streamedResponse = await request.send();

        // Get the response
        var response = await http.Response.fromStream(streamedResponse);
        var decodedData = jsonDecode(response.body);

        debugPrint("\nRaw json data after FCM Token patch : $decodedData\n\n");
        if (decodedData["success"] == true) {
          //  _userData = UserModel.fromJson(decodedData);
          _userData?.user?.fcmToken = fcmToken;
          await HiveServices.saveToHive(boxName: "user", data: _userData);

          debugPrint("\n\nUser token : ${userData!.token}\n\n");
        }
      }
    } catch (error) {
      debugPrint("\nError while updating user's fcm token : $error\n");
    }
    notifyListeners();
  }
}
