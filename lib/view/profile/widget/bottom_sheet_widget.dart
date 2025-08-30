import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../view_model/profile_screen_provider.dart';

InputDecoration inputDecoration(
    {required BuildContext context,
    String? hinText,
    String? labelText,
    Widget? suffixIcon}) {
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

void showDeleteAccountBottomSheet(
    {required BuildContext context,
    required TextEditingController emailController,
    required TextEditingController passwordController}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    useSafeArea: true,

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(16.r),
      ),
    ),
    isScrollControlled: true,
    builder: (context) {
      return Container(
        width: double.infinity,
        height: 400.h,
        padding: EdgeInsets.all(20.r),
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
         // left: 16.w,
        //  right: 16.w,
         // top: 20.h,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      emailController.clear();
                      passwordController.clear();
                      context.read<ProfileScreenProvider>().onTextChanged("", "");
                      Navigator.pop(context);
                    }),
              ),

              // Title
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Supprimer votre compte ?",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 16.sp,
                      color: Color(0xff141416),
                      fontWeight: FontWeight.w600),
                ),
              ),
               SizedBox(height: 9.h),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Cette action est irréversible. Toutes vos données seront définitivement supprimées.",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp,
                        color: Color(0xff141416),
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ),
              const SizedBox(height: 20),

              // Email Input Field
              TextField(
                controller: emailController,
                onChanged: (value) {
                  context.read<ProfileScreenProvider>().onTextChanged(
                      emailController.text, passwordController.text);
                },
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Color(0xff1D1F2C),
                      fontWeight: FontWeight.w400,
                    ),
                decoration: inputDecoration(
                  context: context,
                  hinText: "E-mail",
                ),
              ),
              const SizedBox(height: 12),

              // Password Input Field
              TextField(
                  onChanged: (value) {
                    context.read<ProfileScreenProvider>().onTextChanged(
                        emailController.text, passwordController.text);
                  },
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Color(0xff1D1F2C),
                        fontWeight: FontWeight.w400,
                      ),
                  controller: passwordController,
                  obscureText: true,
                  decoration: inputDecoration(
                    context: context,
                    hinText: "Mot de passe",
                  )),
              const SizedBox(height: 20),

              // Delete Account Button
              Consumer<ProfileScreenProvider>(
                  builder: (_, profileScreenProvider, child) {
                return profileScreenProvider.isDeletingLoading
                    ? Center(
                        child:
                            const CircularProgressIndicator(color: Colors.blue))
                    : Column(
                        spacing: 10.h,
                        children: [
                          if (profileScreenProvider.deleteProgress > 0)
                            LinearProgressIndicator(
                              value: profileScreenProvider.deleteProgress,
                              backgroundColor: Color(0xffECEFF3),
                              color: Colors.red,
                              minHeight: 10,
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                          GestureDetector(
                            onLongPressStart: (_) {
                              if (profileScreenProvider.canSubmit.value) {
                                profileScreenProvider.startProgress(context);
                              }
                            },
                            onLongPressEnd: (_) =>
                                profileScreenProvider.cancelProgress(),
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(8.r),
                              height: 48.h,
                              decoration: BoxDecoration(
                                color: (profileScreenProvider.canSubmit.value)
                                    ? const Color(0xFFE11E1B) // Red when filled
                                    : Color(0xffECEFF3), // Grey when empty
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              // (profileScreenProvider.canSubmit.value)
                              //     ? () async {
                              //         await profileScreenProvider.userDelete();
                              //         if (profileScreenProvider.isDeletedSuccessfully) {
                              //           Navigator.pushNamedAndRemoveUntil(
                              //             context,
                              //             '/${RouteName.splashScreen}',
                              //             (Route<dynamic> route) => false,
                              //           );
                              //         } else {
                              //           Utils.showToast(
                              //             message: "Échec de la suppression du compte !",
                              //             backgroundColor: Colors.red,
                              //           );
                              //         }
                              //       }
                              //     :
                              //  null,
                              child: Center(
                                child: Text(
                                  "Maintenir pour supprimer",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color:
                                            profileScreenProvider.canSubmit.value
                                                ? Colors.white
                                                : Color(0xff1D1F2C),
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
              }),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      );
    },
  );
}
