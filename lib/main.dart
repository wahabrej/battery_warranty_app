import 'package:bettery_warranty/services/notification_services.dart';
import 'package:bettery_warranty/splash_screen/splash_screen.dart';
import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/view/forget_password/email_verification_screen.dart';
import 'package:bettery_warranty/view/forget_password/password_reset_screen.dart';
import 'package:bettery_warranty/view/forget_password/set_new_password_screen.dart';
import 'package:bettery_warranty/view/battary/battary_screen.dart';
import 'package:bettery_warranty/view/demand_%20validation/demand_validation_success.dart';
import 'package:bettery_warranty/view/home_screen/home_screen.dart';
import 'package:bettery_warranty/view/home_screen/successful_popup_screen/successful_popup_screen.dart';
import 'package:bettery_warranty/view/home_screen/view_details_screen.dart';
import 'package:bettery_warranty/view/loginUI/PassSet_screen.dart';
import 'package:bettery_warranty/view/loginUI/loginPage.dart';
import 'package:bettery_warranty/view/loginUI/password_otp_screen.dart';
import 'package:bettery_warranty/view/loginUI/registration_page.dart';
import 'package:bettery_warranty/view/notification/notification_details_screen.dart';
import 'package:bettery_warranty/view/notification/notification_screen.dart';
import 'package:bettery_warranty/view/parent_screen/parent_screen.dart';
import 'package:bettery_warranty/view/pending%20screen/pendingScreen.dart';
import 'package:bettery_warranty/view/profile/profile_edit_screen.dart';
import 'package:bettery_warranty/view/profile/profile_screen.dart';
import 'package:bettery_warranty/view_model/auth_provider.dart';
import 'package:bettery_warranty/view/battery_warranty_validation/validation_request_screen.dart';
import 'package:bettery_warranty/view_model/battary_detail_provider.dart';
import 'package:bettery_warranty/view_model/batter_warranty_validation_provider.dart';
import 'package:bettery_warranty/view_model/battery_validation_screen_provider.dart';
import 'package:bettery_warranty/view_model/forgot_password_providers/email_verification_screen_provider.dart';
import 'package:bettery_warranty/view_model/edit_profile_screen_provider.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:bettery_warranty/view_model/notification_provider.dart';
import 'package:bettery_warranty/view_model/parent_screen_provider.dart';
import 'package:bettery_warranty/view_model/registerReq_provider.dart';
import 'package:bettery_warranty/view_model/signup_auth_provider.dart';
import 'package:bettery_warranty/view_model/profile_screen_provider.dart';
import 'package:bettery_warranty/view_model/splash_screen_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'view_model/forgot_password_providers/set_new_password_screen_provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set device orientation to portrait
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Hive.initFlutter();
  await Hive.openBox('userBox'); // Open the Hive box for login data

  // Ensure ScreenUtil is ready
  await ScreenUtil.ensureScreenSize();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions
        .currentPlatform, // Firebase options for the current platform
  );

  final notificationService = NotificationServices();
  await notificationService.initialize();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  static const deviceWidth = 375.0;
  static const deviceHeight = 812.0;

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LoginScreenProvider>(
          create: (_) => LoginScreenProvider(),
        ),
        ChangeNotifierProxyProvider<LoginScreenProvider, SplashScreenProvider>(
          create: (_) => SplashScreenProvider(LoginScreenProvider()),
          update: (_, loginScreenProvider, splashScreenProvider) =>
              SplashScreenProvider(loginScreenProvider),
        ),
        ChangeNotifierProxyProvider<LoginScreenProvider, HomeScreenProvider>(
          create: (_) => HomeScreenProvider(LoginScreenProvider()),
          update: (_, loginScreenProvider, homeScreenProvider) =>
              HomeScreenProvider(loginScreenProvider),
        ),
        ChangeNotifierProvider<ParentScreensProvider>(
          create: (_) => ParentScreensProvider(),
        ),
        ChangeNotifierProvider<SetNewPasswordScreenProvider>(
          create: (_) => SetNewPasswordScreenProvider(),
        ),
        ChangeNotifierProvider(create: (_) => BatteryDetailsProvider()),
        ChangeNotifierProxyProvider<LoginScreenProvider, NotificationProvider>(
          create: (_) => NotificationProvider(LoginScreenProvider()),
          update: (_, loginScreenProvider, notificationProvider) =>
              NotificationProvider(loginScreenProvider),
        ),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(
          create: (_) => BatteryDetailsProvider(),
        ),
        ChangeNotifierProvider<BatteryValidationScreenProvider>(
          create: (_) => BatteryValidationScreenProvider(),
        ),
        ///////////////


        ChangeNotifierProxyProvider<LoginScreenProvider, ProfileScreenProvider>(
          create: (_) => ProfileScreenProvider(LoginScreenProvider()),
          update: (_, loginScreenProvider, profileScreenProvider) =>
              ProfileScreenProvider(loginScreenProvider),
        ),
        /////////////////////



        ChangeNotifierProxyProvider<LoginScreenProvider,
            EditProfileScreenProvider>(
          create: (_) => EditProfileScreenProvider(LoginScreenProvider()),
          update: (_, loginScreenProvider, editProfileScreenProvider) =>
              EditProfileScreenProvider(loginScreenProvider),
        ),
        ChangeNotifierProxyProvider2<LoginScreenProvider, HomeScreenProvider,
            BatteryWarrantyValidationProvider>(
          create: (_) => BatteryWarrantyValidationProvider(
              LoginScreenProvider(), HomeScreenProvider(LoginScreenProvider())),
          update:
              (_, loginScreenProvider, homeScreenProvider, warrantyProvider) =>
                  BatteryWarrantyValidationProvider(
                      loginScreenProvider, homeScreenProvider),
        ),
        ChangeNotifierProvider<EmailVerificationScreenProvider>(
          create: (_) => EmailVerificationScreenProvider(),
        ),
        ChangeNotifierProvider<SignupAuthProvider>(
          create: (_) => SignupAuthProvider(),
        ),
        ChangeNotifierProvider(create: (_) => RegisterreqProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(deviceWidth, deviceHeight),
        minTextAdapt: true,
        builder: (context, child) {
          return MaterialApp(
              navigatorKey: navigatorKey,
              theme: ThemeData(
                scaffoldBackgroundColor: Colors.white,
                bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                  backgroundColor: Colors.white,
                  selectedItemColor: Color(0xFFE11E1B),
                  unselectedItemColor: Colors.grey,
                  showUnselectedLabels: false,
                  showSelectedLabels: false,
                  // Dark background color
                  type: BottomNavigationBarType.fixed,
                  selectedLabelStyle: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors
                        .grey, // Explicitly set grey for unselected labels
                  ),
                ),

                //  setting-up textTheme globally according to figma and use screen_util feature for responsiveness
                textTheme: TextTheme(
                  headlineLarge: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 48.sp,
                    //height: 45.h,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  headlineMedium: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 24.sp,
                    //height: 40.h,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  headlineSmall: TextStyle(
                    fontFamily: 'Menseal',
                    fontSize: 20.sp,
                    //height: 30.h,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  titleLarge: GoogleFonts.inter(
                    fontSize: 18.sp,
                    //height: 30.h,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                  bodyLarge: GoogleFonts.inter(
                    fontSize: 16.sp,
                    //height: 22.h,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  bodyMedium: GoogleFonts.inter(
                    fontSize: 14.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  bodySmall: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                  labelLarge: TextStyle(
                      fontFamily: 'Menseal',
                      fontSize: 10.sp,
                      // height: 11.h,
                      fontWeight: FontWeight.normal,
                      color: Colors.black),
                ),
              ),
              debugShowCheckedModeBanner: false,
              initialRoute: '/',
              routes: {
                '/': (context) => SplashScreen(),
                // '/${RouteName.pendingScreen}': (context) => Pendingscreen(),
                '/${RouteName.parentScreen}': (context) => ParentScreens(),
                '/${RouteName.homeScreen}': (context) => HomeScreen(),
                '/${RouteName.battaryScreen}': (context) => BatteryScreen(),
                '/${RouteName.profileScreen}': (context) => ProfileScreen(),
                '/${RouteName.notificationScreen}': (context) =>
                    NotificationScreen(),
                '/${RouteName.demandValidationSuccess}': (context) =>
                    DemandValidationSuccess(),
                '/${RouteName.viewDetailsOfBatteryScreen}': (context) =>
                    ViewDetailsScreen(),
                '/${RouteName.emailVerificationScreen}': (context) =>
                    EmailVerificationScreen(),
                '/${RouteName.passwordResetScreen}': (context) =>
                    PasswordResetScreen(),
                '/${RouteName.setNewPasswordScreen}': (context) =>
                    SetNewPasswordScreen(),
                '/${RouteName.splashScreen}': (context) => SplashScreen(),
                '/${RouteName.loginPage}': (context) => LoginPage(),
                '/${RouteName.registrationPage}': (context) =>
                    RegistrationPage(),
                '/${RouteName.profileEditScreen}': (context) =>
                    ProfileEditScreen(),
                '/${RouteName.batteryValidationScreen}': (context) =>
                    BatteryValidationRequestScreen(),
                '/${RouteName.successfulPopupScreen}': (context) =>
                    SuccessfulPopupScreen(),
                '/${RouteName.notificationDetailsScreen}': (context) =>
                    NotificationDetailsScreen(),
                '/${RouteName.passwordOtpScreen}': (context) =>
                    PasswordOtpScreen(),

                '/${RouteName.PasswordsetScreen}': (context) => MyPasswordSet(),

                '/${RouteName.pendingScreen}': (context) => Pendingscreen(),

                // '/${RouteName.PasswordsetScreen}': (context) => MyWidget(),
              }
              // home: HomeScreen(),
              );
        },
      ),
    );
  }
}
