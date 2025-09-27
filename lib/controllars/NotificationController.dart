import 'package:get/get.dart';

class NotificationController extends GetxController {
  var notifications = <Map<String, dynamic>>[].obs;

  void addNotification(String title, String message) {
    notifications.insert(0, {
      'title': title,
      'message': message,
      'time': DateTime.now(),
      'read': false,
    });
  }

  void toggleRead(int index) {
    var notif = notifications[index];
    notif['read'] = !notif['read'];
    notifications[index] = notif; // Update reactive list
  }

  void deleteNotification(int index) {
    notifications.removeAt(index);
  }
}
