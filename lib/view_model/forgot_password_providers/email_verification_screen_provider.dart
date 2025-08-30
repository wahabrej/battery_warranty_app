import 'dart:convert';

import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EmailVerificationScreenProvider with ChangeNotifier {
  String _email = '';

  String get email => _email;

  String _otp = "";

  String get otp => _otp;

  bool _isOtpScreen = false;

  bool get isOtpScreen => _isOtpScreen;

  void setEmail(String email) {
    _email = email;
    notifyListeners();
  }

  void setOtp(String otp) {
    _otp = otp;
    notifyListeners();
  }

  void setScreen(bool isOtp) {
    _isOtpScreen = isOtp;
    notifyListeners();
  }

//sending email to api for getting OTP
  bool _isSuccessfullyEmailSubmitted = false;

  bool get isSuccessfullyEmailSubmitted => _isSuccessfullyEmailSubmitted;
  bool _isEmailSubmitButtonLoading = false;

  bool get isEmailSubmitButtonLoading => _isEmailSubmitButtonLoading;

  Future<void> onEmailSubmitPressed() async {
    _isSuccessfullyEmailSubmitted = false;
    _isEmailSubmitButtonLoading = true;
    notifyListeners();
    try {
      final body = {
        "email": _email,
      };
      final response = await ApiServices.postToApi(
          url: '${ApiServices.baseUrl}/users/forgot-password/send-otp',
          body: body);

      var decodedJsonBody = jsonDecode(response.body);
      if (decodedJsonBody["success"] == true) {
        _isSuccessfullyEmailSubmitted = true;
        setScreen(true);
      } else {
        _isEmailSubmitButtonLoading = false;
        Utils.showToast(
            message: decodedJsonBody["error"], backgroundColor: Colors.red);
        setScreen(false);
      }
    } catch (error) {
      _isEmailSubmitButtonLoading = false;
      _isEmailSubmitButtonLoading = false;
      setScreen(false);
      notifyListeners();
      debugPrint("\nerror : ${error}\n");
    }
    _isEmailSubmitButtonLoading = false;
    notifyListeners();
  }

//sending OTP to api for email verification
  bool _isSuccessfullyOTPSubmitted = false;

  bool get isSuccessfullyOTPSubmitted => _isSuccessfullyOTPSubmitted;
  bool _isOtpSubmitButtonLoading = false;

  bool get isOtpSubmitButtonLoading => _isOtpSubmitButtonLoading;

  Future<void> onOtpSubmit() async {
    _isSuccessfullyOTPSubmitted = false;
    _isOtpSubmitButtonLoading = true;
    notifyListeners();

    try {
//Body: { email, otp }
      var body = {"email": _email, "otp": _otp};

      final response = await ApiServices.postToApi(
          url: '${ApiServices.baseUrl}/users/forgot-password/verify-otp',
          body: body);
      var decodedJsonData = jsonDecode(response.body);

      if (decodedJsonData["success"] == true) {
        _isSuccessfullyOTPSubmitted = true;
      } else {
        _isSuccessfullyOTPSubmitted = false;
        Utils.showToast(
            message: decodedJsonData["error"], backgroundColor: Colors.red);
      }
    } catch (error) {
      Utils.showToast(message: "Failed!", backgroundColor: Colors.red);
      _isSuccessfullyOTPSubmitted = false;
      _isOtpSubmitButtonLoading = false;
      notifyListeners();
      debugPrint("error : $error");
    }
    _isOtpSubmitButtonLoading = false;
    notifyListeners();
  }
}
