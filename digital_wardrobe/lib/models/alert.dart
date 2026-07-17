import 'enums.dart';

class Alert {
  final String id;
  final String userId;
  final AlertType type;
  final String? garmentId;
  final String? memberId;
  final String title;
  final String? body;
  final bool isRead;
  final bool isDismissed;
  final DateTime createdAt;

  const Alert({
    required this.id,
    required this.userId,
    required this.type,
    this.garmentId,
    this.memberId,
    required this.title,
    this.body,
    this.isRead = false,
    this.isDismissed = false,
    required this.createdAt,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: AlertType.values.byName(json['type'] as String),
      garmentId: json['garment_id'] as String?,
      memberId: json['member_id'] as String?,
      title: json['title'] as String,
      body: json['body'] as String?,
      isRead: json['is_read'] as bool? ?? false,
      isDismissed: json['is_dismissed'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'type': type.name,
      'garment_id': garmentId,
      'member_id': memberId,
      'title': title,
      'body': body,
      'is_read': isRead,
      'is_dismissed': isDismissed,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
