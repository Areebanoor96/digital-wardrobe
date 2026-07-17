class WearLog {
  final String id;
  final String userId;
  final String garmentId;
  final String? outfitId;
  final DateTime wornDate;
  final double? weatherTemp;
  final String? weatherCond;
  final DateTime createdAt;

  const WearLog({
    required this.id,
    required this.userId,
    required this.garmentId,
    this.outfitId,
    required this.wornDate,
    this.weatherTemp,
    this.weatherCond,
    required this.createdAt,
  });

  factory WearLog.fromJson(Map<String, dynamic> json) {
    return WearLog(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      garmentId: json['garment_id'] as String,
      outfitId: json['outfit_id'] as String?,
      wornDate: DateTime.parse(json['worn_date'] as String),
      weatherTemp: (json['weather_temp'] as num?)?.toDouble(),
      weatherCond: json['weather_cond'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'garment_id': garmentId,
      'outfit_id': outfitId,
      'worn_date': wornDate.toIso8601String().split('T')[0],
      'weather_temp': weatherTemp,
      'weather_cond': weatherCond,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
