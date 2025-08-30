import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/auth_provider.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/view/loginUI/login%20utils/squaretile.dart';
import 'package:bettery_warranty/view/loginUI/login%20utils/text_field.dart';
import 'package:bettery_warranty/view/loginUI/registration_page.dart';
import 'package:bettery_warranty/view_model/parent_screen_provider.dart';

import '../contact_as_footer/contact_as_footer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  InputDecoration inputDecoration(
      {String? hinText, String? labelText, Widget? suffixIcon}) {
    return InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.grey.shade400,
        ),
        borderRadius: BorderRadius.circular(8.0), // Circular border
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.grey.shade400,
        ),
        borderRadius: BorderRadius.circular(8.0), // Circular border
      ),
      fillColor: const Color(0xffFFFFFF),
      filled: true,
      hintText: hinText,
      hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xff667085),
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
      suffixIcon: suffixIcon,
    );
  }

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();

    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final authProvider = Provider.of<AuthProvider>(context);
    // final isButtonActive =
    //     emailController.text.isNotEmpty && passwordController.text.isNotEmpty;
    debugPrint("\nRebuilding...");
    // final parentScreenProvider = context.watch<ParentScreensProvider>();

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xffFFFFFF),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 80.h),
                      Text("Se connecter",
                          style: Theme.of(context).textTheme.headlineMedium),
                      SizedBox(height: 50.h),

                      // Email Label and TextField

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Email",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff1D1F2C),
                                  fontSize: 14.sp),
                        ),
                      ),

                      SizedBox(height: 6.h),

                      // Consumer<LoginScreenProvider>(
                      //   builder: (context, loginScreenProvider, child) {
                      //     return
                      TextFormField(
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Color(0xff1D1F2C),
                              fontWeight: FontWeight.w400,
                            ),
                        controller: emailController,
                        decoration: inputDecoration(
                          hinText: "Entrez l'email",
                        ),
                        onChanged: (value) {
                          context.read<LoginScreenProvider>().onTextChanged(
                              emailController.text, passwordController.text);
                          // if (!value.toString().contains('@')) {}

                          //  authProvider.updateEmail(value);

                          // Email validation logic
                          // if (RegExp(
                          //         r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
                          //     .hasMatch(value)) {
                          //   loginScreenProvider
                          //       .setEmailError(null); // Valid email
                          // } else {
                          //   loginScreenProvider.setEmailError(
                          //       "Email invalide"); // Invalid email
                          // }
                        },
                      ),
                      //;

                      //   },
                      // ),

                      SizedBox(height: 12.h),

                      Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Mot de passe",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff1D1F2C),
                                    fontSize: 14.sp),
                          )),
                      SizedBox(height: 6.h),
                      Consumer<LoginScreenProvider>(
                          builder: (_, loginScreenProvider, child) {
                        return TextFormField(
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Color(0xff1D1F2C),
                                    fontWeight: FontWeight.w400,
                                  ),
                          obscureText: loginScreenProvider.isObscureText,
                          controller: passwordController,
                          decoration: inputDecoration(
                              hinText: "********",
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  debugPrint("\nPressed\n");
                                  loginScreenProvider.onObscureButtonPressed();
                                },
                                child: loginScreenProvider.isObscureText
                                    ? Icon(Icons.visibility_off)
                                    : Icon(Icons.visibility),
                              )),
                          onChanged: (value) {
                            context.read<LoginScreenProvider>().onTextChanged(
                                emailController.text, passwordController.text);
                          },
                        );
                      }),
                      // SizedBox(height: 12.h),
                      //
                      // Align(
                      //     alignment: Alignment.centerLeft,
                      //     child: Text(
                      //       "Mot de passe",
                      //       style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      //           fontWeight: FontWeight.w500,
                      //           color: Color(0xff1D1F2C),
                      //           fontSize: 14.sp),
                      //     )),
                      // SizedBox(height: 6.h),
                      //
                      // Consumer2<AuthProvider, LoginScreenProvider>(builder:
                      //     (context, authProvider, loginScreenProvider, child) {
                      //   return MyTextfield(
                      //     onChanged: (value) {
                      //       authProvider.updatePassword(value);
                      //
                      //       loginScreenProvider.onTextChanged(
                      //           emailController.text, passwordController.text);
                      //       authProvider.updatePassword(value);
                      //     },
                      //     controller: passwordController,
                      //     hinText: 'Enter Password',
                      //     obsecureText: _isHiddenPass,
                      //     suffixIcon: GestureDetector(
                      //       onTap: _togglePass,
                      //       child: Icon(
                      //         _isHiddenPass
                      //             ? Icons.visibility_off_outlined
                      //             : Icons.visibility_outlined,
                      //         color: const Color(0xff4A4C56),
                      //       ),
                      //     ),
                      //   );
                      // }),
                      SizedBox(height: 12.h),

                      // Forgot Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context,
                                '/${RouteName.emailVerificationScreen}');
                          },
                          child: Text(
                            "Mot de passe oublié ?",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xffE11E1B),
                                  decoration: TextDecoration.underline,
                                  decorationColor: const Color(0xffE11E1B),
                                ),
                          ),
                        ),
                      ),
                      SizedBox(height: 32.h),

                      Consumer<LoginScreenProvider>(
                          builder: (_, loginScreenProvider, child) {
                        return loginScreenProvider.isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.blue,
                              )
                            : GestureDetector(
                                onTap: !loginScreenProvider.canSubmit.value
                                    ? () {
                                        debugPrint(
                                            "\n\nButton is inactive\n\n");
                                      }
                                    : () async {
                                        debugPrint("\n\nButton is active\n\n");
                                        FocusScope.of(context).unfocus();
                                        context
                                            .read<ParentScreensProvider>()
                                            .onSelectedIndex(0);
                                        if (emailController.text.isNotEmpty &&
                                            passwordController
                                                .text.isNotEmpty) {
                                          await loginScreenProvider.loginUser(
                                              emailController.text,
                                              passwordController.text);

                                          if (loginScreenProvider
                                              .isSuccessful) {
                                            Navigator.pushNamedAndRemoveUntil(
                                              context,
                                              '/${RouteName.parentScreen}',
                                                  (Route<dynamic> route) => false,
                                            );
                                          } else {
                                            Utils.showToast(
                                                message: "Failed!",
                                                backgroundColor: Colors.red);
                                          }
                                        } else {
                                          Utils.showToast(
                                              message: "Failed!",
                                              backgroundColor: Colors.red);
                                        }
                                      },
                                child: Container(
                                  height: 56.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.r),
                                    color: !loginScreenProvider.canSubmit.value
                                        ? Color(0xffECEFF3)
                                        : Color(0XFFE11E1B),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Se connecter",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: !loginScreenProvider
                                                    .canSubmit.value
                                                ? Color(0xff1D1F2C)
                                                : Colors.white,
                                          ),
                                    ),
                                  ),
                                ),
                              );
                      }),

                      // SizedBox(height: 25.h),
                      //
                      // SquareTile(
                      //   name: "Continue With Google ",
                      //   ontap: () {},
                      //   Imagepath: 'assets/login/google-logo.png',
                      // ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Vous n'avez pas de compte ?",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: const Color(0xff777980),
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(width: 4),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RegistrationPage(),
                              ),
                            ),
                            child: Text(
                              "Inscrivez-vous",
                              style: GoogleFonts.inter(
                                color: const Color(0xffE11E1B),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: ContactToCompany(),
              ),
              SizedBox(
                height: 70,
              )
            ],
          ),
        ),
      ),
    );
  }
}
