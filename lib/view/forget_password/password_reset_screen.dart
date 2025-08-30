import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/view/forget_password/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordResetScreen extends StatefulWidget {
  const PasswordResetScreen({super.key});

  @override
  State<PasswordResetScreen> createState() => _PasswordResetScreenState();
}

class _PasswordResetScreenState extends State<PasswordResetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Réinitialisation du mot de passe ",
                  maxLines: 2,
                  softWrap: true,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: const Color(0xFF382F2C),
                        fontWeight: FontWeight.w600,
                      )),
              SizedBox(
                height: 16.h,
              ),
              Text(
                '''Votre mot de passe a été réinitialisé avec succès.
Cliquez sur confirmer pour définir un nouveau mot de passe.''',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: const Color(0xFF4A4C56),
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(
                height: 52.h,
              ),
              appButton(
                title: Text(
                  "Confirmer",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w600, color: Colors.white),
                ),
                bgColor: const Color(0xFFE11E1B),
                onTap: () {
                  Navigator.pushNamed(
                      context, "/${RouteName.setNewPasswordScreen}");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
