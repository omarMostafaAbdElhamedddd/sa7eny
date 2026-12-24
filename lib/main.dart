import 'package:flutter/material.dart';
import 'package:sa7eny/auth/ChooseDirection1/ChooseDirection1.dart';
import 'package:sa7eny/auth/ChooseDirection2/ChooseDirection2.dart';
import 'package:sa7eny/auth/ForgetPassword/View/ForgetPasswordScreen.dart';
import 'package:sa7eny/auth/HomeScreen/View/HomeScreen.dart';
import 'package:sa7eny/auth/Register/View/RegisterScreen.dart';
import 'package:sa7eny/auth/ResetPassword/View/ResetPasswordScreen.dart';
import 'package:sa7eny/auth/login/view/loginScreen.dart';
import 'auth/splash/view/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Se7eny',
      // theme: ThemeData(
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),
      home:ChooseDirection1(),
    );
  }
}
