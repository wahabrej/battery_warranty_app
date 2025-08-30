import 'package:bettery_warranty/view/notification/notification_details_screen.dart';
import 'package:bettery_warranty/view_model/notification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../contact_as_footer/contact_as_footer.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (mounted) {
  //       context.read<NotificationProvider>().fetchNotification();
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await context.read<NotificationProvider>().fetchNotification();
          },
          color: Color(0xff141416),
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 24.h),

            ///crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(width: 16.w, height: 20.h),
                  Text(
                    "Notification",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontSize: 20.sp,
                        color: Color(0xff141416),
                        fontWeight: FontWeight.w900),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Consumer<NotificationProvider>(
                  builder: (_, notificationProvider, child) {
                return notificationProvider.notification?.notifications ==
                            null ||
                        notificationProvider
                            .notification!.notifications!.isEmpty
                    ? Center(
                        child: Text(
                          "Empty!",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.black54,
                                  ),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount:
                            notificationProvider.notification?.notifications !=
                                    null
                                ? notificationProvider
                                    .notification?.notifications?.length
                                : 0,
                        itemBuilder: (context, index) {
                          final notification = notificationProvider
                              .notification?.notifications?[index];
                          return GestureDetector(
                            onTap: () async {
                              await notificationProvider.onRead(
                                  notificationId: notification!.id!.toInt());
                              context
                                  .read<NotificationProvider>()
                                  .fetchNotification();
                              context
                                  .read<NotificationProvider>()
                                  .setNotificationToShow(notification);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      NotificationDetailsScreen(
                                          //   data: notification,
                                          ),
                                ),
                              );
                            },
                            child: Container(
                              width: 332.w,
                              // height:106.h ,
                              margin: EdgeInsets.only(bottom: 10.h),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 24.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(
                                  color: Color(0xffECEFF3),
                                  width: 1.w,
                                ),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 24.w,
                                    height: 24.h,
                                    child: Stack(
                                      children: [
                                        ClipOval(
                                          child: Image.asset(
                                            'assets/icons/notification_fill.png',
                                            width: 24.w,
                                            height: 24.h,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        Positioned(
                                          left: 12.w,
                                          top: 1.h,
                                          width: 8.w,
                                          height: 8.h,
                                          //alignment: Alignment.topRight,
                                          child: Container(
                                            width: 7.w,
                                            height: 7.h,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color:
                                                  notification?.isRead == true
                                                      ? Color(0XFFE9E9EA)
                                                      : Color(0XFFFF4D4D),
                                              border: Border.all(
                                                color: Colors.white,
                                                // strokeAlign: 2,
                                                width: 0.w,
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 22.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              DateFormat('dd-MM-yy (hh:mm a)')
                                                  .format(
                                                DateTime.parse(
                                                  notification?.createdAt ??
                                                      DateTime.now().toString(),
                                                ),
                                              ),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                      fontSize: 10.sp,
                                                      color: Color(0xff777E90),
                                                      fontWeight:
                                                          FontWeight.w900),
                                            ),
                                            Spacer(),
                                            Container(
                                              padding: EdgeInsets.all(8.r),
                                              decoration: BoxDecoration(
                                                color: const Color(0xffF6F8FA),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Image.asset(
                                                'assets/icons/arrow_right.png',
                                                width: 18,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          "Administrateur",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  fontSize: 14.sp,
                                                  color: Color(0xff141416),
                                                  fontWeight: FontWeight.w500),
                                          maxLines: 2,
                                        ),
                                        SizedBox(height: 8.h),
                                        Text(
                                          notification?.message ?? "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  fontSize: 14.sp,
                                                  color: Color(0xff777E90),
                                                  fontWeight: FontWeight.w400),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
              }),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }
}
