import 'package:bettery_warranty/view/contact_as_footer/contact_as_footer.dart';
import 'package:bettery_warranty/view/home_screen/widgets/headers.dart';
import 'package:bettery_warranty/view/home_screen/widgets/registration_container.dart';
import 'package:bettery_warranty/view/home_screen/widgets/show_registered_battery.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../utils/route_name.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
          ),
          child: RefreshIndicator(
            color: Color(0xff141416),
            onRefresh: () async {
              await context
                  .read<HomeScreenProvider>()
                  .fetchAllRegisteredBattery();
              await context.read<HomeScreenProvider>().fetchBatteryList();
            },
            child: ListView(
              children: [
                SizedBox(
                  height: 45.h,
                ),
                HeadersOfHomeScreen(),
                SizedBox(
                  height: 15.h,
                ),
                RegistrationContainer(),

                ShowRegisteredBattery(),
                SizedBox(
                  height: 20.h,
                ),

                Container(
                  width: 335.w,
                  //  height: 255.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Stack(
                    children: [
                      Image.asset(
                        'assets/images/warranty_button_background.png',
                        fit: BoxFit.cover,
                        width: 335.w,
                        // height: 295.h,
                      ),
                      Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 5.h,
                          children: [
                            SizedBox(
                              height: 15.h,
                            ),
                            SizedBox(
                              width: 246.w,
                              height: 110.h,
                              child: Image.asset(
                                'assets/images/battery_image.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 29.w, right: 29.w),
                              margin: EdgeInsets.only(top: 5.h),
                              child: Text(
                                textAlign: TextAlign.center,
                                "Voulez-vous valider la garantie de\nvotre batterie ?",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontSize: 14.sp,
                                      color: Colors.white,
                                    ),
                                maxLines: 2,
                                softWrap: true,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context,
                                    '/${RouteName.batteryValidationScreen}');
                              },
                              child: Container(
                                //  width: 285.w,
                                height: 42.h,
                                margin: EdgeInsets.only(
                                    top: 10.h,
                                    bottom: 5.h,
                                    left: 16.w,
                                    right: 16.w),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 10.w,
                                    children: [
                                      Text(
                                        "Demander la garantie de la batterie",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: Color(0XFFA40200),
                                              fontSize: 14.sp,
                                            ),
                                        maxLines: 2,
                                        softWrap: true,
                                      ),
                                      Icon(
                                        Icons.arrow_forward_sharp,
                                        color: Color(0XFFA40200),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30.h,
                ),
                Center(child: ContactToCompany()),
                SizedBox(
                  height: 110,
                )
                // RequestWarrantyButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
