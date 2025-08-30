import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  //static const baseUrl = 'https://energy-backend.ddns.net';
  static const baseUrl = 'https://vps3e2d22.oct-xpd1.xyz';

  //Hosting
  // 'http://192.168.40.10:3001';
  //'https://dependent-boxes-eh-mandate.trycloudflare.com';
  //'http://192.168.40.47:3000';
//'https://energy-backend.ddns.net';

  static Future<dynamic> postToApi(
      {required String url,
      required Map<String, dynamic> body,
      Map<String, String>? headers}) async {
    try {
      // http.Response response = await http.post(Uri.parse(url),
      //     body: body
      // );
      http.Response response =
          await http.post(Uri.parse(url), body: body, headers: headers);
      return response;
    } catch (error) {
      debugPrint("Error : $error}");
      return {"success": "Failed"};
    }
  }

  static Future<dynamic> fetchFromApi(
      {required String url, String? header}) async {
    try {
      final headers = {
        'Authorization': header ?? "",
      };
      debugPrint("\nURL : $url\n");

      http.Response response = await http.get(
        Uri.parse(url),
        headers: headers,
      );

      return response;
    } catch (error) {
      debugPrint("Error : ${error}\n");
      return {"success": "Failed"};
    }
  }



}
