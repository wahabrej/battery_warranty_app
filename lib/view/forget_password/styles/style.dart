
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

// Global style that should be put on ThemeData
InputDecorationTheme inputDecorationTheme(BuildContext context){
  return InputDecorationTheme(
   enabledBorder: OutlineInputBorder(
     borderRadius: BorderRadius.circular(8.r),
     borderSide: BorderSide(
       color: const Color(0xFFD0D5DD)
     )
   ),
  );
}

// Style widgets
InputDecoration textFormFieldDecoration(BuildContext context, String text){

  return InputDecoration(
    contentPadding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 14.w),
    hintText: text,
    hintStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
      color: const Color(0xFF667085),
      fontWeight: FontWeight.w400
    ),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
            color: const Color(0xFFD0D5DD),
        )
    ),
    focusedBorder:OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
          color: const Color(0xFFD0D5DD),
        )
    ),
    errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
          color: const Color(0xFFE11E1B),
        ),
    ),
    focusedErrorBorder:OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
          color: const Color(0xFFD0D5DD),
        )
    ),
  );
}

ButtonStyle appButtonStyle(Color bgColor){
  return ElevatedButton.styleFrom(
    backgroundColor: bgColor,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r)
    )
  );
}

PinTheme otpFieldStyle() {
  return PinTheme(
    inactiveColor: Color(0xFFE1E1E1),
    inactiveFillColor: Colors.white,
    selectedColor: Color(0xFFE11E1B),
    activeColor: Color(0xFF23EE5D),
    selectedFillColor: Colors.white,
    shape: PinCodeFieldShape.box,
    borderRadius: BorderRadius.circular(12),
    fieldHeight: 56.h,
    borderWidth: 0.5.w,
    fieldWidth: 56.w,
    activeFillColor: Colors.white,
  );
}

