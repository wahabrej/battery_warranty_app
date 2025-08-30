import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view_model/signup_auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:bettery_warranty/view/loginUI/loginPage.dart';
import 'package:bettery_warranty/view/loginUI/login%20utils/myButton.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  late TextEditingController _emailController;
  late TextEditingController _nameController;
  late TextEditingController _phoneControlller;

  @override
  void initState() {
    _emailController = TextEditingController();
    _nameController = TextEditingController();
    _phoneControlller = TextEditingController();

    debugPrint("\n\nE-mail : ${_emailController.text}\n\n");
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    // final provider = Provider.of<SignupAuthProvider>(context, listen: false);
    // _emailController.text = provider.email;
    // _NameController.text = provider.name;
    // _phoneControlller.text = provider.phone;
    // });

    super.initState();
  }

  @override
  void dispose() {
    debugPrint("\n\nDisposing\n\n");
    _emailController.dispose();
    _nameController.dispose();
    _phoneControlller.dispose();
    super.dispose();
  }

  InputDecoration inputDecoration({String? hintText, Widget? suffix}) {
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
      hintText: hintText,
      hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xff667085),
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
      suffixIcon: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    final readProvider =
        Provider.of<SignupAuthProvider>(context, listen: false);
    // final isButtonActive = _emailController.text.isNotEmpty &&
    //     _NameController.text.isNotEmpty &&
    //     _phoneControlller.text.isNotEmpty &&
    //     isValidEmail(_emailController.text) &&
    //     isValidPhoneNumber(_phoneControlller.text);

    debugPrint("\nRe-building Registration Page...");

    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //SizedBox(height: 10.h),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        readProvider.onCancel();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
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
                      "Rejoignons-nous",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1D1F2C)),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Text(
                  "Inscrivez-vous pour gérer votre profil, recevoir des notifications et commenter les diffusions en direct.",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: const Color(0xff1D1F2C),
                      ),
                ),
                SizedBox(height: 32.h),
                Text(
                  "Nom",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Color(0xff1D1F2C),
                      fontSize: 13.sp),
                  // GoogleFonts.inter(fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 6.h),
                TextFormField(
                  onChanged: (value) {
                    readProvider.setName(value);
                  },
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Color(0xff1D1F2C),
                        fontWeight: FontWeight.w400,
                      ),
                  controller: _nameController,
                  obscureText: false,
                  decoration: inputDecoration(
                    hintText: 'Entrez votre nom complet',
                  ),
                ),

                SizedBox(height: 15.h),
                Text(
                  "Email",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Color(0xff1D1F2C),
                      fontSize: 14.sp),
                ),
                TextFormField(
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Color(0xff1D1F2C),
                        fontWeight: FontWeight.w400,
                      ),
                  onChanged: (value) {
                    readProvider.setEmail(value);

                    // Email validation
                    // if (value.isEmpty) {
                    //   readProvider.setEmailError('L\'email est requis.');
                    // } else if (!isValidEmail(value)) {
                    //   provider.setEmailError(
                    //       'Veuillez entrer une adresse email valide.');
                    // } else {
                    //   provider.setEmailError(null);
                    // }
                  },
                  controller: _emailController,
                  obscureText: false,
                  decoration: inputDecoration(
                    hintText: 'Entrez l\'adresse email',
                  ),
                ),
                // Consumer<SignupAuthProvider>(
                //   builder: (context, provider, child) {
                //     return provider.emailError != null
                //         ? Padding(
                //             padding: const EdgeInsets.only(top: 8.0),
                //             child: Text(
                //               provider.emailError!,
                //               style: TextStyle(
                //                 color: Colors.red,
                //                 fontSize: 12,
                //               ),
                //             ),
                //           )
                //         : SizedBox.shrink();
                //   },
                // ),
                SizedBox(height: 16.h),
                //phone
                Text(
                  "Téléphone",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Color(0xff1D1F2C),
                      fontSize: 14.sp),
                ),
                SizedBox(height: 6.h),

                TextFormField(
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Color(0xff1D1F2C),
                        fontWeight: FontWeight.w400,
                      ),
                  onChanged: (value) {
                    readProvider.setPhone(value);

                    // Email validation
                    // if (value.isEmpty) {
                    //   provider.setNumError('Entrez un numéro valide');
                    // } else if (!isValidPhoneNumber(value)) {
                    //   provider.setNumError(' Le numéro est incorrect');
                    // } else {
                    //   provider.setNumError(null);
                    // }
                  },
                  controller: _phoneControlller,
                  decoration: inputDecoration(
                    hintText: 'Entrez un numéro ',
                  ),
                  obscureText: false,
                ),
                // Consumer<SignupAuthProvider>(
                //   builder: (context, provider, child) {
                //     return provider.numberError != null
                //         ? Padding(
                //             padding: const EdgeInsets.only(top: 8.0),
                //             child: Text(
                //               provider.numberError!,
                //               style: TextStyle(
                //                 color: Colors.red,
                //                 fontSize: 12,
                //               ),
                //             ),
                //           )
                //         : SizedBox.shrink();
                //   },
                // ),

                SizedBox(height: 16.h),

                Consumer<SignupAuthProvider>(
                    builder: (context, signUpAuthProvider, child) {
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
                          value: signUpAuthProvider.isAcceptTerms,
                          onChanged: (_) {
                            signUpAuthProvider.onAcceptTerms();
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
                }),

                SizedBox(height: 16.h),

                Consumer<SignupAuthProvider>(
                    builder: (_, signUpProvider, child) {
                  return signUpProvider.isSubmitButtonLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: Colors.blue,
                          ),
                        )
                      : MyButton(
                          color: signUpProvider.canRequestForSignUp
                              ? Colors.red
                              : const Color(0xffECEFF3),
                          borderColor: const Color(0xffD2D2D5),
                          textColor: signUpProvider.canRequestForSignUp
                              ? Color(0xffFFFFFF)
                              : Color(0xff000000),
                          text: "Suivant",
                          onTap: signUpProvider.canRequestForSignUp
                              ? () async {
                                  await readProvider.postNameAndEmailForOtp();
                                  if (signUpProvider
                                          .isPostNameAndEmailForOtpSuccessful ==
                                      true) {
                                    Navigator.pushNamed(context,
                                        "/${RouteName.passwordOtpScreen}");
                                  } else {
                                    Utils.showToast(
                                        message: "Failed!",
                                        backgroundColor: Colors.red);
                                  }
                                }
                              : () {},
                        );
                }),
                SizedBox(height: 24.h),
                buildLoginLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Vous avez déjà un compte ? ",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xff777980),
                fontWeight: FontWeight.w300,
              ),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacementNamed(context, '/${RouteName.loginPage}');
          },
          child: Text(
            "Se connecter",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xffE11E1B),
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
      ],
    );
  }
}
