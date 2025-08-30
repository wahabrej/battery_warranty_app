import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BatteryValidationScreenProvider with ChangeNotifier {
  TextEditingController serialNumberController = TextEditingController();
  FocusNode focusNode = FocusNode();

  bool _canSubmit = false;

  bool get canSubmit => _canSubmit;

  String _serialNumber = "";

  XFile? _image;

  XFile? get image => _image;

  void onTextFormChange() {
    _serialNumber = serialNumberController.text;
    checkSubmit();
    notifyListeners();
  }

  void checkSubmit() {
    if (_image != null && _serialNumber.length == 11) {
      _canSubmit = true;
    } else {
      _canSubmit = false;
    }
    notifyListeners();
  }

  void setImage(XFile? image) {
    _image = image;
    checkSubmit();
    notifyListeners();
  }

  bool _isSuccessfullySubmitted = false;

  bool get isSuccessfullySubmitted => _isSuccessfullySubmitted;

  void onSubmit() {
    _isSuccessfullySubmitted = true;
    notifyListeners();
  }
}
