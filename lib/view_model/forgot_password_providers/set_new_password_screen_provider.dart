import 'dart:convert';

import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:flutter/material.dart';

class SetNewPasswordScreenProvider with ChangeNotifier {
  String _newPassword = '';
  String _confirmNewPassword = '';
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  String get newPassword => _newPassword;

  String get confirmNewPassword => _confirmNewPassword;

  bool get isPasswordVisible => _isPasswordVisible;

  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;

  void setPassword(String value) {
    _newPassword = value;
    notifyListeners();
  }

  void setConfirmPassword(String value) {
    _confirmNewPassword = value;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  bool get passwordsMatch => _newPassword == _confirmNewPassword;

  bool _isSuccessfullyResetPassword = false;

  bool get isSuccessfullyResetPassword => _isSuccessfullyResetPassword;
  bool _isResetButtonLoading = false;

  bool get isResetButtonLoading => _isResetButtonLoading;

  Future<void> onPasswordReset(String email) async {
    _isSuccessfullyResetPassword = false;
    _isResetButtonLoading = true;
    notifyListeners();

    try {
      //Body: { email, password }
      var body = {
        "email": email,
        "password": _confirmNewPassword,
      };
      final response = await ApiServices.postToApi(
          url: '${ApiServices.baseUrl}/users/forgot-password/reset',
          body: body);
      var decodedJsonData = jsonDecode(response.body);
      if (decodedJsonData["success"] == true) {
        _isSuccessfullyResetPassword = true;
      } else {
        _isSuccessfullyResetPassword = false;
        Utils.showToast(
            message: decodedJsonData["error"], backgroundColor: Colors.red);
      }
    } catch (error) {
      _isSuccessfullyResetPassword = false;
      _isResetButtonLoading = false;
      notifyListeners();
      debugPrint("Error : $error");
    }
    _isResetButtonLoading = false;
    notifyListeners();
  }
}
