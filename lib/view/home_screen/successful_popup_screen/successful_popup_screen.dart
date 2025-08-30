import 'package:bettery_warranty/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SuccessfulPopupScreen extends StatefulWidget {
  const SuccessfulPopupScreen({super.key});

  @override
  State<SuccessfulPopupScreen> createState() => _SuccessfulPopupScreenState();
}

class _SuccessfulPopupScreenState extends State<SuccessfulPopupScreen> {
  bool _isBackButtonPressed = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(
        const Duration(seconds: 2),
      ).then((_) {
        if (!_isBackButtonPressed && mounted) {
          Navigator.pop(context);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(left: 20.w, right: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isBackButtonPressed = true;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFF6F8FA),
                    image: const DecorationImage(
                      image: AssetImage('assets/icons/close.png'),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Votre inscription a été soumise.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0XFF4A4C56),
                      fontSize: 16.sp,
                    ),
                softWrap: true,
                maxLines: 2,
              ),
            ),
            SizedBox(height: 15.h),
            Container(
              width: 335.w,
              height: 200.h,
              decoration: BoxDecoration(
                color: const Color(0XFFF6F8FA),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Image.asset('assets/images/success_image.png'),
                  ),
                  Text(
                    "Soumis",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0XFF1D1F2C),
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
