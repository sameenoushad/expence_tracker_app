import 'package:expence_app/controllars/NotificationController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


class NotificationPage extends StatelessWidget {
  NotificationPage({Key? key}) : super(key: key);

  final NotificationController c = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.deepPurple.shade400,
      ),
      body: Obx(() {
        if (c.notifications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.notifications_none, size: 80, color: Colors.grey),
                const SizedBox(height: 16),
                const Text(
                  'No notifications yet.',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: c.notifications.length,
          itemBuilder: (context, index) {
            final notif = c.notifications[index];
            return Dismissible(
              key: Key(notif['time'].toString()),
              onDismissed: (_) => c.deleteNotification(index),
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: Card(
                color: notif['read'] ? Colors.grey.shade200 : Colors.white,
                child: ListTile(
                  leading: Icon(
                    notif['read']
                        ? Icons.mark_email_read
                        : Icons.mark_email_unread,
                    color: notif['read'] ? Colors.grey : Colors.green,
                  ),
                  title: Text(notif['title'],
                      style: TextStyle(
                          fontWeight: notif['read']
                              ? FontWeight.normal
                              : FontWeight.bold)),
                  subtitle: Text(
                    '${notif['message']}\n${DateFormat('hh:mm a').format(notif['time'])}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: Icon(
                      notif['read']
                          ? Icons.check_circle_outline
                          : Icons.circle_outlined,
                      color: notif['read'] ? Colors.green : Colors.grey,
                    ),
                    onPressed: () => c.toggleRead(index),
                  ),
                  onTap: () => c.toggleRead(index),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          c.addNotification('New Notification', 'You have a new message!');
        },
        backgroundColor: Colors.deepPurple.shade400,
        child: const Icon(Icons.add),
      ),
    );
  }
}
