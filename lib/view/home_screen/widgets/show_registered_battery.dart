import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../model/registered_battery_model.dart';
import '../../../utils/animated_progressbar.dart';
import '../../../utils/route_name.dart';
import '../../../view_model/battary_detail_provider.dart';
import '../../pending_battery_table_widget/tableBox.dart';

class ShowRegisteredBattery extends StatelessWidget {
  const ShowRegisteredBattery({super.key});

  DataColumn dataColumn(
      {required int index,
      required BuildContext context,
      required String text}) {
    return DataColumn(
      label: Center(
        child: Container(
          width: index == 1
              ? 28
              : index == 2 || index == 3
                  ? 107
                  : 73,
          //   height: 25,
          padding: EdgeInsets.all(6),
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF4A4C56),
                ),
            maxLines: 2,
            softWrap: true,
          ),
        ),
      ),
    );
  }

  DataCell dataCell(
      {required int index,
      required BuildContext context,
      required String text,
      Color? color}) {
    return DataCell(Center(
      child: Container(
        width: index == 1
            ? 28
            : index == 2 || index == 3
                ? 107
                : 73,
        //  height: 70,
        padding: EdgeInsets.all(8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            color != null
                ? Expanded(
                    flex: 1,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration:
                            BoxDecoration(shape: BoxShape.circle, color: color),
                      ),
                    ),
                  )
                : SizedBox(),
            SizedBox(
              width: 2.w,
            ),
            Expanded(
              flex: 4,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: color ?? Color(0xFF1D1F2C),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500),
                  maxLines: 2,
                  softWrap: true,
                  textAlign: TextAlign.left,
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    //final homeScreenProvider = context.watch<HomeScreenProvider>();
    // final batteryDetailsScreenProvider =
    //     context.watch<BatteryDetailsProvider>();
    debugPrint("Re building show registered battery widget ...");
    final deviceWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        // Row(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     Expanded(
        //       child: Align(
        //         alignment: Alignment.centerLeft,
        //         child: Text(
        //           "Batterie\nenregistrée",
        //           style: Theme.of(context).textTheme.headlineMedium?.copyWith(
        //                 fontSize: 20.sp,
        //                 fontWeight: FontWeight.w600,
        //               ),
        //         ),
        //       ),
        //     ),
        //     SizedBox(
        //       width: 5.w,
        //     ),
        //     // GestureDetector(
        //     //   onTap: () {
        //     //     context.read<HomeScreenProvider>().setComeFromHomeScreen(true);
        //     //     Navigator.pushNamed(context, '/${RouteName.battaryScreen}');
        //     //   },
        //     //   child: Text(
        //     //     "Voir tout",
        //     //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        //     //           color: Color(0XFF777980),
        //     //           fontSize: 16.sp,
        //     //           decoration: TextDecoration.underline,
        //     //           decorationColor: Color(0XFF777980),
        //     //         ),
        //     //   ),
        //     // )
        //   ],
        // ),
        // SizedBox(height: 10.h),
        Consumer<HomeScreenProvider>(builder: (_, homeScreenProvider, child) {
          return homeScreenProvider.allRegisteredBatteryList?.batteries ==
                      null ||
                  homeScreenProvider.allRegisteredBatteryList!.batteries!
                      .where((battery) => battery.status == "PENDING")
                      .isEmpty
              ? SizedBox()
              : Column(
                  children: [
                    SizedBox(
                      height: 50.h,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Batterie\nenregistrée",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    deviceWidth < 390
                        ? SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: PendingBatteryTable(
                              dataList: homeScreenProvider
                                      .allRegisteredBatteryList?.batteries
                                      ?.where(
                                          (item) => item.status == "PENDING")
                                      .toList() ??
                                  [],
                            ),
                          )
                        : FittedBox(
                            child: PendingBatteryTable(
                              dataList: homeScreenProvider
                                      .allRegisteredBatteryList?.batteries
                                      ?.where(
                                          (item) => item.status == "PENDING")
                                      .toList() ??
                                  [],
                            ),
                          )
                    // Container(
                    //   width: 335.w,
                    //   padding: EdgeInsets.all(10.r),
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(8.r),
                    //     border: Border.all(
                    //       color: Color(0xffE9E9EA),
                    //     ),
                    //   ),
                    //   child: SingleChildScrollView(
                    //     scrollDirection: Axis.horizontal,
                    //     child: DataTable(
                    //       columns: <DataColumn>[
                    //         dataColumn(index: 1, context: context, text: "#"),
                    //         dataColumn(
                    //             index: 2,
                    //             context: context,
                    //             text: "Nom de la batterie"),
                    //         dataColumn(
                    //             index: 3,
                    //             context: context,
                    //             text: "Numéro de série."),
                    //         dataColumn(
                    //             index: 4, context: context, text: "Statut"),
                    //         //
                    //         // // DataColumn(
                    //         // //   label: Expanded(
                    //         // //     child: Text(
                    //         // //       '#',
                    //         // //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    //         // //             fontSize: 12.sp,
                    //         // //             fontWeight: FontWeight.w400,
                    //         // //             color: Color(0xFF4A4C56),
                    //         // //           ),
                    //         // //     ),
                    //         // //   ),
                    //         // // ),
                    //         // DataColumn(
                    //         //   label: Expanded(
                    //         //     child: Text(
                    //         //       'Nom de la batterie',
                    //         //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    //         //             fontSize: 12.sp,
                    //         //             fontWeight: FontWeight.w400,
                    //         //             color: Color(0xFF4A4C56),
                    //         //           ),
                    //         //     ),
                    //         //   ),
                    //         // ),
                    //         // DataColumn(
                    //         //   label: Expanded(
                    //         //     child: Text(
                    //         //       'Numéro de série.',
                    //         //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    //         //             fontSize: 12.sp,
                    //         //             fontWeight: FontWeight.w400,
                    //         //             color: Color(0xFF4A4C56),
                    //         //           ),
                    //         //     ),
                    //         //   ),
                    //         // ),
                    //         // DataColumn(
                    //         //   label: Expanded(
                    //         //     child: Text(
                    //         //       'Statut',
                    //         //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    //         //             fontSize: 12.sp,
                    //         //             fontWeight: FontWeight.w400,
                    //         //             color: Color(0xFF4A4C56),
                    //         //           ),
                    //         //     ),
                    //         //   ),
                    //         // ),
                    //       ],
                    //       rows: homeScreenProvider
                    //           .allRegisteredBatteryList!.batteries!
                    //           .where((item) => item.status == "PENDING")
                    //           .toList()
                    //           .asMap()
                    //           .map(
                    //             (index, battery) => MapEntry(
                    //                 index,
                    //                 DataRow(
                    //                   cells: <DataCell>[
                    //                     dataCell(
                    //                       index: 1,
                    //                       context: context,
                    //                       text: (index + 1).toString(),
                    //                     ),
                    //                     dataCell(
                    //                       index: 2,
                    //                       context: context,
                    //                       text: battery.name ?? "",
                    //                     ),
                    //                     dataCell(
                    //                       index: 3,
                    //                       context: context,
                    //                       text: battery.serialNumber ?? "",
                    //                     ),
                    //                     dataCell(
                    //                         index: 4,
                    //                         context: context,
                    //                         text: "En attente" ?? "",
                    //                         color:
                    //                             // battery.status == "PENDING" ?
                    //                             Color(0xFFF9700E)),
                    //
                    //                     // DataCell(Text((index + 1).toString())),
                    //                     // DataCell(Text(battery.name ?? "")),
                    //                     // DataCell(Text(battery.serialNumber ?? "")),
                    //                     // DataCell(Text(battery.status ?? "")),
                    //                   ],
                    //                 )),
                    //           )
                    //           .values
                    //           .toList(),
                    //       columnSpacing: 0,
                    //       // dataRowMaxHeight: 56.0,
                    //
                    //       border: TableBorder(
                    //         // horizontalInside: BorderSide(
                    //         //   color: Color(0xffE9E9EA),
                    //         //   width: 1,
                    //         // ),
                    //         // Row border
                    //         verticalInside: BorderSide(
                    //           color: Color(0xffE9E9EA),
                    //           width: 1,
                    //         ), // Column border
                    //       ),
                    //       // decoration: BoxDecoration(border: Border.s),
                    //     ),
                    //   ),
                    // ),
                  ],
                );
          // homeScreenProvider.approvedBatteryList == null ||
          //       homeScreenProvider.approvedBatteryList!.isEmpty
          //   ? Container(
          //       width: 335.w,
          //       //height: 180.h,
          //       padding: EdgeInsets.all(10.r),
          //       decoration: BoxDecoration(
          //         color: Colors.white,
          //         border: Border.all(
          //           color: Colors.grey.withOpacity(0.4),
          //         ),
          //         borderRadius: BorderRadius.circular(10.r),
          //       ),
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Expanded(
          //             child: Column(
          //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               //  spacing: 10.h,
          //               children: [
          //                 Text(
          //                   "Numéro de série de la batterie.",
          //                   style: Theme.of(context)
          //                       .textTheme
          //                       .bodySmall
          //                       ?.copyWith(
          //                           color: Colors.black,
          //                           fontWeight: FontWeight.w600),
          //                 ),
          //                 SizedBox(
          //                   height: 10.h,
          //                 ),
          //                 Text(
          //                   "Moto",
          //                   style: Theme.of(context)
          //                       .textTheme
          //                       .bodyMedium
          //                       ?.copyWith(
          //                           color: Colors.black,
          //                           fontWeight: FontWeight.w500),
          //                 ),
          //                 Text(
          //                   "XX-XX-XX-XX",
          //                   style: Theme.of(context)
          //                       .textTheme
          //                       .bodyMedium
          //                       ?.copyWith(
          //                         color: Colors.black,
          //                         fontWeight: FontWeight.w500,
          //                       ),
          //                 ),
          //                 SizedBox(
          //                   height: 10.h,
          //                 ),
          //                 GestureDetector(
          //                   onTap: () {
          //                     debugPrint("pressed");
          //
          //                     // if (batteryDetailsScreenProvider.batteryToShow.isNotEmpty) {
          //                     //   Navigator.pushNamed(context,
          //                     //       '/${RouteName.viewDetailsOfBatteryScreen}');
          //                     // }
          //                   },
          //                   child: Text(
          //                     "Voir les détails",
          //                     style: GoogleFonts.inter(
          //                       fontWeight: FontWeight.w400,
          //                       fontSize: 14.sp,
          //                       color: Colors.black54,
          //                       decoration: TextDecoration.underline,
          //                       decorationColor: Colors.black54,
          //                     ),
          //                     maxLines: 1,
          //                   ),
          //                 )
          //               ],
          //             ),
          //           ),
          //           SizedBox(
          //             width: 20.w,
          //           ),
          //           Expanded(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               mainAxisAlignment: MainAxisAlignment.start,
          //               spacing: 10.h,
          //               children: [
          //                 Text(
          //                   "Garantie restante",
          //                   style: Theme.of(context)
          //                       .textTheme
          //                       .bodyMedium
          //                       ?.copyWith(
          //                           color: Colors.black,
          //                           fontWeight: FontWeight.w600),
          //                 ),
          //                 Text(
          //                   Utils.formatToMonthsAndDays(0),
          //                   style: Theme.of(context)
          //                       .textTheme
          //                       .bodyMedium
          //                       ?.copyWith(
          //                           color: Colors.black54,
          //                           fontWeight: FontWeight.w600),
          //                 ),
          //                 AnimatedProgressBar(
          //                   barWidth: 152,
          //                   totalValue: 12,
          //                   completedValue: 0,
          //                 )
          //               ],
          //             ),
          //           ),
          //         ],
          //       ),
          //     )
          //   : ListView.builder(
          //       physics: NeverScrollableScrollPhysics(),
          //       itemCount: homeScreenProvider.approvedBatteryList!.length >= 3
          //           ? 3
          //           : homeScreenProvider.approvedBatteryList!.length,
          //       shrinkWrap: true,
          //       itemBuilder: (context, index) {
          //         Batteries battery =
          //             homeScreenProvider.approvedBatteryList![index];
          //         return Container(
          //           width: 335.w,
          //           padding: EdgeInsets.all(10.r),
          //           margin: EdgeInsets.only(bottom: 10.h),
          //           decoration: BoxDecoration(
          //             color: Colors.white,
          //             border: Border.all(
          //               color: Colors.grey.withOpacity(0.4),
          //             ),
          //             borderRadius: BorderRadius.circular(10.r),
          //           ),
          //           child: Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               Expanded(
          //                 child: Column(
          //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   //  spacing: 10.h,
          //                   children: [
          //                     Text(
          //                       battery.name ?? "No name",
          //                       style: Theme.of(context)
          //                           .textTheme
          //                           .bodySmall
          //                           ?.copyWith(
          //                               color: Colors.black,
          //                               fontWeight: FontWeight.w600),
          //                     ),
          //                     SizedBox(
          //                       height: 10.h,
          //                     ),
          //                     Text(
          //                       "Serial No.",
          //                       style: Theme.of(context)
          //                           .textTheme
          //                           .bodyMedium
          //                           ?.copyWith(
          //                               color: Color(0XFF1D1F2C),
          //                               fontWeight: FontWeight.w500),
          //                     ),
          //                     Text(
          //                       battery.serialNumber ?? "XX-XX-XX-XX",
          //                       style: Theme.of(context)
          //                           .textTheme
          //                           .bodyMedium
          //                           ?.copyWith(
          //                             color: Color(0XFF1D1F2C),
          //                             fontWeight: FontWeight.w500,
          //                           ),
          //                     ),
          //                     SizedBox(
          //                       height: 10.h,
          //                     ),
          //                     GestureDetector(
          //                       onTap: () {
          //                         debugPrint("pressed");
          //                         context
          //                             .read<BatteryDetailsProvider>()
          //                             .setBattery(battery);
          //                         Navigator.pushNamed(context,
          //                             '/${RouteName.viewDetailsOfBatteryScreen}');
          //                       },
          //                       child: Text(
          //                         "Voir les détails",
          //                         style: GoogleFonts.inter(
          //                           fontWeight: FontWeight.w400,
          //                           fontSize: 14.sp,
          //                           color: Colors.black54,
          //                           decoration: TextDecoration.underline,
          //                           decorationColor: Colors.black54,
          //                         ),
          //                         maxLines: 1,
          //                       ),
          //                     )
          //                   ],
          //                 ),
          //               ),
          //               SizedBox(
          //                 width: 20.w,
          //               ),
          //               Expanded(
          //                 child: Column(
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   mainAxisAlignment: MainAxisAlignment.start,
          //                   spacing: 10.h,
          //                   children: [
          //                     Text(
          //                       "Garantie restante",
          //                       style: Theme.of(context)
          //                           .textTheme
          //                           .bodyMedium
          //                           ?.copyWith(
          //                               color: Colors.black,
          //                               fontWeight: FontWeight.w600),
          //                     ),
          //                     Text(
          //                       "${battery.warrantyLeft?.month} mois ${battery.warrantyLeft?.day} jours",
          //                       style: Theme.of(context)
          //                           .textTheme
          //                           .bodyMedium
          //                           ?.copyWith(
          //                               color: Colors.black54,
          //                               fontWeight: FontWeight.w600),
          //                     ),
          //
          //                     AnimatedProgressBar(
          //                       barWidth: 152,
          //                       totalValue: 100,
          //                       completedValue: battery
          //                               .warrantyLeft?.percentage
          //                               ?.toDouble() ??
          //                           0,
          //                     )
          //
          //                     //
          //                     // homeScreenProvider.battery.isNotEmpty ?
          //                     // AnimatedProgressBar(
          //                     //   barWidth: 152,
          //                     //   totalValue: 12,
          //                     //   completedValue:
          //                     //   homeScreenProvider.battery["remainingWarranty"]
          //                     // )
          //                     // :
          //                     // AnimatedProgressBar(
          //                     //   barWidth: 152,
          //                     //   totalValue: 12,
          //                     //   completedValue:0,
          //                     // )
          //                     //   ,
          //                     // Stack(
          //                     //   children: [
          //                     //     Container(
          //                     //       width: 152.w,
          //                     //       height: 16.h,
          //                     //       decoration: BoxDecoration(
          //                     //           color: Colors.grey.withOpacity(0.3),
          //                     //           borderRadius: BorderRadius.circular(10.r)
          //                     //       ),
          //                     //     ),
          //                     //     Container(
          //                     //       width: 130.w,
          //                     //       height: 16.h,
          //                     //       decoration: BoxDecoration(
          //                     //           color: Color(0xFF72CE9D),
          //                     //           borderRadius: BorderRadius.circular(10.r)
          //                     //       ),
          //                     //     ),
          //                     //
          //                     //   ],
          //                     // )
          //                   ],
          //                 ),
          //               ),
          //             ],
          //           ),
          //         );
          //       })
          //  ;
        }),
      ],
    );
  }
}
