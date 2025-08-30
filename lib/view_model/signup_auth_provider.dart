import 'dart:convert';

import 'package:bettery_warranty/services/api_services.dart';
import 'package:flutter/cupertino.dart';

class SignupAuthProvider with ChangeNotifier {
  bool _isAcceptTerms = false;

  bool get isAcceptTerms => _isAcceptTerms;

  void onAcceptTerms() {
    _isAcceptTerms = !_isAcceptTerms;
    notifyListeners();
    _checkCanRequestForSignUp();
  }

  String _email = "";

  String get email => _email;

  String _name = "";

  String _phone = "";

  String get phone => _phone;

  String get name => _name;

  // String _phone = "";
  //
  // String get phone => _phone;

  String _otp = "";

  String get otp => _otp;

  String _password = "";

  String get password => _password;

  void onCancel() {
    _email = "";
    _name = "";
    _phone = "";
    notifyListeners();
  }

  void clearallData() {
    _email = "";
    _name = "";
    _phone = "";
    _otp = "";
    _password = "";
    notifyListeners();
  }

  void setOtp(String otp) {
    _otp = otp;
    notifyListeners();
  }

  // void emailSet() {
  //   _email = email;
  //   notifyListeners();
  // }

  void setEmail(String email) {
    _email = email;
    notifyListeners();
    _checkCanRequestForSignUp();
  }

  void setName(String name) {
    _name = name;
    notifyListeners();
    _checkCanRequestForSignUp();
  }

  void setPhone(String phone) {
    _phone = phone;
    notifyListeners();
    _checkCanRequestForSignUp();
  }

  void setPassword(String password) {
    _password = password;
    notifyListeners();
  }

  // void setPhone(String phone) {
  //   _phone = phone;
  //   // _checkCanRequestForSignUp();
  // }

  bool _canRequestForSignUp = false;

  bool get canRequestForSignUp => _canRequestForSignUp;

  void _checkCanRequestForSignUp() {
    bool newCanSubmit = _email.isNotEmpty &&
        _name.isNotEmpty &&
        _phone.isNotEmpty &&
        _email.contains('@') &&
        _email.contains('.') &&
        _phone.length >= 7 &&
        _isAcceptTerms;
    if (_canRequestForSignUp != newCanSubmit) {
      _canRequestForSignUp = !_canRequestForSignUp;
      notifyListeners();
    }
  }

  bool _isSubmitButtonLoading = false;

  bool get isSubmitButtonLoading => _isSubmitButtonLoading;
  bool _isPostNameAndEmailForOtpSuccessful = false;

  bool get isPostNameAndEmailForOtpSuccessful =>
      _isPostNameAndEmailForOtpSuccessful;

  Future<void> postNameAndEmailForOtp() async {
    _isSubmitButtonLoading = true;
    _isPostNameAndEmailForOtpSuccessful = false;
    notifyListeners();

    try {
      var body = {
        "email": _email,
        "name": _name,
        "phone": _phone,
      };

      debugPrint("\n\nGiven email : $_email\nGiven name : $_name\n\n");

      var response = await ApiServices.postToApi(
          url: '${ApiServices.baseUrl}/users/signup/send-otp', body: body);

      var jsonResponse = jsonDecode(response.body);
      if (jsonResponse["success"] == true) {
        _isPostNameAndEmailForOtpSuccessful = true;
        //   notifyListeners();
      } else {
        _isPostNameAndEmailForOtpSuccessful = false;
        //  notifyListeners();
      }
      // debugPrint("\n\nResponse for otp : ${response.body}\n\n");
    } catch (error) {
      _isSubmitButtonLoading = false;
      _isPostNameAndEmailForOtpSuccessful = false;
      notifyListeners();
      debugPrint("Error : $error");
    }
    _isSubmitButtonLoading = false;
    notifyListeners();
  }

  bool _isOtpButtonLoading = false;

  bool get isOtpButtonLoading => _isOtpButtonLoading;
  bool _isPostOtpForVerificationSuccessful = false;

  bool get isPostOtpForVerificationSuccessful =>
      _isPostOtpForVerificationSuccessful;

  Future<void> postOtpForVerification() async {
    _isOtpButtonLoading = true;
    _isPostOtpForVerificationSuccessful = false;
    notifyListeners();

    try {
      // Body: { email, otp }
      var body = {
        "email": _email,
        "otp": _otp,
      };

      debugPrint("\n\nGiven email : $_email\nGiven name : $_name\n\n");

      var response = await ApiServices.postToApi(
          url: '${ApiServices.baseUrl}/users/signup/verify-otp', body: body);

      var jsonResponse = jsonDecode(response.body);
      if (jsonResponse["success"] == true) {
        _isPostOtpForVerificationSuccessful = true;
      } else {
        _isPostOtpForVerificationSuccessful = false;
      }
    } catch (error) {
      _isOtpButtonLoading = false;
      _isPostOtpForVerificationSuccessful = false;
      notifyListeners();
      debugPrint("Error : $error");
    }
    _isOtpButtonLoading = false;
    notifyListeners();
  }

  bool _signUpButtonLoading = false;

  bool get signUpButtonLoading => _signUpButtonLoading;
  bool _isPostEmailPasswordForSignUpSuccessful = false;

  bool get isPostEmailPasswordForSignUpSuccessful =>
      _isPostEmailPasswordForSignUpSuccessful;

  Future<void> postEmailPasswordForSignUp() async {
    _signUpButtonLoading = true;
    _isPostEmailPasswordForSignUpSuccessful = false;
    notifyListeners();

    try {
      //{ email, password }
      var body = {
        "email": _email,
        "password": _password,
      };

      debugPrint("\n\nGiven email : $_email\nGiven name : $_password\n\n");

      var response = await ApiServices.postToApi(
          url: '${ApiServices.baseUrl}/users/signup/register', body: body);

      var jsonResponse = jsonDecode(response.body);
      if (jsonResponse["success"] == true) {
        _isPostEmailPasswordForSignUpSuccessful = true;
      } else {
        _isPostEmailPasswordForSignUpSuccessful = false;
      }

      debugPrint("\n\nResponse for send otp : ${response.body}\n\n");
    } catch (error) {
      _signUpButtonLoading = false;
      _isPostEmailPasswordForSignUpSuccessful = false;
      notifyListeners();
      debugPrint("Error : $error");
    }
    _signUpButtonLoading = false;
    notifyListeners();
  }

  String? _emailError;

  String? get emailError => _emailError;

  void setEmailError(String? error) {
    _emailError = error;
    notifyListeners();
  }

  String? _numberError;

  String? get numberError => _numberError;

  void setNumError(String? error) {
    _numberError = error;
    notifyListeners();
  }

  bool _isHiddenPass = true;
  bool get isHidden => _isHiddenPass;
  void toggleVisibility() {
    _isHiddenPass = !_isHiddenPass;
    notifyListeners();
  }
}
