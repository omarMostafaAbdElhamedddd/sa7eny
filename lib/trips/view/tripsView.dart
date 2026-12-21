import 'package:flutter/material.dart';
import '../../settings/view/settingsView.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF3F7FF),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(

                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'سجل الرحلات',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,

                      ),
                    ),
                    Icon(Icons.calendar_month_outlined),

                  ],
                ),
              ),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF0756B9),
                      Color(0xFF1684E8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          '12',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'عدد الرحلات',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 40,
                      child: VerticalDivider(
                        color: Colors.white38,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          '4',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'كم رحله هذه الشهر',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '4 رحلات',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      'مايو 2025',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: const [
                    TripCard(
                      title: 'مول العرب - المهندسين',
                      date: '12 مايو، 2025',
                      distance: '25 كم',
                      icon: Icons.send_outlined,
                      color: Color(0xFF3985D8),
                      status: 'تم التوصيل',
                    ),
                    TripCard(
                      title: 'ميدان التحرير',
                      date: '10 مايو، 2025',
                      distance: '15 كم',
                      icon: Icons.send_outlined,
                      color: Color(0xFFFFA45B),
                      status: 'تم التوصيل',
                    ),
                    TripCard(
                      title: 'محطة مترو المعادي',
                      date: '8 مايو، 2025',
                      distance: '12 كم',
                      icon: Icons.close,
                      color: Colors.grey,
                      status: 'ملغي',
                    ),
                    TripCard(
                      title: 'مطار القاهرة الدولي',
                      date: '5 مايو، 2025',
                      distance: '30 كم',
                      icon: Icons.send_outlined,
                      color: Color(0xFF3985D8),
                      status: 'تم التوصيل',
                    ),
                    TripCard(
                      title: 'مول العرب - المهندسين',
                      date: '12 مايو، 2025',
                      distance: '25 كم',
                      icon: Icons.send_outlined,
                      color: Color(0xFF3985D8),
                      status: 'تم التوصيل',
                    ),
                    TripCard(
                      title: 'ميدان التحرير',
                      date: '10 مايو، 2025',
                      distance: '15 كم',
                      icon: Icons.send_outlined,
                      color: Color(0xFFFFA45B),
                      status: 'تم التوصيل',
                    ),
                    TripCard(
                      title: 'محطة مترو المعادي',
                      date: '8 مايو، 2025',
                      distance: '12 كم',
                      icon: Icons.close,
                      color: Colors.grey,
                      status: 'ملغي',
                    ),
                    TripCard(
                      title: 'مطار القاهرة الدولي',
                      date: '5 مايو، 2025',
                      distance: '30 كم',
                      icon: Icons.send_outlined,
                      color: Color(0xFF3985D8),
                      status: 'تم التوصيل',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 1,
          selectedItemColor: const Color(0xFF0756B9),
          unselectedItemColor: Colors.blueGrey.shade300,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            if (index == 2) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'الرئسيه',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'رحلاتي',
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined),
                label: 'الإعدادات'
            ),
          ],
        ),
      ),
    );
  }
}

class TripCard extends StatelessWidget {
  final String title;
  final String date;
  final String distance;
  final IconData icon;
  final Color color;
  final String status;

  const TripCard({
    super.key,
    required this.title,
    required this.date,
    required this.distance,
    required this.icon,
    required this.color,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    Icon(Icons.access_time,size: 12,),
                    Text(
                      date,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.notifications,size: 12,),
                    Text(
                      distance,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 9,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: status == 'ملغي'
                  ? Colors.grey.shade100
                  : Colors.green.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: status == 'ملغي'
                    ? Colors.grey
                    : Colors.green,
                fontSize: 9,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
