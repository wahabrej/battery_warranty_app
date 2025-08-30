import 'package:bettery_warranty/model/registered_battery_model.dart';
import 'package:flutter/material.dart';

class BatteryDetailsProvider extends ChangeNotifier {
  Batteries? batteryToShow;

  void setBattery(final battery) {
    batteryToShow = battery;
    notifyListeners();
  }
}
