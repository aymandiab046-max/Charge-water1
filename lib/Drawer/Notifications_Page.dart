 import 'package:flutter/material.dart';

// نموذج بيانات التنبيه
class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  final String type; // 'warning', 'success', 'info'

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.type,
  });
}

class NotificationsPage extends StatefulWidget {
  @override
  _NotificationsPageState createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  // بيانات تجريبية (Mock Data)
  List<AppNotification> notifications = [
    AppNotification(
      id: '1',
      title: 'رصيد منخفض!',
      body: 'رصيدك الحالي 15 جنيه فقط، يرجى الشحن لتجنب انقطاع الخدمة.',
      time: DateTime.now().subtract(Duration(minutes: 5)),
      type: 'warning',
    ),
    AppNotification(
      id: '2',
      title: 'تم الشحن بنجاح',
      body: 'تم إضافة 200 جنيه إلى عداد المياه الخاص بك.',
      time: DateTime.now().subtract(Duration(hours: 2)),
      type: 'success',
    ),
    AppNotification(
      id: '3',
      title: 'تحديث النظام',
      body: 'تم تحسين سرعة الاتصال عبر NFC في التحديث الأخير.',
      time: DateTime.now().subtract(Duration(days: 1)),
      type: 'info',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA), // لون خلفية هادئ
      appBar: AppBar(
        title: Text('التنبيهات', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: Icon(Icons.done_all, color: Colors.blue),
            onPressed: () {
              // منطق تحديد الكل كمقروء
            },
          )
        ],
      ),
      body: notifications.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final item = notifications[index];
                return _buildNotificationItem(item, index);
              },
            ),
    );
  }

  // واجهة عند عدم وجود تنبيهات
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text('لا توجد تنبيهات جديدة', style: TextStyle(fontSize: 18, color: Colors.grey[600])),
        ],
      ),
    );
  }

  // بناء عنصر التنبيه الواحد
  Widget _buildNotificationItem(AppNotification notification, int index) {
    Color iconColor;
    IconData iconData;

    // تحديد اللون والأيقونة بناءً على النوع
    switch (notification.type) {
      case 'warning':
        iconColor = Colors.orange;
        iconData = Icons.warning_amber_rounded;
        break;
      case 'success':
        iconColor = Colors.green;
        iconData = Icons.check_circle_outline;
        break;
      default:
        iconColor = Colors.blue;
        iconData = Icons.info_outline;
    }

    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        setState(() {
          notifications.removeAt(index);
        });
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        margin: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(15),
 ),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: EdgeInsets.all(12),
          leading: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, color: iconColor, size: 28),
          ),
          title: Text(
            notification.title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5),
              Text(notification.body, style: TextStyle(color: Colors.grey[700], fontSize: 14)),
              SizedBox(height: 8),
              Text(
                "${notification.time.hour}:${notification.time.minute.toString().padLeft(2, '0')}",
                style: TextStyle(color: Colors.grey[400], fontSize: 12),
              ),
            ],
          ),
          onTap: () {
            // منطق عند الضغط على التنبيه
          },
        ),
      ),
    );
  }
}