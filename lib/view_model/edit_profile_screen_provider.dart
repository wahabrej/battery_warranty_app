import 'dart:convert';
import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart'; // For MediaType

class EditProfileScreenProvider extends ChangeNotifier {
  LoginScreenProvider loginScreenProvider;

  EditProfileScreenProvider(this.loginScreenProvider) {
    _name = loginScreenProvider.userData?.user?.name ?? "No name";
    _email = loginScreenProvider.userData?.user?.email ?? "No Email";
    _address = loginScreenProvider.userData?.user?.address ?? "N/A";
    _phone = loginScreenProvider.userData?.user?.phone ?? "(239) 555-0108";
  }

  String _name = '';
  String _email = '';
  String _phone = "";
  String _address = 'N/A';

  String get phone => _phone;

  String get name => _name;

  String get email => _email;

  String get address => _address;

  final ValueNotifier<bool> canSubmit = ValueNotifier(false);

  String _tempName = "";
  String _tempEmail = "";
  String _tempAddress = "";
  String _tempPhone = "";

  void onTextChanged(String nam, String eml, String phone, String addres) {
    _tempName = nam;
    _tempEmail = eml;
    _tempPhone = phone;
    _tempAddress = addres;

    debugPrint(
        "\nName : $_tempName\nEmail : $_tempEmail\nAddress : $_tempAddress\n\n");
    _checkSubmit();
  }

  void _checkSubmit() {
    final newCanSubmit = name.isNotEmpty &&
        email.isNotEmpty &&
        address.isNotEmpty &&
        _phone.isNotEmpty;
    if (newCanSubmit != canSubmit.value) {
      canSubmit.value = newCanSubmit;
    }
  }

  void onCancel() {
    _tempImage = null;
    notifyListeners();
  }

  bool _isUpdatedSuccessfully = false;

  bool get isUpdatedSuccessfully => _isUpdatedSuccessfully;
  bool _isUpdateButtonLoading = false;

  bool get isUpdateButtonLoading => _isUpdateButtonLoading;

  Future<void> onSubmit() async {
    _isUpdatedSuccessfully = false;
    _isUpdateButtonLoading = true;
    notifyListeners();

    // Define the URI
    var uri = Uri.parse('${ApiServices.baseUrl}/users/edit-profile');

    // Create a MultipartRequest
    var request = http.MultipartRequest('PATCH', uri);

    // Add headers
    request.headers['Authorization'] =
        loginScreenProvider.userData?.token ?? "";

    // Add text fields
    request.fields['name'] = _tempName.isEmpty ? _name : _tempName;
    request.fields['address'] = _tempAddress.isEmpty ? _address : _tempAddress;
    request.fields['phone'] = _tempPhone.isEmpty ? _phone : _tempPhone;

    // Add the image file if it exists
    if (_tempImage != null) {
      ///String imagePath, int quality, int targetWidth, int targetHeight
      XFile? compressedImage = await Utils.compressImageWithNative(
          imagePath: _tempImage!.path,
          quality: 30,
          targetWidth: 400,
          targetHeight: 400);
      //(_tempImage!.path, 30, 400, 400);

      if (compressedImage != null) {
        File imageFile = File(compressedImage.path);

        // Determine the MIME type of the image (you might need to adjust this)
        String mimeType = lookupMimeType(imageFile.path) ?? 'image/jpeg';
        var mimeSplit = mimeType.split('/');

        // Create a MultipartFile
        var multipartFile = await http.MultipartFile.fromPath(
          'image',
          imageFile.path,
          contentType: MediaType(mimeSplit[0], mimeSplit[1]),
        );

        request.files.add(multipartFile);
      } else {
        File imageFile = File(_tempImage!.path);

        // Determine the MIME type of the image (you might need to adjust this)
        String mimeType = lookupMimeType(imageFile.path) ?? 'image/jpeg';
        var mimeSplit = mimeType.split('/');

        // Create a MultipartFile
        var multipartFile = await http.MultipartFile.fromPath(
          'image',
          imageFile.path,
          contentType: MediaType(mimeSplit[0], mimeSplit[1]),
        );

        request.files.add(multipartFile);
      }
    }

    try {
      // Send the request
      var streamedResponse = await request.send();

      // Get the response
      var response = await http.Response.fromStream(streamedResponse);
      var decodedData = jsonDecode(response.body);

      debugPrint("\nRaw json data : $decodedData\n\n");

      if (decodedData["success"] == true) {
        debugPrint(
            "Successful\n${decodedData["user"]["name"]}, ${decodedData["user"]["address"]}\n\n\n");
        loginScreenProvider.updateUserData(
          decodedData["user"]["name"],
          decodedData["user"]["phone"],
          decodedData["user"]["address"],
          decodedData["user"]["image"],
        );

        _isUpdatedSuccessfully = true;
        _tempImage = null;
        _tempName = "";
        _tempAddress = "";
      } else {
        _isUpdatedSuccessfully = false;
        // Handle unsuccessful response
        debugPrint("Update failed: ${decodedData["message"]}");
      }
    } catch (error) {
      _isUpdateButtonLoading = false;
      _isUpdatedSuccessfully = false;
      notifyListeners();
      // Handle any errors during the request
      debugPrint("Error during profile update: $error");
    }
    _isUpdateButtonLoading = false;
    notifyListeners();
  }

  // Utility method to determine MIME type
  String? lookupMimeType(String path) {
    final extension = path.split('.').last.toLowerCase();
    switch (extension) {
      case 'png':
        return 'image/png';
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'gif':
        return 'image/gif';
      default:
        return null;
    }
  }

//   Future<void> onSubmit() async {
//     _isUpdatedSuccessfully = false;
//     notifyListeners();

// File file = File(_tempImage.path);

//     debugPrint(
//         "\n\nPressed\n\nName : ${_tempName.isEmpty ? _name : _tempName}\nAddress : ${_tempAddress.isEmpty ? _address : _tempAddress}");
//     var body = {
//       "name": _tempName.isEmpty ? _name : _tempName,
//       "address": _tempAddress.isEmpty ? _address : _tempAddress,
//         "image": File(_tempImage?.path ?? _image?.path ?? "assets/images/user2.png"),
//     };
//     var header = {"Authorization": loginScreenProvider.userData?.token ?? ""};
//     final response = await http.patch(
//         Uri.parse('http://192.168.40.47:3000/users/edit-profile'),
//         headers: header,
//         body: body);
//     var decodedData = jsonDecode(response.body);

//     debugPrint("\nRaw json data : $decodedData\n\n");
//     if (decodedData["success"] == true) {
//       debugPrint(
//           "Successful\n${decodedData["user"]["name"]}, ${decodedData["user"]["address"]}\n\n\n");
//       loginScreenProvider.updateUserData(decodedData["user"]["name"],
//           decodedData["user"]["address"], decodedData["user"]["image"]);

//       _isUpdatedSuccessfully = true;
//       notifyListeners();
//     }
//   }

  XFile? _image;

  XFile? get image => _image;

  XFile? _tempImage;

  XFile? get tempImage => _tempImage;

  //set the uploaded image
  void setImage(XFile? image) {
    _tempImage = image;
    _checkSubmit();
    notifyListeners();
  }

  final List<Map<String, dynamic>> _batteryList = [];

  List<Map<String, dynamic>> get batteryList => _batteryList;

  void onRegisterBattery() {
    try {
      if (_image != null) {
        _batteryList.add({
          "imagePath": _image!.path,
        });
        debugPrint("Battery successfully registered\n");

        _image = null;
        notifyListeners();
      }
    } catch (error) {
      debugPrint("Error: $error");
      notifyListeners();
    }
  }

  void addNotification(Map<String, dynamic> notification) {
    _batteryList.add(notification);
    notifyListeners();
  }
}
