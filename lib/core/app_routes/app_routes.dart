import 'package:get/get.dart';
import 'package:text_save/presentation/screen/add_text/add_text.dart';
import 'package:text_save/presentation/screen/auth/log_in_screen/log_in_screen.dart';
import 'package:text_save/presentation/screen/auth/log_in_screen_test.dart';
import 'package:text_save/presentation/screen/auth/sing_up_screen/sign_up_screen.dart';
import 'package:text_save/presentation/screen/auth/verify_email/verify_email.dart';
import 'package:text_save/presentation/screen/auth/verify_otp/verify_otp.dart';
import 'package:text_save/presentation/screen/home_screen/home_screen.dart';
import 'package:text_save/presentation/screen/onboarding_screen/onboarding_screen.dart';
import 'package:text_save/presentation/screen/profile_screen/account_setting_screen/account_setting_screen.dart';
import 'package:text_save/presentation/screen/profile_screen/profile_screen.dart';
import 'package:text_save/presentation/screen/text_details/text_details.dart';

class AppRoutes {
  static const String onboardingScreen = "/onboardingScreen";
  static const String logInScreen = "/logInScreen";
  static const String signUpScreen = "/signUpScreen";
  static const String verifyEmail = "/verifyEmail";
  static const String verifyOtp = "/verifyOtp";
  static const String logInScreenTest = "/logInScreenTest";
  static const String homeScreen = "/homeScreen";
  static const String addText = "/addText";
  static const String textDetails = "/textDetails";
  static const String profileScreen = "/profileScreen";
  static const String accountSettingScreen = "/accountSettingScreen";

  static List<GetPage> myPage = [
    GetPage(name: onboardingScreen, page: () => OnboardingScreen()),
    GetPage(name: logInScreen, page: () => LogInScreen()),
    GetPage(name: signUpScreen, page: () => SignUpScreen()),
    GetPage(name: verifyEmail, page: () => VerifyEmail()),
    GetPage(name: verifyOtp, page: () => VerifyOtp()),
    GetPage(name: logInScreenTest, page: () => LogInScreenTest()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: textDetails, page: () => TextDetails()),
    GetPage(name: addText, page: () => AddText()),
    GetPage(name: profileScreen, page: () => ProfileScreen()),
    GetPage(name: accountSettingScreen, page: () => AccountSettingScreen()),
  ];
}
