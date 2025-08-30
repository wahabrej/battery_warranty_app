import 'package:flutter/material.dart';

class RegisterreqProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _data = [
    {
      "name": "Master Energy 6MF4L",
      "serial": "24-A4-6J-H1",
      "status": "Pending",
    },
    {
      "name": "Master Energy 6MF5L",
      "serial": "24-A4-6J-H1",
      "status": "Pending",
    },
    {
      "name": "Master Energy 6MF4L",
      "serial": "24-A4-6J-H1",
      "status": "Pending",
    },
    {
      "name": "Master Energy 6MF4L",
      "serial": "24-A4-6J-H1",
      "status": "Pending",
    },
  ];

  List<Map<String, dynamic>> get data => _data;

  void addToData(Map<String, dynamic> Newdata) {
    _data.add(Newdata);
    notifyListeners();
  }
}
