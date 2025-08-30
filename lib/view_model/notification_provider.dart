import 'dart:convert';

import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../model/notification_model.dart';

class NotificationProvider extends ChangeNotifier {
  LoginScreenProvider loginScreenProvider;

  NotificationProvider(this.loginScreenProvider);

  NotificationModel? notification;

  Notifications? _notificationsToShowDetails;

  Notifications? get notificationsToShowDetails => _notificationsToShowDetails;

  void setNotificationToShow(Notifications notification) {
    _notificationsToShowDetails = notification;
    notifyListeners();
  }

  // final List<Map<String, dynamic>> _userData = [
  //   {
  //     "name": "Charlie Brown",
  //     "time": "1:30 PM",
  //     "message": "Looking forward to our meeting!",
  //     "image": 'assets/images/user5.png',
  //     "isRead": false,
  //   },
  //   {
  //     "name": "David Smith",
  //     "time": "3:00 PM",
  //     "message": "Looking forward to our meeting!",
  //     "image": 'assets/images/user6.png',
  //     "isRead": false,
  //   },
  //   {
  //     "name": "Emma Watson",
  //     "time": "4:30 PM",
  //     "message": "Looking forward to our meeting!",
  //     "image": 'assets/images/user3.png',
  //     "isRead": false,
  //   },
  // ];

  // List<Map<String, dynamic>> get userData => _userData;

  Future<void> onRead({required int notificationId}) async {
    await markNotificationAsRead(notificationID: notificationId);
    //_userData[index]["isRead"] = true;
  }

  Future<void> fetchNotification() async {
// 30. GET http://192.168.40.47:3000/notification/user
// Headers: { Authorization: token }
// Description: Fetches all notifications for the logged-in user.
// Response Format:
// {
//     "success": true,
//     "notifications": [
//         {
//             "id": number,
//             "message": string,
//             "userId": number,
//             "createdAt": string (ISO date),
//             "isRead": boolean,

//             "user": {
//                 "id": number,
//                 "name": string,
//                 "email": string
//             }
//         }
//     ]
// }

    try {
      final response = await ApiServices.fetchFromApi(
          url: '${ApiServices.baseUrl}/notification/user',
          header: loginScreenProvider.userData?.token);

      var decodedData = jsonDecode(response.body);
      debugPrint("\nRaw Notification : $decodedData\n");
      if (decodedData["success"]) {
        notification = NotificationModel.fromJson(decodedData);
      }
    } catch (error) {
      debugPrint("\nError while fetching notification : $error\n");
    }
    //await Future.delayed(Duration(seconds: 30));
    notifyListeners();
  }

  Future<void> markNotificationAsRead({required int notificationID}) async {
//   34. PATCH http://192.168.40.47:3000/notification/mark-read/:id
// Headers: { Authorization: token }
// Params: id (notification ID)
// Description: Marks a specific notification as read.
// Response Format:
// {
//     "success": true,
//     "message": "Notification marked as read"
// }
    final int id = notificationID;

    try {
      // Define the URI
      var uri = Uri.parse('${ApiServices.baseUrl}/notification/mark-read/$id');

      // Create a MultipartRequest
      var request = http.MultipartRequest('PATCH', uri);

      // Add headers
      request.headers['Authorization'] =
          loginScreenProvider.userData?.token ?? "";

      // Send the request
      var streamedResponse = await request.send();

      // Get the response
      var response = await http.Response.fromStream(streamedResponse);
      var decodedData = jsonDecode(response.body);
      if (decodedData["success"]) {
        debugPrint("\n\n\n\n\n\\nNotification mark as read successfully\n");
      } else {
        debugPrint(
            "\n\n\n\n\n\n\\n\n\n\nnNotification mark as read failed : $decodedData\n");
      }
    } catch (error) {
      debugPrint("\nError while marking notificaiton as read : $error\n");
    }
  }
}
