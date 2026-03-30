import 'package:flutter/material.dart';
import 'package:flutter_ayman/Drawer/Notification_page.dart';
import 'package:flutter_ayman/Drawer/Profile_page.dart';
import 'package:flutter_ayman/Drawer/login_page.dart';
import 'package:flutter_ayman/Drawer/theme_provider.dart';
import 'package:flutter_ayman/login_page/StartPage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_ayman/Drawer/Security_page.dart';
import 'package:provider/provider.dart';
import 'package:flutter_ayman/Drawer/Notification_page.dart';

class AppDrawer extends StatefulWidget {
  final String userName;

  const AppDrawer({super.key, required this.userName});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String meterNumber = "987654321";

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDark;

    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35),
          bottomLeft: Radius.circular(35),
        ),
      ),
      backgroundColor: isDark ? Colors.grey[900] : Colors.white, // خلفية Drawer
      child: Column(
        children: [
          _createHeader(isDark),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 0),
              children: [
                _drawerItem(
                  icon: Icons.person_outline,
                  text: 'الملف الشخصي',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfilePage(
                          fullName: '',
                          phoneNumber: '',
                          meterId: '',
                          cityArea: '',
                        ),
                      ),
                    );
                  },
                  isDark: isDark,
                ),

                Divider(color: isDark ? Colors.white54 : Colors.grey, indent: 20, endIndent: 20),

                _drawerItem(
                  icon: Icons.notifications_active_outlined,
                  text: 'تنبيهات الرصيد',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>  NotificationPage(
                         
                            ),
                      ),
                    );
                  },
                  isDark: isDark,
                ),

                Divider(color: isDark ? Colors.white54 : Colors.grey, indent: 20, endIndent: 20),

                _drawerSwitchItem(isDark, themeProvider),

                _drawerItem(
                  icon: Icons.security,
                  text: 'الأمان',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SecurityPage()),
                    );
                  },
                  isDark: isDark,
                ),

                Divider(color: isDark ? Colors.white54 : Colors.grey, indent: 20, endIndent: 20),

                _drawerItem(
                  icon: Icons.logout_rounded,
                  text: 'تسجيل الخروج',
                  color: Colors.redAccent,
                  onTap: () async {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('تأكيد'),
                          content: const Text(
                            'هل أنت متأكد أنك تريد تسجيل الخروج؟',
                          ),
                          actions: [
                            TextButton(
                              child: const Text('إلغاء'),
                              onPressed: () => Navigator.of(context).pop(false),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.redAccent,
                              ),
                              child: const Text('خروج'),
                              onPressed: () => Navigator.of(context).pop(true),
                            ),
                          ],
                        );
                      },
                    );

                    if (confirmed == true) {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.clear();

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => StartPage()),
                        (route) => false,
                      );
                    }
                  },
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'الإصدار 1.0.0',
              style: TextStyle(color: isDark ? Colors.white54 : Colors.grey[400], fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  // 🔵 Header متوافق مع Dark Mode
  Widget _createHeader(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 50, bottom: 20, left: 20, right: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [Colors.grey[850]!, Colors.grey[800]!]
              : [Color(0xFF0D47A1), Color(0xFF1976D2)],
        ),
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: isDark ? Colors.white24 : Colors.white24,
            child: Icon(Icons.person, size: 40, color: isDark ? Colors.white : Colors.white),
          ),
          const SizedBox(height: 15),
          Text(
            widget.userName,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'رقم العداد: $meterNumber',
            style: TextStyle(color: isDark ? Colors.white70 : Colors.white70),
          ),
        ],
      ),
    );
  }

  // 🧱 عنصر Drawer Item متوافق مع Dark Mode
  Widget _drawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool isDark = false,
    Color? color,
  }) {
    final iconColor = color ?? (isDark ? Colors.white : Colors.black87);
    final textColor = color ?? (isDark ? Colors.white : Colors.black87);

    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        text,
        style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }

  // 🌙 Switch متوافق مع Dark Mode
  Widget _drawerSwitchItem(bool isDark, ThemeProvider themeProvider) {
    return ListTile(
      leading: Icon(Icons.dark_mode_outlined, color: isDark ? Colors.white : Colors.black87),
      title: Text('الوضع الليلي', style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
      trailing: Switch(
        value: themeProvider.isDark,
        onChanged: (value) => themeProvider.toggleTheme(),
      ),
    );
  }
}

// صفحات تجريبية
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text("صفحة التنبيهات")));
  }
}