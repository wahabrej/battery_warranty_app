import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_button.dart';
import 'package:bettery_warranty/view/parent_screen/parent_screen.dart';
import 'package:bettery_warranty/view_model/forgot_password_providers/email_verification_screen_provider.dart';
import 'package:bettery_warranty/view_model/forgot_password_providers/set_new_password_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _newPasswordController;
  late TextEditingController _confirmNewPasswordController;

  @override
  void initState() {
    _newPasswordController = TextEditingController();
    _confirmNewPasswordController = TextEditingController();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<SetNewPasswordScreenProvider>(context, listen: false);
      _newPasswordController.text = provider.newPassword;
      _confirmNewPasswordController.text = provider.confirmNewPassword;
    });
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmNewPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final setNewPasswordScreenProvider =
    //     context.watch<SetNewPasswordScreenProvider>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Définir un nouveau mot de passe ",
                  maxLines: 2,
                  softWrap: true,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: const Color(0xFF382F2C),
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                Text(
                  '''Créez un nouveau mot de passe. Assurez-vous qu'il diffère des précédents pour des raisons de sécurité.''',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: const Color(0xFF4A4C56),
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 52.h,
                ),
                Text(
                  "Entrez le mot de passe*",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: const Color(0xFF1D1F2C),
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 6.h,
                ),
                Consumer<SetNewPasswordScreenProvider>(
                    builder: (_, setNewPasswordScreenProvider, child) {
                  return TextFormField(
                    controller: _newPasswordController,
                    obscureText:
                        !setNewPasswordScreenProvider.isPasswordVisible,
                    decoration: textFieldStyle(
                        context,
                        setNewPasswordScreenProvider.isPasswordVisible,
                        setNewPasswordScreenProvider.togglePasswordVisibility),
                    onChanged: (value) {
                      context
                          .read<SetNewPasswordScreenProvider>()
                          .setPassword(value);
                    },
                    validator: _validatePassword,
                  );
                }),
                SizedBox(
                  height: 12.h,
                ),
                Text(
                  "Ressaisir le mot de passe*",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: const Color(0xFF1D1F2C),
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 6.h,
                ),
                Consumer<SetNewPasswordScreenProvider>(
                    builder: (_, setNewPasswordScreenProvider, child) {
                  return TextFormField(
                    controller: _confirmNewPasswordController,
                    obscureText:
                        !setNewPasswordScreenProvider.isConfirmPasswordVisible,
                    decoration: textFieldStyle(
                        context,
                        setNewPasswordScreenProvider.isConfirmPasswordVisible,
                        setNewPasswordScreenProvider
                            .toggleConfirmPasswordVisibility),
                    onChanged: (value) {
                      context
                          .read<SetNewPasswordScreenProvider>()
                          .setConfirmPassword(value);
                    },
                    validator: _validatePassword,
                  );
                }),
                SizedBox(
                  height: 32.h,
                ),
                Consumer<SetNewPasswordScreenProvider>(
                    builder: (_, setNewPasswordScreenProvider, child) {
                  return setNewPasswordScreenProvider.isResetButtonLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: Colors.blue,
                          ),
                        )
                      : appButton(
                          title: Text(
                            "Confirmer",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: _newPasswordController
                                                .text.isNotEmpty &&
                                            _confirmNewPasswordController
                                                .text.isNotEmpty
                                        ? Colors.white
                                        : const Color(0xFF1D1F2C)),
                          ),
                          bgColor: (_newPasswordController.text.isNotEmpty &&
                                  _confirmNewPasswordController.text.isNotEmpty)
                              ? const Color(0xFFE11E1B)
                              : const Color(0xFFECEFF3),
                          onTap: (_newPasswordController.text.isNotEmpty &&
                                  _confirmNewPasswordController.text.isNotEmpty)
                              ? () async {
                                  if (_formKey.currentState!.validate()) {
                                    await setNewPasswordScreenProvider
                                        .onPasswordReset(context
                                            .read<
                                                EmailVerificationScreenProvider>()
                                            .email);
                                    if (setNewPasswordScreenProvider
                                        .isSuccessfullyResetPassword) {
                                      Navigator.pushReplacementNamed(
                                          context, '/${RouteName.loginPage}');
                                    }
                                    _newPasswordController.clear();
                                    _confirmNewPasswordController.clear();
                                  }
                                }
                              : () {});
                })
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer un mot de passe';
    }
    if (value.length < 6) {
      return 'Le mot de passe doit comporter au moins 6 caractères';
    }
    // if (!value.contains(RegExp(r'[0-9]'))) {
    //   return '"Le mot de passe doit contenir au moins un chiffre';
    // }
    // if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
    //   return '"Le mot de passe doit contenir au moins un caractère spécial';
    // }
    return null;
  }

  InputDecoration textFieldStyle(
      BuildContext context, bool isSelected, VoidCallback onTap) {
    return InputDecoration(
      suffixIcon: GestureDetector(
          onTap: onTap,
          child: Icon(
            isSelected
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            size: 20,
            color: Colors.grey,
          )),
      contentPadding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 14.w),
      hintText: "au moins 6 caractères ",
      hintStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
          color: const Color(0xFF667085), fontWeight: FontWeight.w400),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(
            color: const Color(0xFFD0D5DD),
          )),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
          color: const Color(0xFFD0D5DD),
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(
            color: const Color(0xFFD0D5DD),
          )),
    );
  }

}
