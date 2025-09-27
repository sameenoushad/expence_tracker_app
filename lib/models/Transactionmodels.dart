class TransactionModel {
  String title;
  String note;
  double amount;
  String month;
  DateTime date;

  bool isEditing;

  TransactionModel({
    required this.title,
    required this.note,
    required this.amount,
    required this.month,
    required this.date,
    this.isEditing = false, required String type,
  });

  get type => null;
}

class AppNotification {
  final String title;
  final String message;
  final String time;
  final dynamic icon;
  final dynamic color;

  AppNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.color, required DateTime date,
  });

  get date => null;
}
