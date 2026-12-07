import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/Home/screens/package_add.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/Home/screens/home_detail_page.dart';
import 'features/Auth/screens/registration_page.dart';
import 'features/Profile/screens/esim_list_page.dart';
import 'features/Auth/screens/create_new_password.dart';
import 'features/Auth/screens/forgot_password.dart';
import 'features/Auth/screens/otp_page.dart';
import 'features/Profile/screens/update_profile_page.dart';
import 'features/Auth/screens/login_page.dart';
import 'features/Auth/bloc/login/login_bloc.dart';
import 'features/Auth/bloc/registration/registration_bloc.dart';
import 'main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Map<String, WidgetBuilder> get appRoutes => {

    '/login': (context) => BlocProvider(
      create: (context) => LoginBloc(),
      child: const LoginPage(),
    ),
    '/register': (context) => BlocProvider(
      create: (context) => RegistrationBloc(),
      child: const RegistrationPage(),
    ),
    '/forgotpassword': (context) => const ForgotPassword(),
    '/otppassword': (context) => const OtpPage(),
    '/createnewpassword': (context) => const Createnewpassword(),
    '/updateprofile': (context) => const UpdateProfilePage(),
    '/esimPageList': (context) => const EsimPageList(),
    '/tabbar': (context) => const Mainscreen(),
    '/packageadd':(context) => const PackageAdd(),
    '/home_page_detail': (context) {
      final country = ModalRoute.of(context)!.settings.arguments as String;
      return HomePageDetail(countryName: country);
    },
  };

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: appRoutes
    );
  }
}
