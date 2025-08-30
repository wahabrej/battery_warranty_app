import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view/forget_password/styles/style.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_button.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_header.dart';
import 'package:bettery_warranty/view/loginUI/PassSet_screen.dart';

import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/view/forget_password/styles/style.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_button.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_header.dart';

import 'package:bettery_warranty/view/loginUI/registration_page.dart';
import 'package:bettery_warranty/view_model/signup_auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

class PasswordOtpScreen extends StatefulWidget {
  const PasswordOtpScreen({super.key});

  @override
  State<PasswordOtpScreen> createState() => _PasswordOtpScreenState();
}

class _PasswordOtpScreenState extends State<PasswordOtpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController _otpController;

  @override
  void initState() {
    _otpController = TextEditingController();
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   final provider = Provider.of<SignupAuthProvider>(context, listen: false);
    //   _otpController.text = provider.otp;
    // });
  }

  @override
  void dispose() {
    // _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SignupAuthProvider>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppHeader(
                    title: "Entrez l'OTP",
                    onTap: () {
                      Navigator.pop(context);
                    }),
                SizedBox(
                  height: 16.h,
                ),
                Text(
                  "Veuillez entrer l'OTP envoyé à votre adresse email enregistrée : ${provider.email}",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: const Color(0xFF4A4C56),
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 52.h,
                ),
                PinCodeTextField(
                  controller: _otpController,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  keyboardType: TextInputType.number,
                  length: 4,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  pinTheme: otpFieldStyle(),
                  animationDuration: const Duration(milliseconds: 300),
                  enableActiveFill: true,
                  onCompleted: (v) {},
                  onChanged: (value) {
                    if (mounted) {
                      context.read<SignupAuthProvider>().setOtp(value);
                    }
                  },
                  beforeTextPaste: (text) {
                    return true;
                  },
                  appContext: context,
                ),
                SizedBox(
                  height: 32.h,
                ),
                provider.isOtpButtonLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: Colors.blue,
                        ),
                      )
                    : appButton(
                        title: Text(
                          "Suivant",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: provider.otp.length > 3
                                      ? Colors.white
                                      : const Color(0xFF1D1F2C)),
                        ),
                        bgColor: provider.otp.length > 3
                            ? const Color(0xFFE11E1B)
                            : const Color(0xFFECEFF3),
                        onTap: provider.otp.length > 3
                            ? () async {
                                if (_formKey.currentState!.validate()) {
                                  await provider.postOtpForVerification();
                                  if (provider
                                          .isPostOtpForVerificationSuccessful ==
                                      true) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MyPasswordSet(),
                                      ),
                                    );
                                  } else {
                                    Utils.showToast(
                                        message: "Failed!",
                                        backgroundColor: Colors.red);
                                  }

                                  _otpController.clear();
                                }
                              }
                            : () {}),
                // SizedBox(
                //   height: 32.h,
                // ),
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 16.w),
                //   child: Text(
                //     "Vous n'avez pas encore reçu l'OTP ? Renvoyer l'OTP",
                //     style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                //         color: Color(0xFF4A4C56), fontWeight: FontWeight.w400),
                //     textAlign: TextAlign.center,
                //   ),
                // ),
              ],
            ),
          )),
    );
  }
}
