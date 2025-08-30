import 'package:bettery_warranty/view/forget_password/styles/style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class appButton extends StatelessWidget {
  appButton(
      {super.key,
      required this.title,
      required this.bgColor,
      required this.onTap});

  Text title;
  Color bgColor;
  VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 56.h,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onTap,
          style: appButtonStyle(bgColor),
          child: title,
        ));
   }
}
