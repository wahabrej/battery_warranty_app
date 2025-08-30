import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SquareTile extends StatelessWidget {
  final String name;
  final String Imagepath;
  final Function()? ontap;

  const SquareTile({
    super.key,
    required this.Imagepath,
    required this.ontap,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffD2D2D5)),
          borderRadius: BorderRadius.circular(
            8.r,
          ),
          color: Color(0xffFFFFFF),
        ),
        child: Row(
          children: [
            Image.asset(
              Imagepath,
              height: 20.h,
            ),
            SizedBox(
              width: 10.w,
            ),
            Text(
              name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12.sp,
                    color: Color(0xff000000),
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
