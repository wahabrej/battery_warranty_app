import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DemandValidationSuccess extends StatelessWidget {
  const DemandValidationSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => {Navigator.pop(context)},
                  child: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                        color: Color(0xffF6F8FA), shape: BoxShape.circle),
                    child: Icon(Icons.arrow_back_sharp),
                  ),
                ),
                SizedBox(
                  height: 7,
                ),
                Text(
                  "Demande de validation  de garantie",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 25.sp,
                      color: Color(0xff1D1F2C),
                      fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Fournissez les détails de votre demande de validation de garantie.",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 15.sp,
                      color: Color(0xff4A4C56),
                      fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 36.h),
                Align(
                    alignment: Alignment.center,
                    child: Image.asset(
                      'assets/images/success.png',
                      height: 157.h,
                      width: 157.w,
                    )),
                SizedBox(height: 14.h),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Demande soumise",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 16.sp,
                        color: Color(0xff1D1F2C),
                        fontWeight: FontWeight.w900),
                  ),
                ),
                SizedBox(height: 10.h),
                SizedBox(height: 5.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
