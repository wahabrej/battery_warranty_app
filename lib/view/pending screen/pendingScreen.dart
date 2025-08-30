import 'dart:math';

import 'package:bettery_warranty/view/pending_battery_table_widget/tableBox.dart';
import 'package:bettery_warranty/view/loginUI/login%20utils/myButton.dart';
import 'package:bettery_warranty/view/parent_screen/parent_screen.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:bettery_warranty/view_model/registerReq_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class Pendingscreen extends StatelessWidget {
  const Pendingscreen({super.key});

  // static DataColumn datacolumn(
  //     {required int index, BuildContext? context, String? name}) {
  //   return DataColumn(
  //       label: Container(
  //     // width: index == 1
  //     //     ? 28
  //     //     : index == 2 || index == 3
  //     //         ? 107
  //     //         : 73,
  //     padding: EdgeInsets.all(6),
  //     child: Text(
  //       name!,
  //       style: Theme.of(context!).textTheme.bodyMedium?.copyWith(
  //             fontSize: 12.sp,
  //             color: Color(0xFF4A4C56),
  //             fontWeight: FontWeight.w400,
  //           ),
  //       maxLines: 2,
  //       softWrap: true,
  //     ),
  //   ));
  // }
  //
  // static DataCell datacell(BuildContext context,
  //     {required int index, String? name, bool isStatus = false, Color? color}) {
  //   if (isStatus) {
  //     return DataCell(Row(
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       spacing: 6.w,
  //       children: [
  //         Align(
  //           alignment: Alignment.centerLeft,
  //           child: Container(
  //             width: 6,
  //             height: 6,
  //             decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  //           ),
  //         ),
  //         Align(
  //           alignment: Alignment.centerLeft,
  //           child: Text(
  //             name ?? "",
  //             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
  //                 color: color, fontSize: 12.sp, fontWeight: FontWeight.w500),
  //           ),
  //         ),
  //       ],
  //     ));
  //   } else {
  //     return DataCell(
  //       Container(
  //         // width: index == 1
  //         //     ? 28
  //         //     : index == 2 || index == 3
  //         //         ? 107
  //         //         : 73,
  //         //  height: 70,
  //         padding: EdgeInsets.all(8),
  //         child: Text(
  //           name ?? "",
  //           style: Theme.of(context)
  //               .textTheme
  //               .bodyMedium
  //               ?.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w600),
  //         ),
  //       ),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SingleChildScrollView(
            child:
                Column(mainAxisAlignment: MainAxisAlignment.start, children: [
              SizedBox(height: 70.h),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Demande d'enregistrement",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Color(0xFF1D1F2C),
                      fontSize: 20,
                      fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(
                height: 24.h,
              ),
              Consumer<HomeScreenProvider>(
                  builder: (_, homeScreenProvider, child) {
                final dataList = homeScreenProvider
                        .allRegisteredBatteryList?.batteries
                        ?.where((item) => item.status == "PENDING")
                        .toList() ??
                    [];
                return deviceWidth < 390
                    ? SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: PendingBatteryTable(
                          dataList: dataList,
                        ),
                      )
                    : FittedBox(
                        child: PendingBatteryTable(
                          dataList: dataList,
                        ),
                      );
              }),
              SizedBox(
                height: 42.h,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ParentScreens(),
                    ),
                  );
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: Color(0xFFE11E1B),
                    border: Border.all(
                      color: Color(0xFFE11E1B),
                      width: 1.5, // Border width
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10.w,
                    children: [
                      Text("Aller à l'accueil",
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                  color: Color(0XFFFFFFFF),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.sp)),
                      Image.asset(
                        'assets/icons/home_04.png',
                        width: 24.w,
                        height: 24.h,
                        fit: BoxFit.contain,
                      )
                    ],
                  ),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
