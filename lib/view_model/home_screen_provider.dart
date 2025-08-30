import 'dart:convert';
import 'dart:developer';
import 'dart:isolate';
import 'package:http/http.dart' as http;
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bettery_warranty/model/registered_battery_model.dart';
import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';




class HomeScreenProvider with ChangeNotifier {
  LoginScreenProvider loginScreenProvider;

  HomeScreenProvider(this.loginScreenProvider){
    userToken = loginScreenProvider.userData?.token ?? "";
  }


  RegisteredBatteryModel? _allRegisteredBatteryList;

  RegisteredBatteryModel? get allRegisteredBatteryList =>
      _allRegisteredBatteryList;

  List<Batteries>? _approvedBatteryList;

  List<Batteries>? get approvedBatteryList => _approvedBatteryList;
  //image variable is used for the battery image
  XFile? _image;

  XFile? get image => _image;

  //Date of battery submission
  String date = "";

  void setDate(String date) {
    this.date = date;
    notifyListeners();
  }

  //This method is used for refreshing the page.
  //When user click on the home bottom nav bar,
  //then this method is called for erase all inputted data
  void refreshPage() {
    // _battery = {};
    _image = null;
    _selectedBattery = "";
    dropdownController.clear();
    date = DateFormat('yyyy-MM-dd').format(
      DateTime.now(),
    );
    canSubmit.value = false;
    notifyListeners();
  }

  // Button state as a ValueNotifier
  //_checkSubmit and canSubmit is used for the
  //active and inActive behavior of the submit button
  //The submit button will always listen this canSubmit variable
  //and change it's behavior depend on the value is true or false
  final ValueNotifier<bool> canSubmit = ValueNotifier(false);

  void _checkSubmit() {
    final newCanSubmit = _image != null &&
        _selectedBattery != null &&
        _selectedBattery!.isNotEmpty &&
        _serialNumber.isNotEmpty;

    if (newCanSubmit != canSubmit.value) {
      canSubmit.value = newCanSubmit;
    }
  }

  String previousText = "";
  String _serialNumber = "";

  String get serialNumber => _serialNumber;

  // Call this on text field changes
  void onTextChanged(String value) {
    _serialNumber = value;
    notifyListeners();
    _checkSubmit();
  }

  //set the uploaded image
  void setImage(XFile? image) {
    _image = image;
    _checkSubmit();
    notifyListeners();
  }

  //This variable and the corresponded method is used for the see all button
  //See all is for the navigate to the Battery screen to show all battery list
  //so the purpose of this variable : when this _isComeFromHomeScreen is set to
  //true then int the battery screen's appBar will show the back navigation button.
  //But when user navigate to that battery screen by Bottom Navigation Bar
  //this _isComeFromHomeScreen is set to false, so that in BatteryScreen's appBar,
  //back button will not show.
  //Please be careful to use this variable. some changes can make the app crush.
  bool _isComeFromHomeScreen = false;

  bool get isComeFromHomeScreen => _isComeFromHomeScreen;

  void setComeFromHomeScreen(bool value) {
    _isComeFromHomeScreen = value;
    notifyListeners();
  }

  //List of battery, which will show in home screen custom drop down
  List<dynamic> _batteryList = [];

  List<dynamic> get batteryList => _batteryList;

//Fetch battery list (list of battery model, which user will buy)
//This api is not taking any headers like token.
  Future<void> fetchBatteryList() async {
    try {
      //String token = loginScreenProvider.userData?.token ?? "";
      final response = await ApiServices.fetchFromApi(
        url: "${ApiServices.baseUrl}/model-number/get-all-model-number",
      );
      var jsonDecodedData = jsonDecode(response.body);
      if (jsonDecodedData["success"] == true) {
        debugPrint(
            "\nBattery fetch successful.\nRaw Battery List : $jsonDecodedData\n");
        _batteryList = jsonDecodedData["modelNumbers"];
        notifyListeners();
      }
    } catch (error) {
      debugPrint("\nError occured while fetching battery list. $error\n");
    }
  }

  //selected battery will set in this selected Battery
  String? _selectedBattery = "";

  String? get selectedBattery => _selectedBattery;

  //Controller of the custom dropdown
  final SingleSelectController<String?> dropdownController =
      SingleSelectController<String?>(null);

  // When Dropdown onChanged, this method will call, just set the selected battery in _selectedBattery
  void onSelectDropDown(final value) {
    _selectedBattery = value;
    _checkSubmit();
    notifyListeners();
  }

  bool _isRegisterButtonLoading = false;

  bool get isRegisterButtonLoading => _isRegisterButtonLoading;

//After submit button pressed this method will call, it call the post to api method asynchronously
  Future<void> onRegisterBattery() async {
    //make the button as loading
    _isRegisterButtonLoading = true;
    notifyListeners();
    try {
      await postBatteryRegistrationRequestToApi();
      //clearing all value after post to api
      _selectedBattery = "";
      dropdownController.clear();
      _serialNumber = "";
      _image = null;
    } catch (error) {
      _isRegisterButtonLoading = false;
      notifyListeners();
      debugPrint("\nError while registration : $error\n");
    }

    //make the button free
    _isRegisterButtonLoading = false;
    notifyListeners();
  }

  //variable for postBatteryRegistrationRequestToApi method.
  bool _isPostRequestSuccessful = false;

  bool get isPostRequestSuccessful => _isPostRequestSuccessful;

  //Here MultipartRequest is used, It's a optimise way of posting data to api,
  //as the body field including the battery serial number image which is type of File,
  //so MultipartRequest is a optimise way, post method could be used if the body part have not any File type data
  Future<void> postBatteryRegistrationRequestToApi() async {
    //For the first time make it false
    _isPostRequestSuccessful = false;
    notifyListeners();

    // token of the user
    Map<String, String> headers = {
      "Authorization": loginScreenProvider.userData?.token ?? "",
    };

    try {
      // Create a multipart request
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${ApiServices.baseUrl}/battery/registration'),
      );

      // Add headers
      request.headers.addAll(headers);

      // Add fields
      request.fields['name'] = _selectedBattery!;
      request.fields['serialNumber'] = _serialNumber;

      DateTime parsedDate = DateTime.parse(date);
      //request.fields['purchaseDate'] = DateTime.now().toString();
      request.fields['purchaseDate'] = parsedDate.toIso8601String();

      // Add file
      if (_image != null) {
        XFile? compressedImage = await Utils.compressImageWithNative(
            imagePath: _image!.path,
            quality: 40,
            targetWidth: 400,
            targetHeight: 400);

        request.files.add(
          await http.MultipartFile.fromPath(
            'image',
            compressedImage?.path ?? _image!.path,
          ),
        );
      }

      // Send the request
      var streamedResponse = await request.send();

      // Get response
      final response = await http.Response.fromStream(streamedResponse);
      final decodedData = jsonDecode(response.body);

      if (decodedData["success"] == true) {
        debugPrint("\nPost Successful!\n");
       // await fetchAllRegisteredBattery();
        await fetchAllRegisteredBatteryInAnotherThread();
        _isPostRequestSuccessful = true;
      } 
      ///{success: false, message: Failed to register battery, error: Requested entity was not found.}
      ///This error is from not setting fcm token in desktop/web app for notification, so
      ///we are ignoring this error and consider it as successful registration
      else if(decodedData["success"] == false && decodedData["error"] == "Requested entity was not found."){
                debugPrint("\nPost Successful!\n");
        await fetchAllRegisteredBattery();
        _isPostRequestSuccessful = true;
      }
      else {
        debugPrint("\nPost Failed! Response : $decodedData\n");

        Utils.showToast(
            message: decodedData["message"], backgroundColor: Colors.red);
        _isPostRequestSuccessful = false;
      }
    } catch (error) {
      debugPrint("Error while posting registration request : $error\n");
      _isPostRequestSuccessful = false;
    }
    notifyListeners();
  }

  // Future<void> postBatteryRegistrationRequestToApi() async {
  //   _isPostRequestSuccessful = false;
  //   notifyListeners();
  //
  //   Map<String, String>? headers = {
  //     "Authorization": loginScreenProvider.userData?.token ?? ""
  //   };
  //
  //   var body = {
  //     "name": _selectedBattery["name"],
  //     "serialNumber": _selectedBattery["serialNumber"],
  //     "purchaseDate": date,
  //     "image": File(image!.path)
  //   };
  //   try {
  //     final response = await ApiServices.postToApi(
  //         url: '${ApiServices.baseUril}/battery/registration',
  //         body: body,
  //         headers: headers);
  //     final decodedData = jsonDecode(response.body);
  //
  //     if (decodedData["success"] == true) {
  //       debugPrint("\nPost Successful!\n");
  //       _isPostRequestSuccessful = true;
  //     } else {
  //       debugPrint("\nPost Failed! ${decodedData["message"]}\n");
  //       Utils.showErrorToast(decodedData["message"]);
  //       _isPostRequestSuccessful = false;
  //     }
  //   } catch (error) {
  //     _isPostRequestSuccessful = false;
  //     notifyListeners();
  //     debugPrint("Error while posting registration request : $error");
  //   }
  //   notifyListeners();
  // }

  //variable of the fetched battery




  //fetching all registered battery, including which approved, rejected, pending
  // after fetched, split the approved battery and assigning it to _approvedBatteryList
  Future<void> fetchAllRegisteredBattery() async {
    try {
      final response = await ApiServices.fetchFromApi(
          url: "${ApiServices.baseUrl}/battery/my-batteries",
          header: loginScreenProvider.userData?.token);
      final decodedResponse = jsonDecode(response.body);

      debugPrint(
          "\nAll registered battery raw response : $decodedResponse\n\n");
      if (decodedResponse["success"] == true) {
        _allRegisteredBatteryList =
            RegisteredBatteryModel.fromJson(decodedResponse);
        _approvedBatteryList = _allRegisteredBatteryList?.batteries
            ?.where((item) => item.status == "APPROVED")
            .toList();

        notifyListeners();
      } else {
        _allRegisteredBatteryList = RegisteredBatteryModel();
        _approvedBatteryList = [];
        notifyListeners();
        debugPrint(
            "\nRegistered battery fetched failed : ${decodedResponse["message"]}\n");
      }
    } catch (error) {
      _allRegisteredBatteryList = RegisteredBatteryModel();
      _approvedBatteryList = [];
      notifyListeners();
      debugPrint("\nError : $error\n");
    }
  }


  //Multithreading

Future<void> fetchAllRegisteredBatteryInAnotherThread() async {
    try{
      ReceivePort receivePort = ReceivePort();

      await Isolate.spawn(fetchAllRegisteredBatteries,  {
        "sendPort": receivePort.sendPort,
        "token": loginScreenProvider.userData?.token,
      });
      dynamic decodedResponse;

      receivePort.listen((data){
        decodedResponse = data;
        _allRegisteredBatteryList =
            RegisteredBatteryModel.fromJson(decodedResponse);
        _approvedBatteryList = _allRegisteredBatteryList?.batteries
            ?.where((item) => item.status == "APPROVED")
            .toList();
        notifyListeners();
      });



    }catch(error){
      log("Error while fetching all registered battery in another thread : $error\n");
    }
}


// void addNotification(Map<String, dynamic> notification) {
//   _registeredBatteryList.add(notification);
//   notifyListeners();
// }

// Map<String, dynamic> _battery = {};
//
// Map<String, dynamic> get battery => _battery;

// Map<String, dynamic> _registeredBattery = {};
//
// Map<String, dynamic> get registeredBattery => _registeredBattery;
//
// bool isSearchFromRegisteredAllBatteryScreen = false;
//
// void setSearchFromRegisteredScreenOrNot(bool isFromRegisterScreen) {
//   isSearchFromRegisteredAllBatteryScreen = isFromRegisterScreen;
//   notifyListeners();
// }

//search battery from list by serial number
// void onSearchBattery(final serialKey) {
//   if (isSearchFromRegisteredAllBatteryScreen) {
//     _registeredBattery = _batteryList.firstWhere(
//       (battery) => battery["serialKey"] == serialKey,
//       orElse: () => {},
//     );
//     if (_registeredBattery.isEmpty) {
//       Utils.showErrorToast("Sorry! Could not find.");
//     }
//   } else {
//     _battery = _batteryList.firstWhere(
//       (battery) => battery["serialKey"] == serialKey,
//       orElse: () => {},
//     );
//     if (_battery.isEmpty) {
//       Utils.showErrorToast("Sorry! Could not find.");
//     } else {
//       _battery["imagePath"] = _image!.path;
//       debugPrint("\n\nImage path : ${_battery["imagePath"]}\n\n");
//     }
//   }
//
//   notifyListeners();
// }
}

String userToken = "";
//fetching all registered battery, including which approved, rejected, pending
// after fetched, split the approved battery and assigning it to _approvedBatteryList
void fetchAllRegisteredBatteries(Map<String, dynamic> args) async {

  SendPort sendPort = args['sendPort'];
  String token = args['token'];
  try {

    final response = await ApiServices.fetchFromApi(
        url: "${ApiServices.baseUrl}/battery/my-batteries",
        header: token);
    final decodedResponse = jsonDecode(response.body);


    if (decodedResponse["success"] == true) {
      debugPrint("Successfully fetched registered battery");

    } else {
      debugPrint(
          "\nRegistered battery fetched failed : ${decodedResponse["message"]}\n");
    }
    sendPort.send(decodedResponse);
  } catch (error) {
    debugPrint("\nError : $error\n");
  }
}
