import 'enums.dart';

class Garment {
  final String id;
  final String userId;
  final String? memberId;
  final String name;
  final GarmentCategory category;
  final String? subcategory;
  final String? colorHex;
  final String? colorName;
  final List<String>? secondaryColors;
  final String? size;
  final String? brand;
  final double? price;
  final String currency;
  final DateTime? purchaseDate;
  final List<OccasionType> occasions;
  final List<SeasonType> seasons;
  final List<MoodType> moodTags;
  final String? fabric;
  final String? washInstructions;
  final String? barcode;
  final List<String> photoUrls;
  final String? imageHash;
  final int wearCount;
  final DateTime? lastWornDate;
  final LaundryStatus laundryStatus;
  final DateTime? dirtySince;
  final int conditionScore;
  final int? ecoScore;
  final double? resaleEstimate;
  final bool isArchived;
  final String? archivedReason;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Garment({
    required this.id,
    required this.userId,
    this.memberId,
    required this.name,
    required this.category,
    this.subcategory,
    this.colorHex,
    this.colorName,
    this.secondaryColors,
    this.size,
    this.brand,
    this.price,
    this.currency = 'PKR',
    this.purchaseDate,
    this.occasions = const [OccasionType.casual],
    this.seasons = const [SeasonType.all],
    this.moodTags = const [],
    this.fabric,
    this.washInstructions,
    this.barcode,
    this.photoUrls = const [],
    this.imageHash,
    this.wearCount = 0,
    this.lastWornDate,
    this.laundryStatus = LaundryStatus.clean,
    this.dirtySince,
    this.conditionScore = 100,
    this.ecoScore,
    this.resaleEstimate,
    this.isArchived = false,
    this.archivedReason,
    required this.createdAt,
    this.updatedAt,
  });

  factory Garment.fromJson(Map<String, dynamic> json) {
    return Garment(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      memberId: json['member_id'] as String?,
      name: json['name'] as String,
      category: GarmentCategory.values.byName(json['category'] as String),
      subcategory: json['subcategory'] as String?,
      colorHex: json['color_hex'] as String?,
      colorName: json['color_name'] as String?,
      secondaryColors: (json['secondary_colors'] as List?)?.cast<String>(),
      size: json['size'] as String?,
      brand: json['brand'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      currency: json['currency'] as String? ?? 'PKR',
      purchaseDate: json['purchase_date'] != null ? DateTime.parse(json['purchase_date'] as String) : null,
      occasions: (json['occasions'] as List?)?.map((e) => OccasionType.values.byName(e as String)).toList() ?? [OccasionType.casual],
      seasons: (json['seasons'] as List?)?.map((e) => SeasonType.values.byName(e as String)).toList() ?? [SeasonType.all],
      moodTags: (json['mood_tags'] as List?)?.map((e) => MoodType.values.byName(e as String)).toList() ?? [],
      fabric: json['fabric'] as String?,
      washInstructions: json['wash_instructions'] as String?,
      barcode: json['barcode'] as String?,
      photoUrls: (json['photo_urls'] as List?)?.cast<String>() ?? [],
      imageHash: json['image_hash'] as String?,
      wearCount: json['wear_count'] as int? ?? 0,
      lastWornDate: json['last_worn_date'] != null ? DateTime.parse(json['last_worn_date'] as String) : null,
      laundryStatus: LaundryStatus.values.byName(json['laundry_status'] as String? ?? 'clean'),
      dirtySince: json['dirty_since'] != null ? DateTime.parse(json['dirty_since'] as String) : null,
      conditionScore: json['condition_score'] as int? ?? 100,
      ecoScore: json['eco_score'] as int?,
      resaleEstimate: (json['resale_estimate'] as num?)?.toDouble(),
      isArchived: json['is_archived'] as bool? ?? false,
      archivedReason: json['archived_reason'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at'] as String) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'member_id': memberId,
      'name': name,
      'category': category.name,
      'subcategory': subcategory,
      'color_hex': colorHex,
      'color_name': colorName,
      'secondary_colors': secondaryColors,
      'size': size,
      'brand': brand,
      'price': price,
      'currency': currency,
      'purchase_date': purchaseDate?.toIso8601String().split('T')[0],
      'occasions': occasions.map((e) => e.name).toList(),
      'seasons': seasons.map((e) => e.name).toList(),
      'mood_tags': moodTags.map((e) => e.name).toList(),
      'fabric': fabric,
      'wash_instructions': washInstructions,
      'barcode': barcode,
      'photo_urls': photoUrls,
      'image_hash': imageHash,
      'wear_count': wearCount,
      'last_worn_date': lastWornDate?.toIso8601String().split('T')[0],
      'laundry_status': laundryStatus.name,
      'dirty_since': dirtySince?.toIso8601String(),
      'condition_score': conditionScore,
      'eco_score': ecoScore,
      'resale_estimate': resaleEstimate,
      'is_archived': isArchived,
      'archived_reason': archivedReason,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
