import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final Color? color; // box color
  final Color borderColor; // border color
  final Color textColor;
  static Widget? suffix;
  const MyButton(
      {super.key,
      required this.onTap,
      required this.text,
      required this.color,
      required this.borderColor,
      required this.textColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 56.h,
        decoration: BoxDecoration(
          color: color,
          border: Border.all(
            color: borderColor,
            width: 1.5, // Border width
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(text,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp)),
        ),
      ),
    );
  }
}
