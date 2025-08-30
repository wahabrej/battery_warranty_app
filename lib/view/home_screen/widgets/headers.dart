import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeadersOfHomeScreen extends StatelessWidget{
  const HeadersOfHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bienvenue chez",
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(
                fontSize: 30.sp,
                color: Color(0xFF382F2C),
                fontWeight: FontWeight.w600),
          ),
          Text(
            "Master Energy",
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(
                fontSize: 30.sp,
                color: Color(0xFFE11E1B),
                fontWeight: FontWeight.w600),
          ),
          SizedBox(
            height: 10.h,
          ),
          Text(
            "Enregistrez une nouvelle batterie pour la validation de la garantie.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}