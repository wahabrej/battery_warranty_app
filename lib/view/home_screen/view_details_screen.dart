import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view/home_screen/view_detail_widget/battery_image.dart';
import 'package:bettery_warranty/view/home_screen/view_detail_widget/remaining_warranty.dart';
import 'package:bettery_warranty/view/home_screen/view_detail_widget/view_details_header.dart';
import 'package:bettery_warranty/view/home_screen/widgets/request_warranty_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_model/battary_detail_provider.dart';

class ViewDetailsScreen extends StatelessWidget {
  const ViewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Consumer<BatteryDetailsProvider>(
            builder: (_, batteryDetailsProvider, child) {
          return GestureDetector(
            onTap: () {
              batteryDetailsProvider.setBattery(null);
              debugPrint(
                  "\nBack battery pressed, selected battery is ${batteryDetailsProvider.batteryToShow == null ? "Yes null" : "Not null"}\n\n");
              Navigator.pop(context);
            },
            child: Container(
              width: 48.w,
              height: 48.h,
              margin: EdgeInsets.only(left: 16.w, top: 10.h),
              decoration: BoxDecoration(
                  color: Color(0xFFF6F8FA), shape: BoxShape.circle),
              child: Center(
                child: Icon(Icons.arrow_back),
              ),
            ),
          );
        }),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h),
          child: SingleChildScrollView(
            child: Column(
              spacing: 10.h,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: ViewDetailsHeader(),
                ),
                BatteryImage(),
                SizedBox(
                  height: 10.h,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: RemainingWarranty(),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Consumer<BatteryDetailsProvider>(
                    builder: (context, batteryDetailsProvider, child) {
                  return RequestWarrantyButton(
                    isActive: (batteryDetailsProvider
                                        .batteryToShow?.warrantyLeft?.day ==
                                    null ||
                                batteryDetailsProvider
                                        .batteryToShow?.warrantyLeft?.day ==
                                    0) &&
                            (batteryDetailsProvider
                                        .batteryToShow?.warrantyLeft?.month ==
                                    null ||
                                batteryDetailsProvider
                                        .batteryToShow?.warrantyLeft?.month ==
                                    0)
                        ? false
                        : true,
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
