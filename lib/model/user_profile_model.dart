import 'dart:isolate';

import 'package:image_picker/image_picker.dart';

class SubmitData {
  final String name;
  final String address;
  final XFile? image;
  final String token;
  final SendPort sendPort;

  SubmitData({
    required this.name,
    required this.address,
    required this.token,
    required this.sendPort,
    this.image,
  });
}
