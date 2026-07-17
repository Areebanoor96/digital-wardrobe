import 'enums.dart';

class FamilyMember {
  final String id;
  final String userId;
  final String name;
  final RelationshipType relationship;
  final DateTime? birthDate;
  final double? heightCm;
  final double? weightKg;
  final String? currentSize;
  final String? avatarUrl;
  final DateTime createdAt;

  const FamilyMember({
    required this.id,
    required this.userId,
    required this.name,
    this.relationship = RelationshipType.self,
    this.birthDate,
    this.heightCm,
    this.weightKg,
    this.currentSize,
    this.avatarUrl,
    required this.createdAt,
  });

  factory FamilyMember.fromJson(Map<String, dynamic> json) {
    return FamilyMember(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      relationship: RelationshipType.values.byName(json['relationship'] as String? ?? 'self'),
      birthDate: json['birth_date'] != null ? DateTime.parse(json['birth_date'] as String) : null,
      heightCm: (json['height_cm'] as num?)?.toDouble(),
      weightKg: (json['weight_kg'] as num?)?.toDouble(),
      currentSize: json['current_size'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'relationship': relationship.name,
      'birth_date': birthDate?.toIso8601String().split('T')[0],
      'height_cm': heightCm,
      'weight_kg': weightKg,
      'current_size': currentSize,
      'avatar_url': avatarUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
