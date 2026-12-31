import 'package:flutter/material.dart';
import '../../../helper/constManager.dart';
import '../../../helper/widgets/mainButton.dart';
import '../../../root/view/rootView.dart';
import '../../register/view/registerScreen.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constmanager.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: 120,
                    ),
                  ),

                  const SizedBox(height: 45),

                  Center(
                    child: const Text(
                      'أهلاً بعودتك!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Center(
                    child: const Text(
                      'سجل دخولك علشان نساعدك توصل بأمان',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 45),

                  const Text(
                    'رقم الهاتف',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: '10 1234 56 78',
                      prefixIcon: const Icon(Icons.phone),
                      suffixIcon: const Padding(
                        padding: EdgeInsets.all(12),
                        child: Text(
                          'EG +20',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'كلمة المرور',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'أدخل كلمة المرور',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: const Icon(
                        Icons.visibility_outlined,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'نسيت كلمة المرور؟',
                      style: TextStyle(
                        color: Color(0xFF0756B9),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  MainButton(
                    text: "تسجيل دخول",
                    onPressed: (){
                      Navigator.push(context, PageRouteBuilder(pageBuilder: (context,a,s){
                        return RootView();
                      }));
                    },
                  ),
                  const SizedBox(height: 30),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          'ليس لديك حساب؟ ',
                        style: TextStyle(
                          fontSize: 12
                        ),
                      ),
                      InkWell(
                       onTap: (){
                         Navigator.push(context,PageRouteBuilder(pageBuilder: (context,a,c){
                           return RegisterScreen();
                         }));
                       },
                        child: Text(
                            'إنشاء حساب جديد',
                          style: TextStyle(
                              fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Constmanager.primaryColor
                          ),
                        ),
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
