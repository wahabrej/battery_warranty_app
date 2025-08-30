import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view/forget_password/styles/style.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_button.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_header.dart';
import 'package:bettery_warranty/view_model/forgot_password_providers/email_verification_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();

  bool _isValidEmail(String email) {
    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<EmailVerificationScreenProvider>(context, listen: false);
      _emailController.text = provider.email;
      _otpController.text = provider.otp;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOtpScreen =
        context.watch<EmailVerificationScreenProvider>().isOtpScreen;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: isOtpScreen ? _buildOTPScreen() : _buildEmailScreen(context),
        ),
      ),
    );
  }

  // Email Screen
  Form _buildEmailScreen(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeader(
            title: "Mot de passe oublié",
            onTap: () {
              Navigator.pop(context);
            },
          ),
          SizedBox(
            height: 16.h,
          ),
          Text(
            "Veuillez entrer votre email pour réinitialiser votre mot de passe.",
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: const Color(0xFF4A4C56), fontWeight: FontWeight.w400),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "Email*",
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: const Color(0xFF1D1F2C),
                  fontWeight: FontWeight.w500,
                ),
          ),
          SizedBox(
            height: 6.h,
          ),
          TextFormField(
            controller: _emailController,
            decoration:
                textFormFieldDecoration(context, "Entrez l'adresse email"),
            onChanged: (value) {
              context.read<EmailVerificationScreenProvider>().setEmail(value);
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Veuillez entrer votre adresse e-mail";
              }
              if (!_isValidEmail(value)) {
                return "Veuillez entrer une adresse e-mail valide";
              }
              return null;
            },
          ),
          SizedBox(
            height: 24.h,
          ),
          Consumer<EmailVerificationScreenProvider>(
              builder: (_, emailVerificationScreenProvider, child) {
            return emailVerificationScreenProvider.isEmailSubmitButtonLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: Colors.blue,
                    ),
                  )
                : appButton(
                    title: Text(
                      "Suivant",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          color: emailVerificationScreenProvider.email.isEmpty
                              ? const Color(0xFF1D1F2C)
                              : Colors.white),
                    ),
                    bgColor: emailVerificationScreenProvider.email.isEmpty
                        ? const Color(0xFFECEFF3)
                        : const Color(0xFFE11E1B),
                    onTap: emailVerificationScreenProvider.email.isNotEmpty
                        ? () async {
                            if (_formKey.currentState!.validate()) {
                              await emailVerificationScreenProvider
                                  .onEmailSubmitPressed();
                            }
                          }
                        : () {});
          })
        ],
      ),
    );
  }

// OTP Screen
  Widget _buildOTPScreen() {
    final email = context.watch<EmailVerificationScreenProvider>().email;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeader(
            title: "Entrez l'OTP",
            onTap: () {
              context.read<EmailVerificationScreenProvider>().setScreen(false);
            },
          ),
          SizedBox(
            height: 16.h,
          ),
          Text(
            "Veuillez entrer l'OTP envoyé à votre adresse email enregistrée :$email",
            //fixed by safrid
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: const Color(0xFF4A4C56), fontWeight: FontWeight.w400),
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
              context.read<EmailVerificationScreenProvider>().setOtp(value);
            },
            beforeTextPaste: (text) {
              return true;
            },
            appContext: context,
          ),
          SizedBox(
            height: 32.h,
          ),
          Consumer<EmailVerificationScreenProvider>(
              builder: (_, emailVerificationScreenProvider, child) {
            return emailVerificationScreenProvider.isOtpSubmitButtonLoading
                ? Center(
                    child: CircularProgressIndicator(color: Colors.blue),
                  )
                : appButton(
                    title: Text(
                      "Suivant",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          color: _otpController.text.length > 3
                              ? Colors.white
                              : const Color(0xFF1D1F2C)),
                    ),
                    bgColor: _otpController.text.length > 3
                        ? const Color(0xFFE11E1B)
                        : const Color(0xFFECEFF3),
                    onTap: _otpController.text.length > 3
                        ? () async {
                            if (_formKey.currentState!.validate()) {
                              await emailVerificationScreenProvider
                                  .onOtpSubmit();
                              if (emailVerificationScreenProvider
                                  .isSuccessfullyOTPSubmitted) {
                                Navigator.pushNamed(context,
                                    "/${RouteName.passwordResetScreen}");
                              }

                              _otpController.clear();
                              _emailController.clear();
                            }
                          }
                        : () {});
          }),
          SizedBox(
            height: 32.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              "Vous n'avez pas encore reçu l'OTP ? Renvoyer l'OTP",
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Color(0xFF4A4C56), fontWeight: FontWeight.w400),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
