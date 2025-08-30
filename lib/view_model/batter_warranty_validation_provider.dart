import 'dart:convert';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import '../model/registered_battery_model.dart';
import 'home_screen_provider.dart';

class BatteryWarrantyValidationProvider with ChangeNotifier {
  LoginScreenProvider loginScreenProvider;
  HomeScreenProvider homeScreenProvider;

  BatteryWarrantyValidationProvider(
      this.loginScreenProvider, this.homeScreenProvider);

  bool _isAcceptTerms = false;

  bool get isAcceptTerms => _isAcceptTerms;

  void onAcceptTerms() {
    _isAcceptTerms = !_isAcceptTerms;
    notifyListeners();
    _checkSubmit();
  }

  final ValueNotifier<bool> canSubmit = ValueNotifier(false);

  final SingleSelectController<String?> dropdownController =
      SingleSelectController<String?>(null);

  final List<Map<String, dynamic>> _batteryList = [
    {"name": "test battery", "serialNumber": "151619586t"},
  ];

  List<Map<String, dynamic>> get batteryList => _batteryList;
  Batteries? _selectedBattery;

  Batteries? get selectedBattery => _selectedBattery;

  void onSelectDropDown(final value) {
    _selectedBattery = homeScreenProvider.approvedBatteryList!.firstWhere(
      (item) => item.serialNumber == value,
      orElse: () => Batteries(), // Fallback to an empty map
    );

    debugPrint("\n$_selectedBattery\n");

    _checkSubmit();
    notifyListeners();
  }

  void onAlreadySelectedBattery(final battery) {
    _selectedBattery = battery;
    _checkSubmit();
    // notifyListeners();
  }

  bool _isButtonLoading = false;

  bool get isButtonLoading => _isButtonLoading;

  Future<void> onRequestSubmit() async {
    _isButtonLoading = true;
    notifyListeners();

    await onRequestSubmitTOApi();
    _selectedBattery = Batteries();
    dropdownController.clear();
    _image = null;

    _isButtonLoading = false;
    notifyListeners();
    _checkSubmit();
  }

  void _checkSubmit() {
    bool newCanSubmit =
        _selectedBattery != null && _image != null && _isAcceptTerms == true;
    if (newCanSubmit != canSubmit.value) {
      canSubmit.value = newCanSubmit;
    }
  }

  XFile? _image;

  XFile? get image => _image;

  void setImage(XFile img) {
    _image = img;
    notifyListeners();
    _checkSubmit();
  }

  bool _isSuccessfullySubmitToApi = false;

  bool get isSuccessfullySubmitToApi => _isSuccessfullySubmitToApi;

  Future<void> onRequestSubmitTOApi() async {
    //   http://192.168.40.47:3000/warranty/request
    //   Headers: { Authorization: token }
    //   Body:
    //   {
    //     "serialNumber": "string",
    //   "image": "File"
    // }

    _isSuccessfullySubmitToApi = false;
    notifyListeners();

    try {
      // token of the user
      Map<String, String> headers = {
        "Authorization": loginScreenProvider.userData?.token ?? "",
      };

      var request = http.MultipartRequest(
        "POST",
        Uri.parse("${ApiServices.baseUrl}/warranty/request"),
      );
      request.headers.addAll(headers);
      request.fields["serialNumber"] = _selectedBattery!.serialNumber!;

      if (_image != null) {
        XFile? compressedImage = await Utils.compressImageWithNative(
            imagePath: _image!.path,
            quality: 40,
            targetWidth: 400,
            targetHeight: 400);
        request.files.add(
          await http.MultipartFile.fromPath(
              'image', compressedImage?.path ?? _image!.path),
        );
      }

      var streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final decodedData = jsonDecode(response.body);
      if (decodedData["success"] == true) {
        debugPrint("\nWarranty request Post Successful! $decodedData\n");
        _isSuccessfullySubmitToApi = true;
      } else {
        _isSuccessfullySubmitToApi = false;
        debugPrint("\nWarranty request post failed! $decodedData");
        Utils.showToast(
            message: decodedData["message"], backgroundColor: Colors.red);
      }
    } catch (error) {
      _isSuccessfullySubmitToApi = false;
      notifyListeners();
      debugPrint("\nError while submitting warranty request to api : $error\n");
    }
    notifyListeners();
  }
}
