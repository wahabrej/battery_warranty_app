import 'package:bettery_warranty/model/registered_battery_model.dart';
import 'package:bettery_warranty/utils/animated_progressbar.dart';
import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../view_model/battary_detail_provider.dart';
import '../contact_as_footer/contact_as_footer.dart';

class BatteryScreen extends StatelessWidget {
  const BatteryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeScreenProvider = context.watch<HomeScreenProvider>();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            //vertical: 20.h
          ),
          child: RefreshIndicator(
            onRefresh: () async {
              await context
                  .read<HomeScreenProvider>()
                  .fetchAllRegisteredBattery();
            },
            color: Color(0xff141416),
            child: ListView(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: homeScreenProvider.isComeFromHomeScreen ? 0 : 20.h,
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "Tous les batteries enregistrées",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontSize: 20.sp,
                        color: Color(0xff1D1F2C),
                        fontWeight: FontWeight.w900),
                  ),
                ),
                SizedBox(
                  height: 24.h,
                ),
                homeScreenProvider.approvedBatteryList == null ||
                        homeScreenProvider.approvedBatteryList!.isEmpty
                    ? Center(
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 15.h,
                          ),
                          child: Text(
                            "Empty!",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.black54,
                                ),
                          ),
                        ),
                      )
                    : ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount:
                            homeScreenProvider.approvedBatteryList!.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          Batteries battery =
                              homeScreenProvider.approvedBatteryList![index];

                          return Container(
                            width: 335.w,
                            padding: EdgeInsets.all(10.r),
                            margin: EdgeInsets.only(bottom: 10.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: Colors.grey.withOpacity(0.4),
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    //  spacing: 10.h,
                                    children: [
                                      Text(
                                        battery.name ?? "No name",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600),
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Text(
                                        "Serial No.",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                                color: Color(0XFF1D1F2C),
                                                fontWeight: FontWeight.w500),
                                      ),
                                      Text(
                                        battery.serialNumber ?? "XX-XX-XX-XX",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: Color(0XFF1D1F2C),
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          debugPrint("pressed");
                                          context
                                              .read<BatteryDetailsProvider>()
                                              .setBattery(battery);
                                          debugPrint(
                                              "\nWant to request for warranty for $battery\n\n");
                                          Navigator.pushNamed(context,
                                              '/${RouteName.viewDetailsOfBatteryScreen}');
                                        },
                                        child: Text(
                                          "Voir les détails",
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14.sp,
                                            color: Colors.black54,
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: Colors.black54,
                                          ),
                                          maxLines: 1,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    spacing: 10.h,
                                    children: [
                                      Text(
                                        "Garantie restante",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        "${battery.warrantyLeft?.month ?? 0} mois ${battery.warrantyLeft?.day ?? 0} jours",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                                color: Colors.black54,
                                                fontWeight: FontWeight.w600),
                                      ),

                                      AnimatedProgressBar(
                                        barWidth: 152,
                                        totalValue: 100,
                                        completedValue: battery
                                                .warrantyLeft?.percentage
                                                ?.toDouble() ??
                                            0,
                                      )

                                      //
                                      // homeScreenProvider.battery.isNotEmpty ?
                                      // AnimatedProgressBar(
                                      //   barWidth: 152,
                                      //   totalValue: 12,
                                      //   completedValue:
                                      //   homeScreenProvider.battery["remainingWarranty"]
                                      // )
                                      // :
                                      // AnimatedProgressBar(
                                      //   barWidth: 152,
                                      //   totalValue: 12,
                                      //   completedValue:0,
                                      // )
                                      //   ,
                                      // Stack(
                                      //   children: [
                                      //     Container(
                                      //       width: 152.w,
                                      //       height: 16.h,
                                      //       decoration: BoxDecoration(
                                      //           color: Colors.grey.withOpacity(0.3),
                                      //           borderRadius: BorderRadius.circular(10.r)
                                      //       ),
                                      //     ),
                                      //     Container(
                                      //       width: 130.w,
                                      //       height: 16.h,
                                      //       decoration: BoxDecoration(
                                      //           color: Color(0xFF72CE9D),
                                      //           borderRadius: BorderRadius.circular(10.r)
                                      //       ),
                                      //     ),
                                      //
                                      //   ],
                                      // )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                SizedBox(
                  height: 100.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
