import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view/loginUI/login%20utils/text_field.dart';
import 'package:bettery_warranty/view_model/signup_auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class MyPasswordSet extends StatefulWidget {
  const MyPasswordSet({super.key});

  @override
  State<MyPasswordSet> createState() => _MyPasswordSetState();
}

class _MyPasswordSetState extends State<MyPasswordSet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();

  // bool isHiddenPass = true;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //final password = context.watch<SignupAuthProvider>().password;
    final provider = context.watch<SignupAuthProvider>();
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 15.h),

                  // Title Section
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Navigator.pushReplacementNamed(
                          //     context, '/${RouteName.passwordOtpScreen}');
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 48.h,
                          width: 48.w,
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xffF6F8FA),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            size: 24,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        "Définir le mot de passe",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // Password Label and TextField
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Mot de passe",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff1D1F2C),
                              fontSize: 14.sp,
                            ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  MyTextfield(
                    onChanged: (value) {
                      provider.setPassword(value);
                    },
                    controller: _passwordController,
                    hinText: 'Entrez le mot de passe',
                    obsecureText: provider.isHidden,
                    suffixIcon: GestureDetector(
                      onTap: provider.toggleVisibility,
                      child: Icon(
                        provider.isHidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xff4A4C56),
                      ),
                    ),
                  ),
                  // SizedBox(height: 12.h),
                  // Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                  //   Text("4/8",
                  //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  //           fontSize: 12,
                  //           fontWeight: FontWeight.w400,
                  //           color: Color(0xFF4A4C56)))
                  // ]),
                  SizedBox(height: 12.h),
                  Text(
                      "Le mot de passe doit contenir une combinaison de lettres et de chiffres.",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF4A4C56))),
                  SizedBox(height: 32.h),

                  Consumer<SignupAuthProvider>(
                    builder: (_, provider, child) {
                      return provider.signUpButtonLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                color: Colors.blue,
                              ),
                            )
                          : GestureDetector(
                              onTap: provider.password.isNotEmpty &&
                                      provider.password.length >= 6
                                  ? () async {
                                      await provider
                                          .postEmailPasswordForSignUp();
                                      if (provider
                                          .isPostEmailPasswordForSignUpSuccessful) {
                                        provider.clearallData();
                                        Navigator.pushNamedAndRemoveUntil(
                                          context,
                                          '/${RouteName.loginPage}',
                                              (Route<dynamic> route) => false,
                                        );
                                      } else {
                                        Utils.showToast(
                                            message: "Failed!",
                                            backgroundColor: Colors.red);
                                      }
                                    }
                                  : null, // Setting to `null` disables the button
                              child: Container(
                                height: 56.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: provider.password.isNotEmpty &&
                                          provider.password.length >= 6
                                      ? Color(0XFFE11E1B)
                                      : Color(0xffECEFF3),
                                ),
                                child: Center(
                                  child: Text(
                                    "Fait",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: provider.password.isNotEmpty &&
                                                  provider.password.length >= 6
                                              ? Color(0xffECEFF3)
                                              : Color(0xff1D1F2C),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                              ),
                            );
                    },
                  ),

                  SizedBox(height: 25.h),

                  // Signup Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8.w,
                    children: [
                      // Mycheckbox(
                      //
                      //     onChanged: (value) {
                      //       value
                      //           ? const Icon(
                      //               Icons.check,
                      //               size: 18,
                      //               color: Color(0xffE11E1B),
                      //             )
                      //           : null;
                      //     }),
                      Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "En continuant, vous acceptez nos",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: const Color(0xff1D1F2C),
                                    fontWeight: FontWeight.w400,
                                    //height: 1.15,
                                    fontSize: 14),
                          ),
                          Text(
                            "Conditions d'utilisation et notre Politique de\nconfidentialité. ",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: const Color(0xff1D1F2C),
                                    fontWeight: FontWeight.w400,
                                    // height: 1.15,
                                    fontSize: 14),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
