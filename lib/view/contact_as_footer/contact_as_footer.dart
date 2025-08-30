import 'package:bettery_warranty/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactToCompany extends StatelessWidget {
  final String companyPhoneNumber = "0673101176";

  const ContactToCompany({super.key});

  ///Linking to Phone Dialer using url_launcher package
  Future<void> _makePhoneCall(String number) async {
    try {
      final Uri uri = Uri(scheme: 'tel', path: number);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        debugPrint("\nCould not launch dialer\n");
      }
    } catch (error) {
      debugPrint("\nError while opening dialer : $error\n");
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await _makePhoneCall(companyPhoneNumber);
      },
      child: Container(
        // width: 230.w,
        height: 56.h,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            width: 5.w,
            color: Color(0xff009340),
          ),
          color: Color(0xFFFFFFFF),
        ),
        child: Row(
          //  spacing: 3.w,
          children: [
            Container(
              width: 207.w,
              height: 56.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Color(0xff009340),
                border: Border.all(
                  width: 0,
                  strokeAlign: 0,
                  color: Color(0xff009340),
                ),
              ),
              child: Row(spacing: 5.w, children: [
                Container(
                  //  width: 50.w,
                  //  height: 50.h,
                  padding: EdgeInsets.all(5.r),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFFF),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.phone,
                    color: Color(0xff009340),
                    size: 32.r,
                  ),
                ),
                Expanded(
                  child: Text(
                    "Service après vente",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Color(0xffFFFFFF),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          // decoration: TextDecoration.underline,
                          decorationColor: Color(0xff4A4C56),
                        ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 3.w,
                ),
              ]),
            ),
            SizedBox(
              width: 5.w,
            ),
            Expanded(
              child: Text(
                "0673101176",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Color(0xff009340),
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w900,
                      // decoration: TextDecoration.underline,
                      decorationColor: Color(0xff4A4C56),
                    ),
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
      ),
    );
  }
}
