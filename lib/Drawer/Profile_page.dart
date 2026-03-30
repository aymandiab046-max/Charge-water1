import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String fullName;
  final String phoneNumber;
  final String meterId;
  final String cityArea;

  const ProfilePage({
    super.key,
    required this.fullName,
    required this.phoneNumber,
    required this.meterId,
    required this.cityArea,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0D47A1),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _header(isDark),
            const SizedBox(height: 20),
            _sectionTitle("المعلومات الشخصية", isDark),
            _card([
              _row(Icons.person, "الاسم", fullName, isDark),
              _row(Icons.phone, "الموبايل", phoneNumber, isDark),
            ], isDark),
            _sectionTitle("تفاصيل العداد", isDark),
            _card([
              _row(Icons.confirmation_number, "رقم العداد", meterId, isDark),
              _row(Icons.location_on, "المنطقة", cityArea, isDark),
              _row(Icons.water_drop, "الخدمة", "مياه ذكية", isDark),
            ], isDark),
          ],
        ),
      ),
    );
  }

  Widget _header(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: Color(0xFF0D47A1),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            child: Icon(Icons.person, size: 40),
          ),
          const SizedBox(height: 10),
          Text(
            fullName,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
          Text(
            "حساب نشط - $cityArea",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _card(List<Widget> children, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(children: children),
    );
  }

  Widget _row(IconData icon, String title, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: isDark ? Colors.white : Colors.black,
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}