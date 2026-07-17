import 'enums.dart';

class Outfit {
  final String id;
  final String userId;
  final String? name;
  final List<String> garmentIds;
  final MoodType? mood;
  final OccasionType? occasion;
  final SeasonType? season;
  final bool isFavorite;
  final int timesWorn;
  final String? coverPhotoUrl;
  final DateTime createdAt;

  const Outfit({
    required this.id,
    required this.userId,
    this.name,
    required this.garmentIds,
    this.mood,
    this.occasion,
    this.season,
    this.isFavorite = false,
    this.timesWorn = 0,
    this.coverPhotoUrl,
    required this.createdAt,
  });

  factory Outfit.fromJson(Map<String, dynamic> json) {
    return Outfit(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String?,
      garmentIds: (json['garment_ids'] as List).cast<String>(),
      mood: json['mood'] != null ? MoodType.values.byName(json['mood'] as String) : null,
      occasion: json['occasion'] != null ? OccasionType.values.byName(json['occasion'] as String) : null,
      season: json['season'] != null ? SeasonType.values.byName(json['season'] as String) : null,
      isFavorite: json['is_favorite'] as bool? ?? false,
      timesWorn: json['times_worn'] as int? ?? 0,
      coverPhotoUrl: json['cover_photo_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'garment_ids': garmentIds,
      'mood': mood?.name,
      'occasion': occasion?.name,
      'season': season?.name,
      'is_favorite': isFavorite,
      'times_worn': timesWorn,
      'cover_photo_url': coverPhotoUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
