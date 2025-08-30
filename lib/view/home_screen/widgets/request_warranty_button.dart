import 'package:bettery_warranty/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RequestWarrantyButton extends StatelessWidget {
  final bool? isActive;

  const RequestWarrantyButton({super.key, this.isActive});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isActive == false
          ? () {}
          : () {
              Navigator.pushNamed(
                  context, '/${RouteName.batteryValidationScreen}');
            },
      child: Container(
        width: 335.w,
        height: 56.h,
        decoration: BoxDecoration(
          color: isActive == false ? Color(0xffDFE1E7) : Color(0xFFE11E1B),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Demander la garantie de la batterie",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isActive == false ? Color(0xff777980) : Colors.white,
                  fontWeight: FontWeight.w600),
            ),
            SizedBox(
              width: 10.w,
            ),
            Image.asset(
              'assets/icons/arrow_right.png',
              color: isActive == false ? Color(0xff777980) : Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
