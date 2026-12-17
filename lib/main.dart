
import 'package:flutter/material.dart';
import 'package:sa7eny/auth/forgetpasword/view/sucsesresetpassword.dart';

import 'auth/splash/view/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
    fontFamily: 'Cairo',
  ),
      debugShowCheckedModeBanner: false,
    
      title: 'Se7eny',
      // theme: ThemeData(
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),
      home:SplashScreen(),
    );
  }
}
