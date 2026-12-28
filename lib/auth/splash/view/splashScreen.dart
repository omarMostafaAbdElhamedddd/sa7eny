
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sa7eny/auth/login/view/loginScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Future.delayed(const Duration(seconds: 10), () {
    //   if (!mounted) return;
    //
    //   Navigator.pushReplacement(
    //     context,
    //     PageRouteBuilder(
    //       pageBuilder: (context, a, s) {
    //         return LoginScreen();
    //       },
    //     ),
    //   );
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF080B38),
              Color(0xFF0756B9),
              Color(0xFF16C5DC),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),

          Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/images/logoforme.jpeg',
                        height: 100,
                      ),
                    ),
                  ),

            const SizedBox(height: 30),

            const Text(
              'صحيني لما أوصل',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'نام واحنا هنصحيك\nقبل ما توصل',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),
           SizedBox(height: 24,),
            CupertinoActivityIndicator(
              color: Colors.white,
              radius: 16,
            ),

            Spacer(),

            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, a, s) {
                      return LoginScreen();
                    },
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 30,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text("ابدا الان",style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold

                ),),
              ),
            ),

            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
