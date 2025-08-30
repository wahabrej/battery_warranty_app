import 'dart:io';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bettery_warranty/view_model/batter_warranty_validation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../model/registered_battery_model.dart';
import '../../../utils/route_name.dart';
import '../../../utils/utils.dart';
import '../../../view_model/battary_detail_provider.dart';
import '../../../view_model/home_screen_provider.dart';

class RegistrationContainerOfWarrantyValidation extends StatelessWidget {
  RegistrationContainerOfWarrantyValidation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 335.w,
      padding:
          EdgeInsets.only(left: 16.w, right: 16.w, top: 10.h, bottom: 10.h),
      decoration: BoxDecoration(
          color: Color(0xFFF6F8FA), borderRadius: BorderRadius.circular(10)),
      child: Column(
        spacing: 5.h,
        children: [
          Consumer3<BatteryWarrantyValidationProvider, HomeScreenProvider,
                  BatteryDetailsProvider>(
              builder: (_, warrantyValidationProvider, homeScreenProvider,
                  batteryDetailsProvider, child) {
            if (batteryDetailsProvider.batteryToShow != null) {
              warrantyValidationProvider.onAlreadySelectedBattery(
                  batteryDetailsProvider.batteryToShow);
            }
            return batteryDetailsProvider.batteryToShow == null
                ? Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Numéro de série*",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Color(0XFF1D1F2C),
                                  ),
                        ),
                      ),
                      // Consumer2<BatteryWarrantyValidationProvider,
                      //         HomeScreenProvider>(
                      //     builder: (context, warrantyValidationProvider,
                      //         homeScreenProvider, child) {
                      //   return
                      CustomDropdown(
                        controller:
                            warrantyValidationProvider.dropdownController,
                        decoration: CustomDropdownDecoration(
                          hintStyle:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                          listItemStyle:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                        ),
                        maxlines: 2,
                        overlayHeight: 300.h,
                        hintText: 'Select battery name',
                        items: homeScreenProvider.approvedBatteryList
                            ?.map(
                              (item) => '${item.name} - ${item.serialNumber}',
                            )
                            .toList(),
                        // initialItem: homeScreenProvider.batteryList[0],
                        onChanged: (value) {
                          String splitedString =
                              value.toString().split(' - ').last;
                          debugPrint("\n value : $splitedString");
                          warrantyValidationProvider
                              .onSelectDropDown(splitedString);
                        },
                      ),
                      // ;
                      // }),
                    ],
                  )
                : Column(
                    spacing: 6.h,
                    children: [
                      Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Serial Number*")),
                      Container(
                        width: 320,
                        padding: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: Colors.white,
                          border: Border.all(
                            color: Color(0xffD0D5DD),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          batteryDetailsProvider.batteryToShow?.serialNumber ??
                              "",
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Color(0xff1D1F2C),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                        ),
                      )
                    ],
                  );
          }),
          SizedBox(
            height: 5.h,
          ),
          Container(
            width: 303.w,
            height: 200.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.grey.withOpacity(0.5),
              ),
            ),
            child: Consumer<BatteryWarrantyValidationProvider>(
                builder: (_, warrantyValidationProvider, child) {
              return warrantyValidationProvider.image == null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 5.h,
                      children: [
                        Text(
                          "Téléchargez l'image ici",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w500),
                        ),
                        GestureDetector(
                          onTap: () {
                            Utils.customImagePickerOption(
                              context: context,
                              providerClassInstances:
                                  warrantyValidationProvider,
                            );
                            debugPrint("Image picker");
                          },
                          child: Container(
                            width: 196.w,
                            padding: EdgeInsets.only(
                                left: 10.w, right: 10.w, top: 8.h, bottom: 8.h),
                            decoration: BoxDecoration(
                              color: Color(0xFFF6F8FA),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Column(
                              spacing: 8.h,
                              children: [
                                Image.asset('assets/icons/document-upload.png'),
                                Text(
                                  "Cliquez pour\ntélécharger le fichier",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: Colors.black87,
                                          fontWeight: FontWeight.w600),
                                  textAlign: TextAlign.center,
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    )
                  : Center(
                      child: Image.file(
                        File(warrantyValidationProvider.image!.path),
                        fit: BoxFit.cover,
                      ),
                    );
            }),
          ),
          SizedBox(
            height: 5.h,
          ),
          Consumer<BatteryWarrantyValidationProvider>(
            builder: (_, warrantyValidationProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CheckboxTheme(
                    data: CheckboxThemeData(
                      visualDensity: VisualDensity.comfortable,
                      // Reduces internal padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                        side: BorderSide(
                          color: Colors.red,
                          width: 2,
                        ), // Border color
                      ),
                    ),
                    child: Checkbox(
                      side: BorderSide(
                        color: Color(0xffD0D5DD),
                      ),
                      value: warrantyValidationProvider.isAcceptTerms,
                      onChanged: (_) {
                        warrantyValidationProvider.onAcceptTerms();
                      },
                      activeColor: Colors.red.withOpacity(0.1),
                      checkColor: Colors.red,
                    ),
                  ),
                  Text(
                    "J'accepte les termes et conditions.",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Color(0xff1D1F2C),
                          fontWeight: FontWeight.w400,
                        ),
                    maxLines: 2,
                    softWrap: true,
                  )
                ],
              );
            },
          ),
          Consumer<BatteryWarrantyValidationProvider>(
              builder: (_, warrantyValidationProvider, child) {
            return warrantyValidationProvider.isButtonLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: Colors.blue,
                    ),
                  )
                : ValueListenableBuilder<bool>(
                    valueListenable: context
                        .read<BatteryWarrantyValidationProvider>()
                        .canSubmit,
                    builder: (cntxt, canSubmit, child) {
                      return GestureDetector(
                        onTap: !canSubmit
                            ? () {}
                            : () async {
                                if (warrantyValidationProvider
                                            .selectedBattery !=
                                        null &&
                                    warrantyValidationProvider.image != null) {
                                  await warrantyValidationProvider
                                      .onRequestSubmit();
                                  if (warrantyValidationProvider
                                      .isSuccessfullySubmitToApi) {
                                    Navigator.pushNamed(context,
                                        '/${RouteName.successfulPopupScreen}');
                                  }
                                } else {
                                  Utils.showToast(
                                      message: "Failed!",
                                      backgroundColor: Colors.red);
                                }
                              },
                        child: Container(
                          width: 303.w,
                          height: 56.h,
                          decoration: BoxDecoration(
                              color: !canSubmit
                                  ? Colors.grey.withOpacity(0.3)
                                  : Color(0xFFE11E1B),
                              borderRadius: BorderRadius.circular(10.r)),
                          child: Center(
                            child: Text(
                              "Soumettre",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: !canSubmit
                                          ? Colors.black54
                                          : Colors.white,
                                      fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      );
                    });
          }),
        ],
      ),
    );
  }
}
