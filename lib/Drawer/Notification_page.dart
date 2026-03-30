import 'package:flutter/material.dart';

// ================= MODEL =================
class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  final String type;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.type,
  });
}

// ================= PAGE =================
class NotificationPage extends StatefulWidget {
  @override
  _NotificationPageState createState() => _NotificationPageState();
  
}

class _NotificationPageState extends State<NotificationPage> {

  List<AppNotification> notifications = [
    AppNotification(
      id: '1',
      title: 'رصيد منخفض!',
      body: 'رصيدك الحالي 15 جنيه فقط...',
      time: DateTime.now().subtract(Duration(minutes: 5)),
      type: 'warning',
    ),
    AppNotification(
      id: '2',
      title: 'تم الشحن بنجاح',
      body: 'تم إضافة 200 جنيه...',
      time: DateTime.now().subtract(Duration(hours: 2)),
      type: 'success',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(
          'التنبيهات',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Theme.of(context).iconTheme.color,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.done_all),
            onPressed: () {},
          )
        ],
      ),

      body: notifications.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                return _buildNotificationItem(
                    context, notifications[index], index);
              },
            ),
    );
  }

  // ================= EMPTY =================
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined,
              size: 80,
              color: Theme.of(context).iconTheme.color?.withOpacity(0.5)),
          SizedBox(height: 16),
          Text(
            'لا توجد تنبيهات جديدة',
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).textTheme.bodyMedium!.color,
            ),
          ),
        ],
      ),
    );
  }

  // ================= ITEM =================
  Widget _buildNotificationItem(
      BuildContext context, AppNotification notification, int index) {

    Color iconColor;
    IconData iconData;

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
          color: Theme.of(context).cardColor, // 🔥 بدل الأبيض
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                  Theme.of(context).brightness == Brightness.dark ? 0.2 : 0.05),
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
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Theme.of(context).textTheme.bodyLarge!.color,
            ),
          ),

          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5),
              Text(
                notification.body,
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "${notification.time.hour}:${notification.time.minute.toString().padLeft(2, '0')}",
                style: TextStyle(
                  color: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .color
                      ?.withOpacity(0.6),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}