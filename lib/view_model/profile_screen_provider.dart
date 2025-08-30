import 'dart:async';
import 'dart:convert';
import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/services/local_storage_services.dart';
import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:flutter/material.dart';
import 'login_screen_provider.dart';

import 'package:http/http.dart' as http;

class ProfileScreenProvider with ChangeNotifier {
  ProfileScreenProvider(this.loginScreenProvider);
  bool isLogOutSuccessful = false;

  LoginScreenProvider loginScreenProvider;

  Future<void> logOut() async {
    await HiveServices.removeFromHive(boxName: "currentUser");
  }

  String _deleteAccountEmail = "";
  String _deleteAccountPassword = "";

  void onTextChanged(String eml, String pass) {
    _deleteAccountEmail = eml;
    _deleteAccountPassword = pass;
    _checkSubmit();
  }

  final ValueNotifier<bool> _canSubmit = ValueNotifier(false);
  ValueNotifier<bool> get canSubmit => _canSubmit;
  void _checkSubmit() {
    final newCanSubmit = _deleteAccountPassword.length >= 6 &&
        _deleteAccountEmail == loginScreenProvider.userData?.user?.email;

    debugPrint(
        "\n Email : $_deleteAccountEmail\n password : $_deleteAccountPassword\n");

    if (newCanSubmit != _canSubmit.value) {
      _canSubmit.value = newCanSubmit;
      notifyListeners();
    }
  }

  double _deleteProgress = 0.0;
  double get deleteProgress => _deleteProgress;
  Timer? _timer;
  static const int holdDuration = 1500;

  void startProgress(BuildContext context) {
    _timer?.cancel();
    _deleteProgress = 0.0;
    notifyListeners();

    int interval = 1; // 50ms intervals
    int totalSteps =
        holdDuration ~/ interval; // Steps needed to complete progress

    _timer = Timer.periodic(Duration(milliseconds: interval), (timer) {
      _deleteProgress += 1 / totalSteps;
      notifyListeners();

      if (_deleteProgress >= 1.0) {
        _timer?.cancel();
        confirmDelete(context);
      }
    });
  }

  void cancelProgress() {
    _timer?.cancel();
    _deleteProgress = 0.0;
    notifyListeners();
  }

  Future<void> confirmDelete(BuildContext context) async {
    await userDelete();
    // await Future.delayed(
    //   Duration(seconds: 3),
    // );
    if (!isDeletingLoading && isDeletedSuccessfully) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/${RouteName.splashScreen}',
        (Route<dynamic> route) => false,
      );
    }
    else {
      Utils.showToast(
        message: "Échec de la suppression du compte !",
        backgroundColor: Colors.red,
      );
    }
    _deleteProgress = 0.0;
    notifyListeners();
  }

  bool _isDeletingLoading = false;
  bool get isDeletingLoading => _isDeletingLoading;
  bool _isDeletedSuccessfully = false;
  bool get isDeletedSuccessfully => _isDeletedSuccessfully;

  Future<void> userDelete() async {
    _isDeletingLoading = true;
    _isDeletedSuccessfully = false;
    notifyListeners();

    try {
      final url = Uri.parse('${ApiServices.baseUrl}/users/delete-account');

      var headers = {
        "Authorization": loginScreenProvider.userData?.token ?? "",
        "Content-Type": "application/json",
      };

      var body = jsonEncode({
        "email": _deleteAccountEmail,
        "password": _deleteAccountPassword,
      });

      final response = await http.delete(url, headers: headers, body: body);
      final decodedResponse = jsonDecode(response.body);
      if (decodedResponse["success"] == true) {
        final decodedResponse = jsonDecode(response.body);
        debugPrint(
            "\nUser deleted successfully, response : $decodedResponse\n");
        _isDeletedSuccessfully = true;
      } else {
        debugPrint("Delete failed: ${response.statusCode} - ${response.body}");
        _isDeletedSuccessfully = false;
      }
    } catch (err) {
      _isDeletedSuccessfully = false;
      debugPrint("Error in userDelete(): $err");
    }

    _isDeletingLoading = false;
    notifyListeners();
  }

}
