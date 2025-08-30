import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io' show Directory, File, Platform, exit;

class Utils {
  //Image size reduce / Image compression
  static Future<XFile?> compressImageWithNative(
      {required String imagePath,
      required int quality,
      required int targetWidth,
      required int targetHeight}) async {
    try {
      final Directory tempDir = await getTemporaryDirectory();
      final String targetPath = '${tempDir.path}/compressed_image.jpg';

      final result = await FlutterImageCompress.compressAndGetFile(
        imagePath,
        targetPath,
        quality: quality,
        minWidth: targetWidth,
        minHeight: targetHeight,
        format: CompressFormat.jpeg,
      );

      if (result != null) {
        final compressedFile = File(result.path);
        final fileSizeInBytes = await compressedFile.length();
        final fileSizeInKB = fileSizeInBytes / 1024;
        final fileSizeInMB = fileSizeInKB / 1024;

        debugPrint("\nAfter Compressing:");
        debugPrint("File size: $fileSizeInBytes bytes");
        debugPrint("File size: ${fileSizeInKB.toStringAsFixed(2)} KB");
        debugPrint("File size: ${fileSizeInMB.toStringAsFixed(2)} MB");
      } else {
        debugPrint("Compression failed. Result is null.");
      }
      return result;
    } catch (error) {
      debugPrint("\nError while compressing image : $error\n");
      return null;
    }
  }

  //Back arrow button with Container, commonly used in appBar
  static Widget backArrowButton({required BuildContext context}) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        width: 48.w,
        height: 48.h,
        margin: EdgeInsets.only(left: 16.w, top: 10.h),
        decoration:
            BoxDecoration(color: Color(0xFFF6F8FA), shape: BoxShape.circle),
        child: Center(
          child: Icon(Icons.arrow_back),
        ),
      ),
      //  icon: Icon(Icons.arrow_back),
    );
  }

  //format a double value to months and days. like if 10.9 is passed, it return "10 months 9 days"
  static String formatToMonthsAndDays(double value) {
    // Extract the integer part as months
    int months = value.floor();

    // Extract the fractional part and calculate days (30 days in a month)
    int days = ((value - months) * 10).round();

    // Return formatted string
    return "$months mois $days jours";
  }

  //Error toast shows at the bottom center
  static void showToast(
      {required String message, required Color backgroundColor}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 1,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 14.0.sp,
    );
  }

  //Customer Image picker, take option of camera or gallery
  static Future<void> customImagePickerOption(
      {required BuildContext context,
      required final providerClassInstances}) async {
    await Permission.camera.request();
    await Permission.storage.request();

    final ImagePicker picker = ImagePicker();
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (BuildContext context) {
        return Container(
          width: 335.w,
          height: 195.h,
          decoration: BoxDecoration(
            color: Colors.transparent,
          ),
          margin: EdgeInsets.only(bottom: 60.h),
          child: Column(
            spacing: 10.h,
            children: [
              Container(
                width: 335.w,
                height: 125.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                          debugPrint("Photo Gallery pressed");
                          Navigator.pop(context); // Close the dialog
                          final XFile? pickedImage = await picker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (pickedImage != null) {
                            providerClassInstances.setImage(pickedImage);
                          }
                        },
                        child: Text(
                          "Galerie de photos",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                    ),
                    Divider(
                      height: 1,
                      color: Colors.grey.withOpacity(0.5),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                          Navigator.pop(context); // Close the dialog
                          debugPrint("Camera");
                          final XFile? pickedImage = await picker.pickImage(
                            source: ImageSource.camera,
                          );
                          providerClassInstances.setImage(pickedImage);
                        },
                        child: Text(
                          "Caméra",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 335.w,
                height: 60.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Center(
                  child: TextButton(
                    onPressed: () {
                      debugPrint("Cancel");
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Annuler",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.blue,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  //Custom animated progress bar
  static Widget completeBar(
      {required double barWidth,
      required double completedValue,
      required double totalValue}) {
    final completeWidth = (barWidth * completedValue) / totalValue;
    return Stack(
      children: [
        Container(
          width: barWidth,
          height: 16.h,
          decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.3),
              borderRadius: BorderRadius.circular(10.r)),
        ),
        Container(
          width: completeWidth,
          height: 16.h,
          decoration: BoxDecoration(
              color: Color(0xFF72CE9D),
              borderRadius: BorderRadius.circular(10.r)),
        )
      ],
    );
  }

  //Checking online or offline
  static Future<bool> checkOnlineOrOffline() async {
    try {
      var connectivity = await Connectivity().checkConnectivity();
      for (int i = 0; i < connectivity.length; i++) {
        debugPrint("\nDevice is online using : ${connectivity[i]}, ");
      }
      debugPrint("\n");

      return connectivity.contains(ConnectivityResult.mobile) ||
          connectivity.contains(ConnectivityResult.wifi) ||
          connectivity.contains(ConnectivityResult.ethernet);
    } on PlatformException catch (error) {
      debugPrint("\nError while checking connectivity. Error : $error\n");
      return false;
    }
  }

  static Future<void> exitFromAppDialogue(BuildContext context) {
    return showDialog(
        context: context,
        builder: (
          context,
        ) {
          return Center(
            child: Container(
              width: 200.w,
              height: 110.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10.r,
                    offset: Offset(4.w, -4.h),
                    spreadRadius: 10.r,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10.h,
                children: [
                  Text(
                    "Device is offline",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 16.sp,
                          color: Colors.black,
                        ),
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                  TextButton(
                    onPressed: () {
                      if (Platform.isAndroid) {
                        SystemNavigator.pop();
                      } else if (Platform.isIOS) {
                        exit(0);
                      } else {
                        SystemNavigator.pop();
                      }
                    },
                    child: Text(
                      "Exit",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.red,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                          ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}
