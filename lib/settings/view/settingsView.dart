
import 'package:flutter/material.dart';

import '../../trips/view/tripsView.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF3F7FF),

        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'الإعدادات',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // USER INFORMATION
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 18),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF0756B9),
                        Color(0xFF1684E8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFB36B),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'أحمد محمد',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              '+20 10 1234 5678',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              'ahmed@gmail.com',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Icon(
                        Icons.chevron_left,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const SettingsTitle(
                  title: 'إعدادات التطبيق',
                ),

                const SettingsItem(
                  title: 'صوت التنبيه',
                  icon: Icons.volume_up_outlined,
                ),

                const SettingsItem(
                  title: 'الإشعارات',
                  icon: Icons.notifications_none,
                  showSwitch: true,
                ),

                const SettingsItem(
                  title: 'اللغة',
                  icon: Icons.language,
                ),

                const SizedBox(height: 15),

                const SettingsTitle(
                  title: 'الحساب والخصوصية',
                ),

                const SettingsItem(
                  title: 'تغيير كلمة المرور',
                  icon: Icons.lock_outline,
                ),

                const SettingsItem(
                  title: 'سياسة الخصوصية',
                  icon: Icons.verified_user_outlined,
                ),

                const SettingsItem(
                  title: 'الشروط والأحكام',
                  icon: Icons.info_outline,
                ),

                const SizedBox(height: 15),

                // LOGOUT BUTTON
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 18),
                  width: double.infinity,
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.popUntil(
                        context,
                            (route) => route.isFirst,
                      );
                    },
                    icon: const Icon(
                      Icons.logout,
                      color: Colors.red,
                    ),
                    label: const Text(
                      'تسجيل الخروج',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFFFF1F1),
                      padding: const EdgeInsets.all(15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  'جميع الحقوق محفوظة - صحيني لما أوصل',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),

        // BOTTOM NAVIGATION
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 1,
          selectedItemColor: const Color(0xFF0756B9),
          unselectedItemColor: Colors.blueGrey,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,

          onTap: (index) {
            if (index == 0) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const TripsScreen(),
                ),
              );
            }
          },

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'Trips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

// SETTINGS TITLE

class SettingsTitle extends StatelessWidget {
  final String title;

  const SettingsTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 8,
      ),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}

// SETTINGS ITEM

class SettingsItem extends StatefulWidget {
  final String title;
  final IconData icon;
  final bool showSwitch;

  const SettingsItem({
    super.key,
    required this.title,
    required this.icon,
    this.showSwitch = false,
  });

  @override
  State<SettingsItem> createState() => _SettingsItemState();
}

class _SettingsItemState extends State<SettingsItem> {
  bool switchValue = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 4,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),

      child: Row(
        children: [
          // ICON ON THE RIGHT
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              widget.icon,
              color: const Color(0xFF3985D8),
              size: 18,
            ),
          ),

          const SizedBox(width: 12),

          // TITLE
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),

          const Spacer(),

          // ARROW ON THE LEFT
          if (widget.showSwitch)
            Switch(
              value: switchValue,
              activeThumbColor: const Color(0xFF0756B9),
              onChanged: (value) {
                setState(() {
                  switchValue = value;
                });
              },
            )
          else
            Icon(
              Icons.chevron_left,
              color: Colors.grey,
              size: 22,
            ),
        ],
      ),
    );
  }
}
