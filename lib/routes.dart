import 'package:donate_app/app.dart';
import 'package:donate_app/features/auth/screen/forgot_screen.dart';
import 'package:donate_app/features/auth/screen/login_screen.dart';
import 'package:donate_app/features/charity/screen/dashboard_charit_screen.dart';
import 'package:get/get.dart';

import 'features/auth/screen/register_screen.dart';
import 'features/charity/screen/request_donation_screen.dart';
import 'features/home/screen/home_screen.dart';

class Routes {
  static const String initialRoute = "/loginScreen";

  static const String loginScreen = "/loginScreen";
  static const String forgotScreen = "/ForgotScreen";
  
  static const String registerScreen = "/registerScreen";
  static const String forgetPasswordScreen = "/forgetPasswordScreen";
  static const String requestDonationScreen="/requestDonationScreen";



  static const String donationScreen = '/donationScreen';
  static const String donationDetailsScreen = '/donationDetailsScreen';
  static const String homeScreen = '/HomeScreen';
  static const String mainScreen = '/mainScreen';


  static const String dashboardCharitScreen= '/dashboardCharitScreen';

  static List<GetPage> pages = [
    GetPage(
      name: homeScreen,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: mainScreen,
      page: () => const MainScreen(),
    ),
    GetPage(
      name: loginScreen,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: registerScreen,
      page: () => const RegisterScreen(),
    ),
    GetPage(
      name: forgotScreen,
      page: () => const ForgotScreen(),
    ),
    GetPage(
      name: requestDonationScreen,
      page: () => const RequestDonationScreen(),
    ),
    GetPage(
      name: dashboardCharitScreen,
      page: () =>  const DashboardCharitScreen(),
    ),
    
  ];
}
