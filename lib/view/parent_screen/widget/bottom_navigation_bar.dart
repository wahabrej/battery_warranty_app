import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:bettery_warranty/view_model/parent_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CustomBottomBar extends StatelessWidget {
  const CustomBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15.h, left: 15.w, right: 15.w),
      height: 72.h,
      width: 320.w,
      padding: EdgeInsets.only(left: 5.w, right: 5.w),
      decoration: BoxDecoration(
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.grey.withOpacity(0.1),
        //     spreadRadius: 7.r,
        //     offset: Offset(0, 6),
        //     blurRadius: 7,
        //   )
        // ],
        color: Color(0XFFF6F8FA),
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                context.read<ParentScreensProvider>().onSelectedIndex(0);
                context.read<HomeScreenProvider>().refreshPage();
              },
              child: Consumer<ParentScreensProvider>(
                  builder: (_, parentScreenProvider, child) {
                return Container(
                  // width: 88.w,
                  height: 56.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 31.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                    color: parentScreenProvider.selectedIndex == 0
                        ? Colors.white
                        : Colors.transparent,
                    boxShadow: parentScreenProvider.selectedIndex == 0
                        ? [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 1,
                              spreadRadius: 1,
                              // offset: Offset(0, 4),
                            )
                          ]
                        : [],
                  ),
                  child: Image.asset(
                    width: 18,
                    height: 20,
                    'assets/icons/home.png',
                    color: parentScreenProvider.selectedIndex == 0
                        ? Colors.red
                        : Colors.grey,
                    // fit: BoxFit.contain,
                    //fit: BoxFit.fitWidth,
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                context.read<ParentScreensProvider>().onSelectedIndex(1);
                context.read<HomeScreenProvider>().setComeFromHomeScreen(false);
              },
              child: Consumer<ParentScreensProvider>(
                  builder: (_, parentScreenProvider, child) {
                return Container(
                  // width: 88.w,
                  height: 56.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                    color: parentScreenProvider.selectedIndex == 1
                        ? Colors.white
                        : Colors.transparent,
                    boxShadow: parentScreenProvider.selectedIndex == 1
                        ? [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 1,
                              spreadRadius: 1,
                              // offset: Offset(0, 4),
                            )
                          ]
                        : [],
                  ),
                  child: Image.asset(
                    'assets/icons/share.png',
                    width: 15.w,
                    height: 20.h,
                    color: parentScreenProvider.selectedIndex == 1
                        ? Colors.red
                        : Colors.grey,
                    //  fit: BoxFit.cover,
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                context.read<ParentScreensProvider>().onSelectedIndex(2);
              },
              child: Consumer<ParentScreensProvider>(
                  builder: (_, parentScreenProvider, child) {
                return Container(
                  // width: 88.w,
                  height: 56.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                    color: parentScreenProvider.selectedIndex == 2
                        ? Colors.white
                        : Colors.transparent,
                    boxShadow: parentScreenProvider.selectedIndex == 2
                        ? [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 1,
                              spreadRadius: 1,
                              // offset: Offset(0, 4),
                            )
                          ]
                        : [],
                  ),
                  child: Image.asset(
                    'assets/icons/notification.png',
                    width: 16.w,
                    height: 20.h,
                    color: parentScreenProvider.selectedIndex == 2
                        ? Colors.red
                        : Colors.grey,
                    //fit: BoxFit.fitWidth,
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                context.read<ParentScreensProvider>().onSelectedIndex(3);
              },
              child: Consumer<ParentScreensProvider>(
                  builder: (_, parentScreenProvider, child) {
                return Container(
                  // width: 88.w,
                  height: 56.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                    color: parentScreenProvider.selectedIndex == 3
                        ? Colors.white
                        : Colors.transparent,
                    boxShadow: parentScreenProvider.selectedIndex == 3
                        ? [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 1,
                              spreadRadius: 1,
                              // offset: Offset(0, 4),
                            )
                          ]
                        : [],
                  ),
                  child: Image.asset(
                    width: 14.w,
                    height: 18.h,
                    'assets/icons/user.png',
                    //  width: 24.w,
                    // height: 24.h,
                    color: parentScreenProvider.selectedIndex == 3
                        ? Colors.red
                        : Colors.grey,
                    //fit: BoxFit.fitWidth,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
