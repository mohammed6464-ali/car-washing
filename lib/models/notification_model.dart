class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.iconType,
  });

  final String id;
  final String title;
  final String body;
  final String timeLabel;

  /// 0 car, 1 tag, 2 bell
  final int iconType;
}
