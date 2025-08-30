import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../services/local_storage_services.dart';
import 'login_screen_provider.dart';

class SplashScreenProvider with ChangeNotifier {
  LoginScreenProvider loginScreenProvider;

  SplashScreenProvider(this.loginScreenProvider);

  bool _isLoading = false;

  bool get isLoading => _isLoading;
  bool _isLogIn = false;

  bool get isLogIn => _isLogIn;

  Future<void> checkIsUserLogin() async {
    try {
      var userData = await HiveServices.getFromHive(boxName: "user");

      if (userData != null) {
        final response = await ApiServices.fetchFromApi(
          url: '${ApiServices.baseUrl}/users/verify',
          header: userData['token'],
        );

        final decodedApiData = jsonDecode(response.body);

        if (decodedApiData["success"] == true) {
          loginScreenProvider.setUserData(decodedApiData);
          await HiveServices.saveToHive(
            boxName: 'user',
            data: loginScreenProvider.userData,
          );
          _isLogIn = true;
          _isLoading = false;
          notifyListeners();
          debugPrint("\n\nfrom api, decoded data : $decodedApiData\n\n");
        } else {
          await HiveServices.removeFromHive(boxName: 'user');
          debugPrint("\nToken is Expired.\nLogin screen redirecting...\n");

          _isLogIn = false;
          _isLoading = false;
          notifyListeners();
        }
      } else {
        _isLogIn = false;
        _isLoading = false;
        notifyListeners();
      }
    } catch (error) {
      debugPrint(
          "\nError while checking is User login or not. Error : $error\n");
    }
  }
}
