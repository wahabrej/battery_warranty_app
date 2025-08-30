import 'package:bettery_warranty/model/notification_model.dart';
import 'package:bettery_warranty/utils/animated_progressbar.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/battary_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../view_model/notification_provider.dart';

class NotificationDetailsScreen extends StatelessWidget {
  //final  data;

  //const NotificationDetailsScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                        color: Color(0xFFF6F8FA), shape: BoxShape.circle),
                    child: Center(
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Consumer<NotificationProvider>(
                    builder: (_, notificationProvider, child) {
                  return Text(
                    notificationProvider
                            .notificationsToShowDetails?.data?.burryy ??
                        "...",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: 20.sp,
                          color: Color(0xff1D1F2C),
                          fontWeight: FontWeight.w600,
                        ),
                  );
                }),
                SizedBox(height: 8.h),
                Consumer<NotificationProvider>(
                    builder: (_, notificationProvider, child) {
                  return Text(
                    notificationProvider.notificationsToShowDetails?.message ??
                        "---",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14.sp,
                          color: Color(0xff4A4C56),
                          fontWeight: FontWeight.w400,
                        ),
                  );
                }),
                SizedBox(height: 36.h),
                Consumer<NotificationProvider>(
                    builder: (_, notificationProvider, child) {
                  return Text(
                    notificationProvider
                            .notificationsToShowDetails?.data?.batteryName ??
                        "---",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: 20.sp,
                          color: Color(0xff1D1F2C),
                          fontWeight: FontWeight.w600,
                        ),
                  );
                }),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Text(
                      "Numéro de série :  ",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14.sp,
                            color: Color(0xff4A4C56),
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    Consumer<NotificationProvider>(
                        builder: (_, notificationProvider, child) {
                      return Text(
                        notificationProvider.notificationsToShowDetails?.data
                                ?.serialNumber ??
                            "",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14.sp,
                            color: Color(0xff1D1F2C),
                            fontWeight: FontWeight.w500),
                      );
                    }),
                  ],
                ),
                // SizedBox(height: 8.h),
                // Row(
                //   children: [
                //     Text(
                //       "Date d'émission :  ",
                //       style: Theme.of(context).textTheme.bodySmall?.copyWith(
                //           fontSize: 14.sp,
                //           color: Color(0xff4A4C56),
                //           fontWeight: FontWeight.w400),
                //     ),
                //     Consumer<NotificationProvider>(
                //         builder: (_, notificationProvider, child) {
                //           return Text(
                //             notificationProvider.notificationsToShowDetails?.data???
                //                 "",
                //             style: Theme.of(context).textTheme.bodySmall?.copyWith(
                //                 fontSize: 14.sp,
                //                 color: Color(0xff1D1F2C),
                //                 fontWeight: FontWeight.w400),
                //           );
                //         }),
                //   ],
                // ),
                // Text(
                //   "Date d'émission :  01 Jan 2025",
                //   style: Theme.of(context).textTheme.bodySmall?.copyWith(
                //       fontSize: 14.sp,
                //       color: Color(0xff4A4C56),
                //       fontWeight: FontWeight.w900),
                // ),
                SizedBox(height: 15.h),
                Consumer<NotificationProvider>(
                    builder: (_, notificationProvider, child) {
                  return notificationProvider
                              .notificationsToShowDetails?.data?.batteryImage !=
                          null
                      ? Center(
                          child: Image.network(
                            width: 300,
                            height: 280,
                            fit: BoxFit.cover,
                            notificationProvider.notificationsToShowDetails!
                                .data!.batteryImage!,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null)
                                return child; // Image is fully loaded
                              return Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes !=
                                          null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          (loadingProgress.expectedTotalBytes ??
                                              1)
                                      : null,
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(Icons
                                  .error); // Show an error icon if the image fails to load
                            },
                          ),
                        )
                      : Image.asset('assets/images/motor.png');
                }),
                SizedBox(height: 24.h),
                //SizedBox(height: 5.h),

                Consumer<NotificationProvider>(
                    builder: (context, notificationProvider, child) {
                  return notificationProvider
                              .notificationsToShowDetails?.eventType ==
                          "BATTERY_APPROVED"
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Garantie restante",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                      fontSize: 14.sp,
                                      color: Color(0xff000000),
                                      fontWeight: FontWeight.w500),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "${notificationProvider.notificationsToShowDetails?.warrantyLeft?.month ?? 0}"
                              " mois ${notificationProvider.notificationsToShowDetails?.warrantyLeft?.day ?? 0} jours",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                      fontSize: 14.sp,
                                      color: Color(0xffE11E1B),
                                      fontWeight: FontWeight.w500),
                            ),
                            SizedBox(height: 10.h),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: AnimatedProgressBar(
                                barWidth: 350,
                                completedValue: notificationProvider
                                        .notificationsToShowDetails
                                        ?.warrantyLeft
                                        ?.percentage
                                        ?.toDouble() ??
                                    100,
                                totalValue: 100,
                              ),
                            ),
                          ],
                        )
                      : SizedBox();
                }),

                SizedBox(height: 36.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
