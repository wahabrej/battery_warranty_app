import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../view_model/battary_detail_provider.dart';

class BatteryImage extends StatelessWidget {
  const BatteryImage({super.key});

  @override
  Widget build(BuildContext context) {
    final batteryDetailsProvider = context.watch<BatteryDetailsProvider>();

    final battery = batteryDetailsProvider.batteryToShow;

    return Container(
      margin: EdgeInsets.only(top: 20.h, bottom: 20.h),
      width: 335.w,
      height: 194.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: battery?.image != null
            ? Image.network(
                battery!.image!,
                fit: BoxFit.cover,
              )
            : Text(
                "No image found!",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
      ),
    );
  }
}
