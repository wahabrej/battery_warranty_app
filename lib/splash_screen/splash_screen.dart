import 'dart:convert';

import 'package:bettery_warranty/model/user_model.dart';
import 'package:bettery_warranty/services/api_services.dart';
import 'package:bettery_warranty/utils/utils.dart';
import 'package:bettery_warranty/view/parent_screen/parent_screen.dart';
import 'package:bettery_warranty/view/pending%20screen/pendingScreen.dart';
import 'package:bettery_warranty/view_model/home_screen_provider.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:bettery_warranty/view_model/splash_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nuts_activity_indicator/nuts_activity_indicator.dart';
import 'package:provider/provider.dart';

import '../services/local_storage_services.dart';
import '../view/loginUI/loginPage.dart';
import '../view_model/notification_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final splashScreenProvider = context.read<SplashScreenProvider>();

      bool isOnline = await Utils.checkOnlineOrOffline();

      if (isOnline) {
        try {
          await splashScreenProvider.checkIsUserLogin();
        } catch (error) {
          debugPrint("Error while check User Login or not, : $error");
        }
      } else {
        debugPrint("\nDevice is offline.\n");
        await Utils.exitFromAppDialogue(context);
      }

      await Future.delayed(
        const Duration(milliseconds: 100),
      );

      if (splashScreenProvider.isLoading == false) {
        //   await context.read<HomeScreenProvider>().fetchBatteryList();
        if (splashScreenProvider.isLogIn == true) {
          final homeScreenProvider = context.read<HomeScreenProvider>();
          await homeScreenProvider.fetchAllRegisteredBattery();

          // await context.read<NotificationProvider>().fetchNotification();
          // await homeScreenProvider.fetchAllRegisteredBattery();
          if (homeScreenProvider.allRegisteredBatteryList?.batteries
                      ?.where((item) => item.status == "PENDING")
                      .toList()
                      .length ==
                  0 ||
              homeScreenProvider.allRegisteredBatteryList?.batteries
                      ?.where((item) => item.status == "PENDING")
                      .toList() ==
                  null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => ParentScreens(),
              ),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => Pendingscreen(),
              ),
            );
          }
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPage(),
            ),
          );
        }
      }
    });

    // Future.delayed(const Duration(seconds: 2), () {
    //   if (FirebaseAuth.instance.currentUser != null) {
    //     Navigator.pushReplacement(
    //       context,
    //       MaterialPageRoute(
    //         builder: (context) => ParentScreens(),
    //       ),
    //     );
    //   } else {
    //     Navigator.pushReplacement(
    //       context,
    //       MaterialPageRoute(
    //         builder: (context) => LoginPage(),
    //       ),
    //     );
    //   }
    // });
  }

  // bool isLoading = false;
  // bool isLogIn = false;
  //
  // Future<void> checkIsUserLogin() async {
  //   // await HiveServices.removeFromHive(boxName: "currentUser");
  //
  //   bool isOnline = await Utils.checkOnlineOrOffline();
  //   if (isOnline) {
  //     var userData = await HiveServices.getFromHive(boxName: "user");
  //
  //     if (userData != null) {
  //       final response = await ApiServices.fetchFromApi(
  //         url: '${ApiServices.baseUrl}/users/verify',
  //         header: userData['token'],
  //       );
  //
  //       final decodedApiData = jsonDecode(response.body);
  //
  //       if (decodedApiData["success"] == true) {
  //         context.read<LoginScreenProvider>().setUserData(decodedApiData);
  //         await HiveServices.saveToHive(
  //             boxName: 'user',
  //             data: context.read<LoginScreenProvider>().userData);
  //         //final decodedData = jsonDecode(userData);
  //         debugPrint("\n\nfrom api, decoded data : $decodedApiData\n\n");
  //       } else {
  //         await HiveServices.removeFromHive(boxName: 'user');
  //         debugPrint("\nToken is Expired.\nLogin screen redirecting...\n");
  //         setState(() {
  //           isLogIn = false;
  //           isLoading = false;
  //         });
  //       }
  //
  //       setState(() {
  //         isLogIn = true;
  //         isLoading = false;
  //       });
  //     } else {
  //       setState(() {
  //         isLogIn = false;
  //         isLoading = false;
  //       });
  //     }
  //   } else {
  //     debugPrint("\nDevice is offline.\n");
  //     await Utils.exitFromAppDialogue(context);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 50,
          ),
          Center(
            child: Image.asset(
              "assets/splash_screen/vector.png",
              width: 200.w,
              height: 200.h,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(
            height: 100,
          ),
          NutsActivityIndicator(
            activeColor: Colors.black45,
            inactiveColor: Colors.white54,
            tickCount: 8,
            relativeWidth: 0.8,
            radius: 16,
            startRatio: 0.4,
            animationDuration: Duration(milliseconds: 800),
          ),
        ],
      ),
    );
  }
}
