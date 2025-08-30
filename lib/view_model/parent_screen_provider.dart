import 'package:bettery_warranty/view/battary/battary_screen.dart';
import 'package:bettery_warranty/view/notification/notification_screen.dart';
import 'package:bettery_warranty/view/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import '../view/home_screen/home_screen.dart';

class ParentScreensProvider with ChangeNotifier{

  List<Widget> screens = [const HomeScreen(),const BatteryScreen(), NotificationScreen(),const ProfileScreen()];
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  void onSelectedIndex(int selectedIndex){
    _selectedIndex = selectedIndex;
    notifyListeners();
    debugPrint("Selected Index : $selectedIndex");
  }

}