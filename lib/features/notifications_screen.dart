import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';

class NotificationModel {
  final String type;
  final String title;
  final String message;
  final DateTime time;
  bool read;
  final IconData icon;
  final Color color;

  NotificationModel({
    required this.type,
    required this.title,
    required this.message,
    required this.time,
    required this.read,
    required this.icon,
    required this.color,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<NotificationModel> notifications;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  void _loadNotifications() {
    notifications = [
      NotificationModel(
        type: 'donation',
        title: 'تم استلام تبرعك بنجاح',
        message: 'تم استلام 5 قطع ملابس شتوية وتجهيزها للتوزيع',
        time: DateTime.now().subtract(const Duration(minutes: 15)),
        read: false,
        icon: Icons.check_circle,
        color: Colors.green,
      ),
      NotificationModel(
        type: 'update',
        title: 'تحديث حالة التبرع',
        message: 'تبرعك من الأثاث المنزلي جاهز للتوصيل',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        read: false,
        icon: Icons.local_shipping,
        color: Colors.blue,
      ),
      NotificationModel(
        type: 'message',
        title: 'رسالة شكر',
        message: 'شكراً لتبرعك السخي، لقد ساعدت 5 عائلات محتاجة',
        time: DateTime.now().subtract(const Duration(days: 1)),
        read: true,
        icon: Icons.thumb_up,
        color: Colors.purple,
      ),
      NotificationModel(
        type: 'reminder',
        title: 'تذكير بالتقييم',
        message: 'كيف كانت تجربة التبرع لدينا؟ شاركنا رأيك',
        time: DateTime.now().subtract(const Duration(days: 3)),
        read: true,
        icon: Icons.star_rate,
        color: Colors.amber,
      ),
    ];
  }

  void _markAsRead(int index) {
    setState(() {
      notifications[index].read = true;
    });
  }

  void _deleteNotification(int index) {
    setState(() {
      notifications.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('تم حذف الإشعار'),
        action: SnackBarAction(
          label: 'تراجع',
          onPressed: () {
            setState(() {
              // يمكن إضافة استعادة الإشعار هنا
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = notifications.where((n) => !n.read).length;

    return Scaffold(
      appBar: const CustomAppBarWidget(
        title: 'التنبيهات',
        isCenterTitle: true,
        isShowAction: true,
        icon: Icons.checklist,
      ),
      body: Column(
        children: [
          // Header Section
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Text(
                  'التنبيهات',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                Chip(
                  label: Text('$unreadCount غير مقروء'),
                  backgroundColor: Colors.teal.withOpacity(0.1),
                  labelStyle: const TextStyle(color: Colors.teal),
                ),
              ],
            ),
          ),
          // Notifications List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return _buildNotificationCard(notification, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModel notification, int index) {
    return Dismissible(
      key: Key('notification_${notification.time.millisecondsSinceEpoch}'),
      direction: DismissDirection.endToStart,
      background: _buildDismissibleBackground(),
      onDismissed: (_) => _deleteNotification(index),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _markAsRead(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: notification.read ? Colors.grey[50] : Colors.teal[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: notification.read ? Colors.grey[200]! : Colors.teal[100]!,
              ),
              boxShadow: [
                if (!notification.read)
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Notification Icon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: notification.color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    notification.icon,
                    color: notification.color,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                // Notification Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              notification.title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: notification.read
                                    ? Colors.grey[800]
                                    : Colors.teal[900],
                                fontSize: 15,
                              ),
                            ),
                          ),
                          if (!notification.read)
                            Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.only(left: 8),
                              decoration: const BoxDecoration(
                                color: Colors.teal,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notification.message,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        DateFormat('MMM dd, hh:mm a').format(notification.time),
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDismissibleBackground() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.red[100],
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Icon(Icons.delete, color: Colors.red),
    );
  }
}