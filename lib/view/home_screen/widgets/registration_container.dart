import 'dart:io';
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../utils/utils.dart';

class RegistrationContainer extends StatefulWidget {
  RegistrationContainer({
    super.key,
  });

  @override
  State<RegistrationContainer> createState() => _RegistrationContainerState();
}

class _RegistrationContainerState extends State<RegistrationContainer> {
  late TextEditingController _serialNumberController;
  late FocusNode _serialNumberFocusNode;

  @override
  void initState() {
    _serialNumberController = TextEditingController();
    _serialNumberFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _serialNumberController.dispose();
    _serialNumberFocusNode.dispose();
    super.dispose();
  }

  // int i = 0;
  @override
  Widget build(BuildContext context) {
    debugPrint("Rebuilding registration container ...");

    return Container(
      width: 335.w,
      //   height: homeScreenProvider.isSuccessfullySubmitted ? 195 : 405.h,
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 16.h,
        bottom: 16.h,
      ),
      decoration: BoxDecoration(
        color: Color(0xFFF6F8FA),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Form(
        child: Column(
          spacing: 6.h,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Nom de la batterie*",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Color(0XFF1D1F2C),
                    ),
              ),
            ),
            //  SizedBox(height: 5.h,),
            // SizedBox(
            //   height: 2.h,
            // ),

            Consumer<HomeScreenProvider>(
                builder: (_, homeScreenProvider, child) {
              return CustomDropdown(
                controller: homeScreenProvider.dropdownController,
                decoration: CustomDropdownDecoration(
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                items: homeScreenProvider.batteryList.isEmpty
                    ? ['No batteries available'] // Fallback when empty
                    : homeScreenProvider.batteryList,
                // Directly use the list
                // initialItem: homeScreenProvider.batteryList[0],
                onChanged: (value) {
                  debugPrint("\n value : $value");

                  // final selectedBattery =
                  //     homeScreenProvider.batteryList.firstWhere(
                  //   (item) => item['name'] == value,
                  //   orElse: () => {}, // Fallback to an empty map
                  // );
                  homeScreenProvider.onSelectDropDown(value);
                },
              );
            }),

            SizedBox(
              height: 5.h,
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Numéro de série*",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Color(0XFF1D1F2C),
                    ),
              ),
            ),

            // Consumer<HomeScreenProvider>(
            //     builder: (context, homeScreenProvider, child) {
            //   return Container(
            //     width: 303.w,
            //     height: 56.h,
            //     padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
            //     decoration: BoxDecoration(
            //       color: Colors.white,
            //       borderRadius: BorderRadius.circular(8.r),
            //     ),
            //     child: Text(
            //       homeScreenProvider.selectedBattery ??
            //           "Entrez le numéro de série",
            //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            //             color: Color(0XFF667085),
            //           ),
            //     ),
            //   );
            Consumer<HomeScreenProvider>(
                builder: (_, homeScreenProvider, child) {
              return TextFormField(
                autofocus: false,
                onEditingComplete: () {
                  _serialNumberFocusNode.unfocus();
                },
                onTapOutside: (_) {
                  _serialNumberFocusNode.unfocus();
                },
                controller: _serialNumberController,
                focusNode: _serialNumberFocusNode,
                onChanged: (value) {
                  //Demo serial number format : "24I11-232-90"

                  debugPrint("text controller : $value ");

                  if (value.length == 12) {
                    _serialNumberFocusNode.unfocus();
                  } else if (value.length > 12) {
                    _serialNumberController.text =
                        homeScreenProvider.serialNumber;
                  }
                  //  homeScreenProvider.onTextChanged();
                  //  serialNumberController.text =
                  if (_serialNumberController.text.length >
                      homeScreenProvider.previousText.length) {
                    String input = _serialNumberController.text;
                    input = input.replaceAll('-', '');
                    String formattedText = "";

                    // if (_serialNumberController.text.length == 5) {
                    //   // formattedText
                    //   _serialNumberController.text += '-';
                    //   //_serialNumberController.text.
                    // } else if (_serialNumberController.text.length == 9) {
                    //   _serialNumberController.text += '-';
                    // }

                    for (int i = 0; i < input.length; i++) {
                      formattedText += input[i].toUpperCase();
                      if (i == 4) {
                        formattedText += '-';
                      } else if (i == 7) {
                        formattedText += '-';
                      }
                    }
                    // for (int i = 0; i < input.length; i++) {
                    //   formattedText += input[i].toUpperCase();
                    //   if ((i + 1) % 2 == 0 && i < 7) {
                    //     formattedText += '-';
                    //     debugPrint("\t Entered in conditon\t\n");
                    //   }
                    // }
                    _serialNumberController.text = formattedText;
                  }

                  // _serialNumberController.text =
                  //     _serialNumberController.text.toUpperCase();
                  homeScreenProvider.previousText =
                      _serialNumberController.text;
                  context
                      .read<HomeScreenProvider>()
                      .onTextChanged(_serialNumberController.text);
                },
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide:
                          BorderSide(color: Colors.grey.withOpacity(0.5))),
                  errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide:
                          BorderSide(color: Colors.red.withOpacity(0.6))),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  hintText: "Entrez le numéro de série",
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                  filled: true,
                  fillColor: Color(0xFFFFFFFFF),
                ),
              );
            }),
            // }),
            SizedBox(
              height: 5.h,
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Date d'achat*",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Color(0XFF1D1F2C),
                    ),
              ),
            ),

            Consumer<HomeScreenProvider>(
                builder: (_, homeScreenProvider, child) {
              return GestureDetector(
                onTap: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(DateTime.now().year - 1),
                    lastDate: DateTime.now(),
                    builder: (BuildContext context, Widget? child) {
                      return Theme(
                        data: ThemeData.light().copyWith(
                          colorScheme: const ColorScheme.light(
                            primary: Colors.green,
                            // header background color
                            onPrimary: Colors.white,
                            // header text color
                            onSurface: Colors.black, // body text color
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                  if (picked != null) {
                    homeScreenProvider.setDate(DateFormat(
                      'yyyy-MM-dd',
                    ).format(picked));
                  }
                },
                child: Container(
                  width: 303.w,
                  height: 56.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.5),
                    ),
                  ),
                  child: Container(
                    padding: EdgeInsets.only(left: 15.w, right: 15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          homeScreenProvider.date.isEmpty
                              ? DateFormat('yyyy-MM-dd').format(
                                  DateTime.now(),
                                )
                              : homeScreenProvider.date,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Color(0XFF1D1F2C),
                                  ),
                        ),
                        Image.asset('assets/icons/calendar.png'),
                      ],
                    ),
                  ),
                ),
              );
            }),

            SizedBox(
              height: 5.h,
            ),

            Consumer<HomeScreenProvider>(
                builder: (_, homeScreenProvider, child) {
              return Container(
                width: 303.w,
                height: 200.h,
                padding: EdgeInsets.symmetric(vertical: 0.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.5),
                  ),
                ),
                child: homeScreenProvider.image == null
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
                                  providerClassInstances: homeScreenProvider);
                              debugPrint("Image picker");
                            },
                            child: Container(
                              width: 196.w,
                              padding: EdgeInsets.only(
                                  left: 12.w,
                                  right: 12.w,
                                  top: 8.h,
                                  bottom: 8.h),
                              decoration: BoxDecoration(
                                color: Color(0xFFF6F8FA),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Column(
                                spacing: 8.h,
                                children: [
                                  Image.asset(
                                      'assets/icons/document-upload.png'),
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
                          File(homeScreenProvider.image!.path),
                          fit: BoxFit.cover,
                        ),
                      ),
              );
            }),

            SizedBox(
              height: 5.h,
            ),

            Consumer<HomeScreenProvider>(
                builder: (_, homeScreenProvider, child) {
              return homeScreenProvider.isRegisterButtonLoading
                  ? Center(
                      child: CircularProgressIndicator(
                      color: Colors.blue,
                    ))
                  : ValueListenableBuilder<bool>(
                      valueListenable:
                          context.read<HomeScreenProvider>().canSubmit,
                      builder: (cotext, canSubmit, child) {
                        return GestureDetector(
                          onTap: !canSubmit
                              ? () {}
                              : () async {
                                  if (homeScreenProvider.selectedBattery !=
                                          null &&
                                      homeScreenProvider
                                          .selectedBattery!.isNotEmpty &&
                                      homeScreenProvider.image != null) {
                                    if (homeScreenProvider.date.isEmpty) {
                                      homeScreenProvider.date =
                                          DateFormat('yyyy-MM-dd').format(
                                        DateTime.now(),
                                      );
                                    }
                                    await homeScreenProvider
                                        .onRegisterBattery();
                                    if (homeScreenProvider
                                            .isPostRequestSuccessful ==
                                        true) {
                                      Navigator.pushNamed(context,
                                          '/${RouteName.successfulPopupScreen}');
                                    }
                                  } else {
                                    Utils.showToast(
                                        message: "Failed!",
                                        backgroundColor: Colors.red);
                                  }
                                  _serialNumberController.clear();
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
            })
          ],
        ),
      ),
    );
  }
}
