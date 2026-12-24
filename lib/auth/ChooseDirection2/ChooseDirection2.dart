import 'package:flutter/material.dart';

class ChooseDirection2 extends StatelessWidget {
  const ChooseDirection2({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_forward_ios),
                      onPressed: () {},
                    ),
                    const Expanded(
                      child: Text(
                        'إعداد التنبيه',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.blue,
                  child: const Row(
                    children: [
                      Icon(Icons.near_me_outlined, color: Colors.white),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('وجهتك', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          Text(
                            'محطة مصر - رمسيس',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'ميدان رمسيس، القاهرة',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('نبهني قبل الوصول بـ', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('500م'))),
                          const SizedBox(width: 6),
                          Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('1 كم'))),
                          const SizedBox(width: 6),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                              child: const Text('2 كم'),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('5 كم'))),
                        ],
                      ),
                      TextButton(onPressed: () {}, child: const Text('+ تخصيص المسافة')),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  color: Colors.white,
                  child: const Row(
                    children: [
                      Icon(Icons.volume_up_outlined, color: Colors.orange),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('صوت التنبيه', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('نغمة التنبيه الأساسية', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                      Spacer(),
                      Icon(Icons.chevron_left, color: Colors.grey),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  color: Colors.green.shade50,
                  child: const Row(
                    children: [
                      Icon(Icons.shield_outlined, color: Colors.green),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'سيعمل التنبيه حتى لو كانت الشاشة مغلقة',
                          style: TextStyle(color: Colors.green, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('ابدأ الرحلة'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}