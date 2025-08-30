import 'package:bettery_warranty/view/battery_warranty_validation/widgets/registration_container.dart';
import 'package:bettery_warranty/view_model/battery_validation_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../utils/utils.dart';

class BatteryValidationRequestScreen extends StatelessWidget {
  const BatteryValidationRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   elevation: 0,
      //   backgroundColor: Colors.white,
      //   leading: Utils.backArrowButton(context: context),
      // ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20.w,
            right: 20.w,
            top: 20.h,
          ),
          child: SingleChildScrollView(
            child: Column(
              spacing: 10.h,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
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
                ),
                SizedBox(
                  height: 5.h,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Demander la validation de\ngarantie",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          //   fontSize: 22.sp,
                        ),
                    maxLines: 2,
                    softWrap: true,
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Fournissez les détails de votre demande de\nvalidation de garantie.",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Color(0XFF4A4C56),
                        ),
                    maxLines: 2,
                    softWrap: true,
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                RegistrationContainerOfWarrantyValidation(),
                SizedBox(
                  height: 80,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
