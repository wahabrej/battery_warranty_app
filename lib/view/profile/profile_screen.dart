import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/view/profile/widget/bottom_sheet_widget.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:bettery_warranty/view_model/profile_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../view_model/home_screen_provider.dart';
import '../contact_as_footer/contact_as_footer.dart';
import 'full_screen_image.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {


  late TextEditingController deleteAccountEmailController;

    late TextEditingController deleteAccountPasswordController;
  @override
  void initState() {
    deleteAccountEmailController = TextEditingController();
    deleteAccountPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    deleteAccountEmailController.dispose();
    deleteAccountPasswordController.dispose();

    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20.w, right: 20.w, top: 50,
            // bottom: 79.h
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipOval(
                            child: Consumer<LoginScreenProvider>(
                                builder: (_, loginScreenProvider, child) {
                              return loginScreenProvider
                                          .userData?.user?.image ==
                                      null
                                  ? Image.asset(
                                      'assets/images/default_profile_pic.png',
                                      // Default image
                                      width: 50.w,
                                      height: 50.h,
                                      fit: BoxFit.cover,
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        if (loginScreenProvider
                                                .userData?.user?.image !=
                                            null) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  FullScreenImage(
                                                      imageUrl:
                                                          loginScreenProvider
                                                              .userData!
                                                              .user!
                                                              .image!,
                                                      isNetworkImage: true),
                                            ),
                                          );
                                        }
                                      },
                                      child: Hero(
                                        tag: "fullScreenImage",
                                        child: Image.network(
                                          loginScreenProvider
                                                  .userData?.user?.image ??
                                              "",
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                          loadingBuilder: (context, child,
                                              loadingProgress) {
                                            if (loadingProgress == null)
                                              return child; // Image is fully loaded
                                            return Center(
                                              child: CircularProgressIndicator(
                                                value: loadingProgress
                                                            .expectedTotalBytes !=
                                                        null
                                                    ? loadingProgress
                                                            .cumulativeBytesLoaded /
                                                        (loadingProgress
                                                                .expectedTotalBytes ??
                                                            1)
                                                    : null,
                                              ),
                                            );
                                          },
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return Icon(Icons
                                                .error); // Show an error icon if the image fails to load
                                          },
                                        ),
                                      ),
                                    );
                            }),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Consumer<LoginScreenProvider>(
                                builder: (_, loginScreenProvider, child) {
                              return Text(
                                loginScreenProvider.userData?.user?.name ??
                                    "No name",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                      fontSize: 19.sp,
                                      color: Color(0xff141416),
                                      fontWeight: FontWeight.w500,
                                    ),
                                maxLines: 2,
                                softWrap: true,
                              );
                            }),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, '/${RouteName.profileEditScreen}');
                            },
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Color(0xffECEFF3),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Colors.transparent, width: 1),
                              ),
                              child: Image.asset(
                                'assets/icons/edit.png',
                                width: 14,
                                height: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 50.h),
                      Container(
                        //   height: 154.h,
                        width: 332.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 20.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border:
                              Border.all(color: Color(0xffECEFF3), width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Email",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: Color(0xff777E90),
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                            SizedBox(height: 4.h),
                            Consumer<LoginScreenProvider>(
                                builder: (_, loginScreenProvider, child) {
                              return Text(
                                loginScreenProvider.userData?.user?.email ??
                                    "No email",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        fontSize: 14.sp,
                                        color: Color(0xff141416),
                                        fontWeight: FontWeight.w500),
                              );
                            }),
                            SizedBox(height: 12.h),
                            Text(
                              "Phone",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: Color(0xff777E90),
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                            SizedBox(
                              height: 4.h,
                            ),
                            Consumer<LoginScreenProvider>(
                                builder: (_, loginScreenProvider, child) {
                              return Text(
                                loginScreenProvider.userData?.user?.phone ??
                                    "(239) 555-0108",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 14.sp,
                                      color: Color(0xff141416),
                                      fontWeight: FontWeight.w500,
                                    ),
                              );
                            }),
                            SizedBox(
                              height: 12.h,
                            ),
                            Text(
                              "Address",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: Color(0xff777E90),
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                            SizedBox(height: 4.h),
                            Consumer<LoginScreenProvider>(
                                builder: (_, loginScreenProvider, child) {
                              return Text(
                                loginScreenProvider.userData?.user?.address ??
                                    "No Address",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 14.sp,
                                      color: Color(0xff141416),
                                      fontWeight: FontWeight.w500,
                                    ),
                              );
                            }),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      GestureDetector(
                        onTap: () async {
                          context.read<HomeScreenProvider>().refreshPage();

                          //parentScreenProvider.onSelectedIndex(0);

                          await context.read<ProfileScreenProvider>().logOut();

                          // context.read<LoginScreenProvider>().setUserData(null);
                          //

                          // if (profileProvider.isLogOutSuccessful == true) {
                          // Navigator.of(context).pushNamedAndRemoveUntil(
                          //   MaterialPageRoute(builder: (context) => HomeScreen()),
                          //       (Route<dynamic> route) => false, // Remove all previous routes
                          // );
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/${RouteName.loginPage}',
                            (Route<dynamic> route) => false,
                          );
                          // }
                        },
                        child: Container(
                          //   height: 72,
                          //width: 332,
                          padding: EdgeInsets.only(
                              left: 20.w, top: 15, bottom: 15, right: 30.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border:
                                Border.all(color: Color(0xffECEFF3), width: 2),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                           // spacing: 5.w,
                            children: [
                              Expanded(
                                flex: 1,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Image.asset(
                                    'assets/images/arrow.png',
                                    height: 39,
                                    width: 39,
                                  ),
                                ),
                              ),
                              //SizedBox(width: 10.w),
                              Expanded(
                                flex: 4,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Déconnexion",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                          color: Color(0xff141416),
                                          fontWeight: FontWeight.w400,
                                        ),
                                    maxLines: 2,
                                    softWrap: true,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 24.h,
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: TextButton(
                          onPressed: () {
                            showDeleteAccountBottomSheet(
                              context: context,
                            emailController: deleteAccountEmailController,
                            passwordController: deleteAccountPasswordController,);
                          },
                          child: Text(
                            "Supprimer le compte ?",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 12.sp,
                                  color: Color(0xFFE11E1B),
                                  fontWeight: FontWeight.w400,
                                ),
                            maxLines: 2,
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: ContactToCompany(),

                // ContactToCompany(),
              ),
              SizedBox(
                height: 110,
              )
            ],
          ),
        ),
      ),
    );
  }
}
