import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sa7eny/settings/view/settingsView.dart';
import 'package:sa7eny/trips/view/tripsView.dart';

import '../../home/view/homeView.dart';

class RootView extends StatefulWidget {
  const RootView({super.key});

  @override
  State<RootView> createState() => _RootViewState();
}

class _RootViewState extends State<RootView> {

  int currentIndex = 0;

  List<Widget> pages = [
    HomeScreen(), // 0
    TripsScreen(),   // 1
    SettingsScreen(), //2
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
       bottomNavigationBar:BottomNavigationBar(
         currentIndex: currentIndex,
         onTap: (index){
           currentIndex = index;
           setState(() {
           });
         },
         unselectedLabelStyle: TextStyle(
             color: Colors.grey,
             fontSize: 10,
             fontWeight: FontWeight.w600
         ),
           unselectedItemColor: Colors.grey,
           selectedItemColor: Colors.blue,
         selectedLabelStyle: TextStyle(
           color: Colors.blue,
           fontSize: 12,
           fontWeight: FontWeight.bold
         ),
           items: [
             BottomNavigationBarItem(icon: Icon(Icons.home,size: 16,),label: "الرئيسية"), //0
             BottomNavigationBarItem(icon: Icon(Icons.history,size: 16,),label: "رحلاتي"), //1
             BottomNavigationBarItem(icon: Icon(Icons.settings,size: 16,),label: "الإعدادات"), //2

         ]) ,
    );
  }
}
