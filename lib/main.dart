import 'package:flutter/material.dart';
import 'package:flutter_application_1/Home/home_detail_page.dart';
import 'package:flutter_application_1/auth/screens/registration_page.dart';
import 'package:flutter_application_1/auth/screens/create_new_password.dart';
import 'package:flutter_application_1/auth/screens/forgot_password.dart';
import 'package:flutter_application_1/auth/screens/otp_page.dart';
import 'Profile/update_profile_page.dart';
import 'auth/screens/login_page.dart';
import 'package:flutter_application_1/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register':(context) => const RegistrationPage(),
        '/forgotpassword':(context) => const ForgotPassword(),
        '/otppassword':(context) => const OtpPage(),
        '/createnewpassword':(context) => const Createnewpassword(),
        '/updateprofile':(context) => const UpdateProfilePage(),
        '/tabbar':(context) => const Mainscreen(),
        '/home_page_detail':(context) {
          final country = ModalRoute.of(context)!.settings.arguments as String;
          return HomePageDetail(countryName: country);
        } 
      },
      home: LoginPage(),
    );
  }
}