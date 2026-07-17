// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GarmentsTableTable extends GarmentsTable
    with TableInfo<$GarmentsTableTable, GarmentsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GarmentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subcategoryMeta = const VerificationMeta(
    'subcategory',
  );
  @override
  late final GeneratedColumn<String> subcategory = GeneratedColumn<String>(
    'subcategory',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorNameMeta = const VerificationMeta(
    'colorName',
  );
  @override
  late final GeneratedColumn<String> colorName = GeneratedColumn<String>(
    'color_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secondaryColorsMeta = const VerificationMeta(
    'secondaryColors',
  );
  @override
  late final GeneratedColumn<String> secondaryColors = GeneratedColumn<String>(
    'secondary_colors',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<String> size = GeneratedColumn<String>(
    'size',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PKR'),
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<String> purchaseDate = GeneratedColumn<String>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occasionsMeta = const VerificationMeta(
    'occasions',
  );
  @override
  late final GeneratedColumn<String> occasions = GeneratedColumn<String>(
    'occasions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonsMeta = const VerificationMeta(
    'seasons',
  );
  @override
  late final GeneratedColumn<String> seasons = GeneratedColumn<String>(
    'seasons',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodTagsMeta = const VerificationMeta(
    'moodTags',
  );
  @override
  late final GeneratedColumn<String> moodTags = GeneratedColumn<String>(
    'mood_tags',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fabricMeta = const VerificationMeta('fabric');
  @override
  late final GeneratedColumn<String> fabric = GeneratedColumn<String>(
    'fabric',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _washInstructionsMeta = const VerificationMeta(
    'washInstructions',
  );
  @override
  late final GeneratedColumn<String> washInstructions = GeneratedColumn<String>(
    'wash_instructions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _barcodeMeta = const VerificationMeta(
    'barcode',
  );
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
    'barcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoUrlsMeta = const VerificationMeta(
    'photoUrls',
  );
  @override
  late final GeneratedColumn<String> photoUrls = GeneratedColumn<String>(
    'photo_urls',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageHashMeta = const VerificationMeta(
    'imageHash',
  );
  @override
  late final GeneratedColumn<String> imageHash = GeneratedColumn<String>(
    'image_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wearCountMeta = const VerificationMeta(
    'wearCount',
  );
  @override
  late final GeneratedColumn<int> wearCount = GeneratedColumn<int>(
    'wear_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastWornDateMeta = const VerificationMeta(
    'lastWornDate',
  );
  @override
  late final GeneratedColumn<String> lastWornDate = GeneratedColumn<String>(
    'last_worn_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _laundryStatusMeta = const VerificationMeta(
    'laundryStatus',
  );
  @override
  late final GeneratedColumn<String> laundryStatus = GeneratedColumn<String>(
    'laundry_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dirtySinceMeta = const VerificationMeta(
    'dirtySince',
  );
  @override
  late final GeneratedColumn<String> dirtySince = GeneratedColumn<String>(
    'dirty_since',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conditionScoreMeta = const VerificationMeta(
    'conditionScore',
  );
  @override
  late final GeneratedColumn<int> conditionScore = GeneratedColumn<int>(
    'condition_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _ecoScoreMeta = const VerificationMeta(
    'ecoScore',
  );
  @override
  late final GeneratedColumn<int> ecoScore = GeneratedColumn<int>(
    'eco_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resaleEstimateMeta = const VerificationMeta(
    'resaleEstimate',
  );
  @override
  late final GeneratedColumn<double> resaleEstimate = GeneratedColumn<double>(
    'resale_estimate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<int> isArchived = GeneratedColumn<int>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _archivedReasonMeta = const VerificationMeta(
    'archivedReason',
  );
  @override
  late final GeneratedColumn<String> archivedReason = GeneratedColumn<String>(
    'archived_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    memberId,
    name,
    category,
    subcategory,
    colorHex,
    colorName,
    secondaryColors,
    size,
    brand,
    price,
    currency,
    purchaseDate,
    occasions,
    seasons,
    moodTags,
    fabric,
    washInstructions,
    barcode,
    photoUrls,
    imageHash,
    wearCount,
    lastWornDate,
    laundryStatus,
    dirtySince,
    conditionScore,
    ecoScore,
    resaleEstimate,
    isArchived,
    archivedReason,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'garments_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<GarmentsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('subcategory')) {
      context.handle(
        _subcategoryMeta,
        subcategory.isAcceptableOrUnknown(
          data['subcategory']!,
          _subcategoryMeta,
        ),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('color_name')) {
      context.handle(
        _colorNameMeta,
        colorName.isAcceptableOrUnknown(data['color_name']!, _colorNameMeta),
      );
    }
    if (data.containsKey('secondary_colors')) {
      context.handle(
        _secondaryColorsMeta,
        secondaryColors.isAcceptableOrUnknown(
          data['secondary_colors']!,
          _secondaryColorsMeta,
        ),
      );
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('occasions')) {
      context.handle(
        _occasionsMeta,
        occasions.isAcceptableOrUnknown(data['occasions']!, _occasionsMeta),
      );
    }
    if (data.containsKey('seasons')) {
      context.handle(
        _seasonsMeta,
        seasons.isAcceptableOrUnknown(data['seasons']!, _seasonsMeta),
      );
    }
    if (data.containsKey('mood_tags')) {
      context.handle(
        _moodTagsMeta,
        moodTags.isAcceptableOrUnknown(data['mood_tags']!, _moodTagsMeta),
      );
    }
    if (data.containsKey('fabric')) {
      context.handle(
        _fabricMeta,
        fabric.isAcceptableOrUnknown(data['fabric']!, _fabricMeta),
      );
    }
    if (data.containsKey('wash_instructions')) {
      context.handle(
        _washInstructionsMeta,
        washInstructions.isAcceptableOrUnknown(
          data['wash_instructions']!,
          _washInstructionsMeta,
        ),
      );
    }
    if (data.containsKey('barcode')) {
      context.handle(
        _barcodeMeta,
        barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta),
      );
    }
    if (data.containsKey('photo_urls')) {
      context.handle(
        _photoUrlsMeta,
        photoUrls.isAcceptableOrUnknown(data['photo_urls']!, _photoUrlsMeta),
      );
    }
    if (data.containsKey('image_hash')) {
      context.handle(
        _imageHashMeta,
        imageHash.isAcceptableOrUnknown(data['image_hash']!, _imageHashMeta),
      );
    }
    if (data.containsKey('wear_count')) {
      context.handle(
        _wearCountMeta,
        wearCount.isAcceptableOrUnknown(data['wear_count']!, _wearCountMeta),
      );
    }
    if (data.containsKey('last_worn_date')) {
      context.handle(
        _lastWornDateMeta,
        lastWornDate.isAcceptableOrUnknown(
          data['last_worn_date']!,
          _lastWornDateMeta,
        ),
      );
    }
    if (data.containsKey('laundry_status')) {
      context.handle(
        _laundryStatusMeta,
        laundryStatus.isAcceptableOrUnknown(
          data['laundry_status']!,
          _laundryStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_laundryStatusMeta);
    }
    if (data.containsKey('dirty_since')) {
      context.handle(
        _dirtySinceMeta,
        dirtySince.isAcceptableOrUnknown(data['dirty_since']!, _dirtySinceMeta),
      );
    }
    if (data.containsKey('condition_score')) {
      context.handle(
        _conditionScoreMeta,
        conditionScore.isAcceptableOrUnknown(
          data['condition_score']!,
          _conditionScoreMeta,
        ),
      );
    }
    if (data.containsKey('eco_score')) {
      context.handle(
        _ecoScoreMeta,
        ecoScore.isAcceptableOrUnknown(data['eco_score']!, _ecoScoreMeta),
      );
    }
    if (data.containsKey('resale_estimate')) {
      context.handle(
        _resaleEstimateMeta,
        resaleEstimate.isAcceptableOrUnknown(
          data['resale_estimate']!,
          _resaleEstimateMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('archived_reason')) {
      context.handle(
        _archivedReasonMeta,
        archivedReason.isAcceptableOrUnknown(
          data['archived_reason']!,
          _archivedReasonMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GarmentsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GarmentsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      subcategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subcategory'],
      ),
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      ),
      colorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_name'],
      ),
      secondaryColors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secondary_colors'],
      ),
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}size'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_date'],
      ),
      occasions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occasions'],
      ),
      seasons: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seasons'],
      ),
      moodTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood_tags'],
      ),
      fabric: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fabric'],
      ),
      washInstructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wash_instructions'],
      ),
      barcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barcode'],
      ),
      photoUrls: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_urls'],
      ),
      imageHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_hash'],
      ),
      wearCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wear_count'],
      )!,
      lastWornDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_worn_date'],
      ),
      laundryStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}laundry_status'],
      )!,
      dirtySince: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dirty_since'],
      ),
      conditionScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}condition_score'],
      )!,
      ecoScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}eco_score'],
      ),
      resaleEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}resale_estimate'],
      ),
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_archived'],
      )!,
      archivedReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archived_reason'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $GarmentsTableTable createAlias(String alias) {
    return $GarmentsTableTable(attachedDatabase, alias);
  }
}

class GarmentsTableData extends DataClass
    implements Insertable<GarmentsTableData> {
  final String id;
  final String userId;
  final String? memberId;
  final String name;
  final String category;
  final String? subcategory;
  final String? colorHex;
  final String? colorName;
  final String? secondaryColors;
  final String? size;
  final String? brand;
  final double? price;
  final String currency;
  final String? purchaseDate;
  final String? occasions;
  final String? seasons;
  final String? moodTags;
  final String? fabric;
  final String? washInstructions;
  final String? barcode;
  final String? photoUrls;
  final String? imageHash;
  final int wearCount;
  final String? lastWornDate;
  final String laundryStatus;
  final String? dirtySince;
  final int conditionScore;
  final int? ecoScore;
  final double? resaleEstimate;
  final int isArchived;
  final String? archivedReason;
  final String createdAt;
  final String? updatedAt;
  const GarmentsTableData({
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
    required this.currency,
    this.purchaseDate,
    this.occasions,
    this.seasons,
    this.moodTags,
    this.fabric,
    this.washInstructions,
    this.barcode,
    this.photoUrls,
    this.imageHash,
    required this.wearCount,
    this.lastWornDate,
    required this.laundryStatus,
    this.dirtySince,
    required this.conditionScore,
    this.ecoScore,
    this.resaleEstimate,
    required this.isArchived,
    this.archivedReason,
    required this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || memberId != null) {
      map['member_id'] = Variable<String>(memberId);
    }
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || subcategory != null) {
      map['subcategory'] = Variable<String>(subcategory);
    }
    if (!nullToAbsent || colorHex != null) {
      map['color_hex'] = Variable<String>(colorHex);
    }
    if (!nullToAbsent || colorName != null) {
      map['color_name'] = Variable<String>(colorName);
    }
    if (!nullToAbsent || secondaryColors != null) {
      map['secondary_colors'] = Variable<String>(secondaryColors);
    }
    if (!nullToAbsent || size != null) {
      map['size'] = Variable<String>(size);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || price != null) {
      map['price'] = Variable<double>(price);
    }
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<String>(purchaseDate);
    }
    if (!nullToAbsent || occasions != null) {
      map['occasions'] = Variable<String>(occasions);
    }
    if (!nullToAbsent || seasons != null) {
      map['seasons'] = Variable<String>(seasons);
    }
    if (!nullToAbsent || moodTags != null) {
      map['mood_tags'] = Variable<String>(moodTags);
    }
    if (!nullToAbsent || fabric != null) {
      map['fabric'] = Variable<String>(fabric);
    }
    if (!nullToAbsent || washInstructions != null) {
      map['wash_instructions'] = Variable<String>(washInstructions);
    }
    if (!nullToAbsent || barcode != null) {
      map['barcode'] = Variable<String>(barcode);
    }
    if (!nullToAbsent || photoUrls != null) {
      map['photo_urls'] = Variable<String>(photoUrls);
    }
    if (!nullToAbsent || imageHash != null) {
      map['image_hash'] = Variable<String>(imageHash);
    }
    map['wear_count'] = Variable<int>(wearCount);
    if (!nullToAbsent || lastWornDate != null) {
      map['last_worn_date'] = Variable<String>(lastWornDate);
    }
    map['laundry_status'] = Variable<String>(laundryStatus);
    if (!nullToAbsent || dirtySince != null) {
      map['dirty_since'] = Variable<String>(dirtySince);
    }
    map['condition_score'] = Variable<int>(conditionScore);
    if (!nullToAbsent || ecoScore != null) {
      map['eco_score'] = Variable<int>(ecoScore);
    }
    if (!nullToAbsent || resaleEstimate != null) {
      map['resale_estimate'] = Variable<double>(resaleEstimate);
    }
    map['is_archived'] = Variable<int>(isArchived);
    if (!nullToAbsent || archivedReason != null) {
      map['archived_reason'] = Variable<String>(archivedReason);
    }
    map['created_at'] = Variable<String>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    return map;
  }

  GarmentsTableCompanion toCompanion(bool nullToAbsent) {
    return GarmentsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      memberId: memberId == null && nullToAbsent
          ? const Value.absent()
          : Value(memberId),
      name: Value(name),
      category: Value(category),
      subcategory: subcategory == null && nullToAbsent
          ? const Value.absent()
          : Value(subcategory),
      colorHex: colorHex == null && nullToAbsent
          ? const Value.absent()
          : Value(colorHex),
      colorName: colorName == null && nullToAbsent
          ? const Value.absent()
          : Value(colorName),
      secondaryColors: secondaryColors == null && nullToAbsent
          ? const Value.absent()
          : Value(secondaryColors),
      size: size == null && nullToAbsent ? const Value.absent() : Value(size),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      price: price == null && nullToAbsent
          ? const Value.absent()
          : Value(price),
      currency: Value(currency),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      occasions: occasions == null && nullToAbsent
          ? const Value.absent()
          : Value(occasions),
      seasons: seasons == null && nullToAbsent
          ? const Value.absent()
          : Value(seasons),
      moodTags: moodTags == null && nullToAbsent
          ? const Value.absent()
          : Value(moodTags),
      fabric: fabric == null && nullToAbsent
          ? const Value.absent()
          : Value(fabric),
      washInstructions: washInstructions == null && nullToAbsent
          ? const Value.absent()
          : Value(washInstructions),
      barcode: barcode == null && nullToAbsent
          ? const Value.absent()
          : Value(barcode),
      photoUrls: photoUrls == null && nullToAbsent
          ? const Value.absent()
          : Value(photoUrls),
      imageHash: imageHash == null && nullToAbsent
          ? const Value.absent()
          : Value(imageHash),
      wearCount: Value(wearCount),
      lastWornDate: lastWornDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastWornDate),
      laundryStatus: Value(laundryStatus),
      dirtySince: dirtySince == null && nullToAbsent
          ? const Value.absent()
          : Value(dirtySince),
      conditionScore: Value(conditionScore),
      ecoScore: ecoScore == null && nullToAbsent
          ? const Value.absent()
          : Value(ecoScore),
      resaleEstimate: resaleEstimate == null && nullToAbsent
          ? const Value.absent()
          : Value(resaleEstimate),
      isArchived: Value(isArchived),
      archivedReason: archivedReason == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedReason),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory GarmentsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GarmentsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      memberId: serializer.fromJson<String?>(json['memberId']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      subcategory: serializer.fromJson<String?>(json['subcategory']),
      colorHex: serializer.fromJson<String?>(json['colorHex']),
      colorName: serializer.fromJson<String?>(json['colorName']),
      secondaryColors: serializer.fromJson<String?>(json['secondaryColors']),
      size: serializer.fromJson<String?>(json['size']),
      brand: serializer.fromJson<String?>(json['brand']),
      price: serializer.fromJson<double?>(json['price']),
      currency: serializer.fromJson<String>(json['currency']),
      purchaseDate: serializer.fromJson<String?>(json['purchaseDate']),
      occasions: serializer.fromJson<String?>(json['occasions']),
      seasons: serializer.fromJson<String?>(json['seasons']),
      moodTags: serializer.fromJson<String?>(json['moodTags']),
      fabric: serializer.fromJson<String?>(json['fabric']),
      washInstructions: serializer.fromJson<String?>(json['washInstructions']),
      barcode: serializer.fromJson<String?>(json['barcode']),
      photoUrls: serializer.fromJson<String?>(json['photoUrls']),
      imageHash: serializer.fromJson<String?>(json['imageHash']),
      wearCount: serializer.fromJson<int>(json['wearCount']),
      lastWornDate: serializer.fromJson<String?>(json['lastWornDate']),
      laundryStatus: serializer.fromJson<String>(json['laundryStatus']),
      dirtySince: serializer.fromJson<String?>(json['dirtySince']),
      conditionScore: serializer.fromJson<int>(json['conditionScore']),
      ecoScore: serializer.fromJson<int?>(json['ecoScore']),
      resaleEstimate: serializer.fromJson<double?>(json['resaleEstimate']),
      isArchived: serializer.fromJson<int>(json['isArchived']),
      archivedReason: serializer.fromJson<String?>(json['archivedReason']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'memberId': serializer.toJson<String?>(memberId),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'subcategory': serializer.toJson<String?>(subcategory),
      'colorHex': serializer.toJson<String?>(colorHex),
      'colorName': serializer.toJson<String?>(colorName),
      'secondaryColors': serializer.toJson<String?>(secondaryColors),
      'size': serializer.toJson<String?>(size),
      'brand': serializer.toJson<String?>(brand),
      'price': serializer.toJson<double?>(price),
      'currency': serializer.toJson<String>(currency),
      'purchaseDate': serializer.toJson<String?>(purchaseDate),
      'occasions': serializer.toJson<String?>(occasions),
      'seasons': serializer.toJson<String?>(seasons),
      'moodTags': serializer.toJson<String?>(moodTags),
      'fabric': serializer.toJson<String?>(fabric),
      'washInstructions': serializer.toJson<String?>(washInstructions),
      'barcode': serializer.toJson<String?>(barcode),
      'photoUrls': serializer.toJson<String?>(photoUrls),
      'imageHash': serializer.toJson<String?>(imageHash),
      'wearCount': serializer.toJson<int>(wearCount),
      'lastWornDate': serializer.toJson<String?>(lastWornDate),
      'laundryStatus': serializer.toJson<String>(laundryStatus),
      'dirtySince': serializer.toJson<String?>(dirtySince),
      'conditionScore': serializer.toJson<int>(conditionScore),
      'ecoScore': serializer.toJson<int?>(ecoScore),
      'resaleEstimate': serializer.toJson<double?>(resaleEstimate),
      'isArchived': serializer.toJson<int>(isArchived),
      'archivedReason': serializer.toJson<String?>(archivedReason),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
    };
  }

  GarmentsTableData copyWith({
    String? id,
    String? userId,
    Value<String?> memberId = const Value.absent(),
    String? name,
    String? category,
    Value<String?> subcategory = const Value.absent(),
    Value<String?> colorHex = const Value.absent(),
    Value<String?> colorName = const Value.absent(),
    Value<String?> secondaryColors = const Value.absent(),
    Value<String?> size = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    Value<double?> price = const Value.absent(),
    String? currency,
    Value<String?> purchaseDate = const Value.absent(),
    Value<String?> occasions = const Value.absent(),
    Value<String?> seasons = const Value.absent(),
    Value<String?> moodTags = const Value.absent(),
    Value<String?> fabric = const Value.absent(),
    Value<String?> washInstructions = const Value.absent(),
    Value<String?> barcode = const Value.absent(),
    Value<String?> photoUrls = const Value.absent(),
    Value<String?> imageHash = const Value.absent(),
    int? wearCount,
    Value<String?> lastWornDate = const Value.absent(),
    String? laundryStatus,
    Value<String?> dirtySince = const Value.absent(),
    int? conditionScore,
    Value<int?> ecoScore = const Value.absent(),
    Value<double?> resaleEstimate = const Value.absent(),
    int? isArchived,
    Value<String?> archivedReason = const Value.absent(),
    String? createdAt,
    Value<String?> updatedAt = const Value.absent(),
  }) => GarmentsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    memberId: memberId.present ? memberId.value : this.memberId,
    name: name ?? this.name,
    category: category ?? this.category,
    subcategory: subcategory.present ? subcategory.value : this.subcategory,
    colorHex: colorHex.present ? colorHex.value : this.colorHex,
    colorName: colorName.present ? colorName.value : this.colorName,
    secondaryColors: secondaryColors.present
        ? secondaryColors.value
        : this.secondaryColors,
    size: size.present ? size.value : this.size,
    brand: brand.present ? brand.value : this.brand,
    price: price.present ? price.value : this.price,
    currency: currency ?? this.currency,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    occasions: occasions.present ? occasions.value : this.occasions,
    seasons: seasons.present ? seasons.value : this.seasons,
    moodTags: moodTags.present ? moodTags.value : this.moodTags,
    fabric: fabric.present ? fabric.value : this.fabric,
    washInstructions: washInstructions.present
        ? washInstructions.value
        : this.washInstructions,
    barcode: barcode.present ? barcode.value : this.barcode,
    photoUrls: photoUrls.present ? photoUrls.value : this.photoUrls,
    imageHash: imageHash.present ? imageHash.value : this.imageHash,
    wearCount: wearCount ?? this.wearCount,
    lastWornDate: lastWornDate.present ? lastWornDate.value : this.lastWornDate,
    laundryStatus: laundryStatus ?? this.laundryStatus,
    dirtySince: dirtySince.present ? dirtySince.value : this.dirtySince,
    conditionScore: conditionScore ?? this.conditionScore,
    ecoScore: ecoScore.present ? ecoScore.value : this.ecoScore,
    resaleEstimate: resaleEstimate.present
        ? resaleEstimate.value
        : this.resaleEstimate,
    isArchived: isArchived ?? this.isArchived,
    archivedReason: archivedReason.present
        ? archivedReason.value
        : this.archivedReason,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  GarmentsTableData copyWithCompanion(GarmentsTableCompanion data) {
    return GarmentsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      subcategory: data.subcategory.present
          ? data.subcategory.value
          : this.subcategory,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      colorName: data.colorName.present ? data.colorName.value : this.colorName,
      secondaryColors: data.secondaryColors.present
          ? data.secondaryColors.value
          : this.secondaryColors,
      size: data.size.present ? data.size.value : this.size,
      brand: data.brand.present ? data.brand.value : this.brand,
      price: data.price.present ? data.price.value : this.price,
      currency: data.currency.present ? data.currency.value : this.currency,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      occasions: data.occasions.present ? data.occasions.value : this.occasions,
      seasons: data.seasons.present ? data.seasons.value : this.seasons,
      moodTags: data.moodTags.present ? data.moodTags.value : this.moodTags,
      fabric: data.fabric.present ? data.fabric.value : this.fabric,
      washInstructions: data.washInstructions.present
          ? data.washInstructions.value
          : this.washInstructions,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      photoUrls: data.photoUrls.present ? data.photoUrls.value : this.photoUrls,
      imageHash: data.imageHash.present ? data.imageHash.value : this.imageHash,
      wearCount: data.wearCount.present ? data.wearCount.value : this.wearCount,
      lastWornDate: data.lastWornDate.present
          ? data.lastWornDate.value
          : this.lastWornDate,
      laundryStatus: data.laundryStatus.present
          ? data.laundryStatus.value
          : this.laundryStatus,
      dirtySince: data.dirtySince.present
          ? data.dirtySince.value
          : this.dirtySince,
      conditionScore: data.conditionScore.present
          ? data.conditionScore.value
          : this.conditionScore,
      ecoScore: data.ecoScore.present ? data.ecoScore.value : this.ecoScore,
      resaleEstimate: data.resaleEstimate.present
          ? data.resaleEstimate.value
          : this.resaleEstimate,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      archivedReason: data.archivedReason.present
          ? data.archivedReason.value
          : this.archivedReason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GarmentsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('memberId: $memberId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('subcategory: $subcategory, ')
          ..write('colorHex: $colorHex, ')
          ..write('colorName: $colorName, ')
          ..write('secondaryColors: $secondaryColors, ')
          ..write('size: $size, ')
          ..write('brand: $brand, ')
          ..write('price: $price, ')
          ..write('currency: $currency, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('occasions: $occasions, ')
          ..write('seasons: $seasons, ')
          ..write('moodTags: $moodTags, ')
          ..write('fabric: $fabric, ')
          ..write('washInstructions: $washInstructions, ')
          ..write('barcode: $barcode, ')
          ..write('photoUrls: $photoUrls, ')
          ..write('imageHash: $imageHash, ')
          ..write('wearCount: $wearCount, ')
          ..write('lastWornDate: $lastWornDate, ')
          ..write('laundryStatus: $laundryStatus, ')
          ..write('dirtySince: $dirtySince, ')
          ..write('conditionScore: $conditionScore, ')
          ..write('ecoScore: $ecoScore, ')
          ..write('resaleEstimate: $resaleEstimate, ')
          ..write('isArchived: $isArchived, ')
          ..write('archivedReason: $archivedReason, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    userId,
    memberId,
    name,
    category,
    subcategory,
    colorHex,
    colorName,
    secondaryColors,
    size,
    brand,
    price,
    currency,
    purchaseDate,
    occasions,
    seasons,
    moodTags,
    fabric,
    washInstructions,
    barcode,
    photoUrls,
    imageHash,
    wearCount,
    lastWornDate,
    laundryStatus,
    dirtySince,
    conditionScore,
    ecoScore,
    resaleEstimate,
    isArchived,
    archivedReason,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GarmentsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.memberId == this.memberId &&
          other.name == this.name &&
          other.category == this.category &&
          other.subcategory == this.subcategory &&
          other.colorHex == this.colorHex &&
          other.colorName == this.colorName &&
          other.secondaryColors == this.secondaryColors &&
          other.size == this.size &&
          other.brand == this.brand &&
          other.price == this.price &&
          other.currency == this.currency &&
          other.purchaseDate == this.purchaseDate &&
          other.occasions == this.occasions &&
          other.seasons == this.seasons &&
          other.moodTags == this.moodTags &&
          other.fabric == this.fabric &&
          other.washInstructions == this.washInstructions &&
          other.barcode == this.barcode &&
          other.photoUrls == this.photoUrls &&
          other.imageHash == this.imageHash &&
          other.wearCount == this.wearCount &&
          other.lastWornDate == this.lastWornDate &&
          other.laundryStatus == this.laundryStatus &&
          other.dirtySince == this.dirtySince &&
          other.conditionScore == this.conditionScore &&
          other.ecoScore == this.ecoScore &&
          other.resaleEstimate == this.resaleEstimate &&
          other.isArchived == this.isArchived &&
          other.archivedReason == this.archivedReason &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GarmentsTableCompanion extends UpdateCompanion<GarmentsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> memberId;
  final Value<String> name;
  final Value<String> category;
  final Value<String?> subcategory;
  final Value<String?> colorHex;
  final Value<String?> colorName;
  final Value<String?> secondaryColors;
  final Value<String?> size;
  final Value<String?> brand;
  final Value<double?> price;
  final Value<String> currency;
  final Value<String?> purchaseDate;
  final Value<String?> occasions;
  final Value<String?> seasons;
  final Value<String?> moodTags;
  final Value<String?> fabric;
  final Value<String?> washInstructions;
  final Value<String?> barcode;
  final Value<String?> photoUrls;
  final Value<String?> imageHash;
  final Value<int> wearCount;
  final Value<String?> lastWornDate;
  final Value<String> laundryStatus;
  final Value<String?> dirtySince;
  final Value<int> conditionScore;
  final Value<int?> ecoScore;
  final Value<double?> resaleEstimate;
  final Value<int> isArchived;
  final Value<String?> archivedReason;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<int> rowid;
  const GarmentsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.subcategory = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.colorName = const Value.absent(),
    this.secondaryColors = const Value.absent(),
    this.size = const Value.absent(),
    this.brand = const Value.absent(),
    this.price = const Value.absent(),
    this.currency = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.occasions = const Value.absent(),
    this.seasons = const Value.absent(),
    this.moodTags = const Value.absent(),
    this.fabric = const Value.absent(),
    this.washInstructions = const Value.absent(),
    this.barcode = const Value.absent(),
    this.photoUrls = const Value.absent(),
    this.imageHash = const Value.absent(),
    this.wearCount = const Value.absent(),
    this.lastWornDate = const Value.absent(),
    this.laundryStatus = const Value.absent(),
    this.dirtySince = const Value.absent(),
    this.conditionScore = const Value.absent(),
    this.ecoScore = const Value.absent(),
    this.resaleEstimate = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.archivedReason = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GarmentsTableCompanion.insert({
    required String id,
    required String userId,
    this.memberId = const Value.absent(),
    required String name,
    required String category,
    this.subcategory = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.colorName = const Value.absent(),
    this.secondaryColors = const Value.absent(),
    this.size = const Value.absent(),
    this.brand = const Value.absent(),
    this.price = const Value.absent(),
    this.currency = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.occasions = const Value.absent(),
    this.seasons = const Value.absent(),
    this.moodTags = const Value.absent(),
    this.fabric = const Value.absent(),
    this.washInstructions = const Value.absent(),
    this.barcode = const Value.absent(),
    this.photoUrls = const Value.absent(),
    this.imageHash = const Value.absent(),
    this.wearCount = const Value.absent(),
    this.lastWornDate = const Value.absent(),
    required String laundryStatus,
    this.dirtySince = const Value.absent(),
    this.conditionScore = const Value.absent(),
    this.ecoScore = const Value.absent(),
    this.resaleEstimate = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.archivedReason = const Value.absent(),
    required String createdAt,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       category = Value(category),
       laundryStatus = Value(laundryStatus),
       createdAt = Value(createdAt);
  static Insertable<GarmentsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? memberId,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? subcategory,
    Expression<String>? colorHex,
    Expression<String>? colorName,
    Expression<String>? secondaryColors,
    Expression<String>? size,
    Expression<String>? brand,
    Expression<double>? price,
    Expression<String>? currency,
    Expression<String>? purchaseDate,
    Expression<String>? occasions,
    Expression<String>? seasons,
    Expression<String>? moodTags,
    Expression<String>? fabric,
    Expression<String>? washInstructions,
    Expression<String>? barcode,
    Expression<String>? photoUrls,
    Expression<String>? imageHash,
    Expression<int>? wearCount,
    Expression<String>? lastWornDate,
    Expression<String>? laundryStatus,
    Expression<String>? dirtySince,
    Expression<int>? conditionScore,
    Expression<int>? ecoScore,
    Expression<double>? resaleEstimate,
    Expression<int>? isArchived,
    Expression<String>? archivedReason,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (memberId != null) 'member_id': memberId,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (subcategory != null) 'subcategory': subcategory,
      if (colorHex != null) 'color_hex': colorHex,
      if (colorName != null) 'color_name': colorName,
      if (secondaryColors != null) 'secondary_colors': secondaryColors,
      if (size != null) 'size': size,
      if (brand != null) 'brand': brand,
      if (price != null) 'price': price,
      if (currency != null) 'currency': currency,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (occasions != null) 'occasions': occasions,
      if (seasons != null) 'seasons': seasons,
      if (moodTags != null) 'mood_tags': moodTags,
      if (fabric != null) 'fabric': fabric,
      if (washInstructions != null) 'wash_instructions': washInstructions,
      if (barcode != null) 'barcode': barcode,
      if (photoUrls != null) 'photo_urls': photoUrls,
      if (imageHash != null) 'image_hash': imageHash,
      if (wearCount != null) 'wear_count': wearCount,
      if (lastWornDate != null) 'last_worn_date': lastWornDate,
      if (laundryStatus != null) 'laundry_status': laundryStatus,
      if (dirtySince != null) 'dirty_since': dirtySince,
      if (conditionScore != null) 'condition_score': conditionScore,
      if (ecoScore != null) 'eco_score': ecoScore,
      if (resaleEstimate != null) 'resale_estimate': resaleEstimate,
      if (isArchived != null) 'is_archived': isArchived,
      if (archivedReason != null) 'archived_reason': archivedReason,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GarmentsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? memberId,
    Value<String>? name,
    Value<String>? category,
    Value<String?>? subcategory,
    Value<String?>? colorHex,
    Value<String?>? colorName,
    Value<String?>? secondaryColors,
    Value<String?>? size,
    Value<String?>? brand,
    Value<double?>? price,
    Value<String>? currency,
    Value<String?>? purchaseDate,
    Value<String?>? occasions,
    Value<String?>? seasons,
    Value<String?>? moodTags,
    Value<String?>? fabric,
    Value<String?>? washInstructions,
    Value<String?>? barcode,
    Value<String?>? photoUrls,
    Value<String?>? imageHash,
    Value<int>? wearCount,
    Value<String?>? lastWornDate,
    Value<String>? laundryStatus,
    Value<String?>? dirtySince,
    Value<int>? conditionScore,
    Value<int?>? ecoScore,
    Value<double?>? resaleEstimate,
    Value<int>? isArchived,
    Value<String?>? archivedReason,
    Value<String>? createdAt,
    Value<String?>? updatedAt,
    Value<int>? rowid,
  }) {
    return GarmentsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      memberId: memberId ?? this.memberId,
      name: name ?? this.name,
      category: category ?? this.category,
      subcategory: subcategory ?? this.subcategory,
      colorHex: colorHex ?? this.colorHex,
      colorName: colorName ?? this.colorName,
      secondaryColors: secondaryColors ?? this.secondaryColors,
      size: size ?? this.size,
      brand: brand ?? this.brand,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      occasions: occasions ?? this.occasions,
      seasons: seasons ?? this.seasons,
      moodTags: moodTags ?? this.moodTags,
      fabric: fabric ?? this.fabric,
      washInstructions: washInstructions ?? this.washInstructions,
      barcode: barcode ?? this.barcode,
      photoUrls: photoUrls ?? this.photoUrls,
      imageHash: imageHash ?? this.imageHash,
      wearCount: wearCount ?? this.wearCount,
      lastWornDate: lastWornDate ?? this.lastWornDate,
      laundryStatus: laundryStatus ?? this.laundryStatus,
      dirtySince: dirtySince ?? this.dirtySince,
      conditionScore: conditionScore ?? this.conditionScore,
      ecoScore: ecoScore ?? this.ecoScore,
      resaleEstimate: resaleEstimate ?? this.resaleEstimate,
      isArchived: isArchived ?? this.isArchived,
      archivedReason: archivedReason ?? this.archivedReason,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (subcategory.present) {
      map['subcategory'] = Variable<String>(subcategory.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (colorName.present) {
      map['color_name'] = Variable<String>(colorName.value);
    }
    if (secondaryColors.present) {
      map['secondary_colors'] = Variable<String>(secondaryColors.value);
    }
    if (size.present) {
      map['size'] = Variable<String>(size.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<String>(purchaseDate.value);
    }
    if (occasions.present) {
      map['occasions'] = Variable<String>(occasions.value);
    }
    if (seasons.present) {
      map['seasons'] = Variable<String>(seasons.value);
    }
    if (moodTags.present) {
      map['mood_tags'] = Variable<String>(moodTags.value);
    }
    if (fabric.present) {
      map['fabric'] = Variable<String>(fabric.value);
    }
    if (washInstructions.present) {
      map['wash_instructions'] = Variable<String>(washInstructions.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (photoUrls.present) {
      map['photo_urls'] = Variable<String>(photoUrls.value);
    }
    if (imageHash.present) {
      map['image_hash'] = Variable<String>(imageHash.value);
    }
    if (wearCount.present) {
      map['wear_count'] = Variable<int>(wearCount.value);
    }
    if (lastWornDate.present) {
      map['last_worn_date'] = Variable<String>(lastWornDate.value);
    }
    if (laundryStatus.present) {
      map['laundry_status'] = Variable<String>(laundryStatus.value);
    }
    if (dirtySince.present) {
      map['dirty_since'] = Variable<String>(dirtySince.value);
    }
    if (conditionScore.present) {
      map['condition_score'] = Variable<int>(conditionScore.value);
    }
    if (ecoScore.present) {
      map['eco_score'] = Variable<int>(ecoScore.value);
    }
    if (resaleEstimate.present) {
      map['resale_estimate'] = Variable<double>(resaleEstimate.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<int>(isArchived.value);
    }
    if (archivedReason.present) {
      map['archived_reason'] = Variable<String>(archivedReason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GarmentsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('memberId: $memberId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('subcategory: $subcategory, ')
          ..write('colorHex: $colorHex, ')
          ..write('colorName: $colorName, ')
          ..write('secondaryColors: $secondaryColors, ')
          ..write('size: $size, ')
          ..write('brand: $brand, ')
          ..write('price: $price, ')
          ..write('currency: $currency, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('occasions: $occasions, ')
          ..write('seasons: $seasons, ')
          ..write('moodTags: $moodTags, ')
          ..write('fabric: $fabric, ')
          ..write('washInstructions: $washInstructions, ')
          ..write('barcode: $barcode, ')
          ..write('photoUrls: $photoUrls, ')
          ..write('imageHash: $imageHash, ')
          ..write('wearCount: $wearCount, ')
          ..write('lastWornDate: $lastWornDate, ')
          ..write('laundryStatus: $laundryStatus, ')
          ..write('dirtySince: $dirtySince, ')
          ..write('conditionScore: $conditionScore, ')
          ..write('ecoScore: $ecoScore, ')
          ..write('resaleEstimate: $resaleEstimate, ')
          ..write('isArchived: $isArchived, ')
          ..write('archivedReason: $archivedReason, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutfitsTableTable extends OutfitsTable
    with TableInfo<$OutfitsTableTable, OutfitsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutfitsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _garmentIdsMeta = const VerificationMeta(
    'garmentIds',
  );
  @override
  late final GeneratedColumn<String> garmentIds = GeneratedColumn<String>(
    'garment_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    garmentIds,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outfits_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutfitsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('garment_ids')) {
      context.handle(
        _garmentIdsMeta,
        garmentIds.isAcceptableOrUnknown(data['garment_ids']!, _garmentIdsMeta),
      );
    } else if (isInserting) {
      context.missing(_garmentIdsMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutfitsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutfitsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      garmentIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_ids'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $OutfitsTableTable createAlias(String alias) {
    return $OutfitsTableTable(attachedDatabase, alias);
  }
}

class OutfitsTableData extends DataClass
    implements Insertable<OutfitsTableData> {
  final String id;
  final String userId;
  final String? name;
  final String garmentIds;
  final String createdAt;
  const OutfitsTableData({
    required this.id,
    required this.userId,
    this.name,
    required this.garmentIds,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['garment_ids'] = Variable<String>(garmentIds);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  OutfitsTableCompanion toCompanion(bool nullToAbsent) {
    return OutfitsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      garmentIds: Value(garmentIds),
      createdAt: Value(createdAt),
    );
  }

  factory OutfitsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutfitsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String?>(json['name']),
      garmentIds: serializer.fromJson<String>(json['garmentIds']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String?>(name),
      'garmentIds': serializer.toJson<String>(garmentIds),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  OutfitsTableData copyWith({
    String? id,
    String? userId,
    Value<String?> name = const Value.absent(),
    String? garmentIds,
    String? createdAt,
  }) => OutfitsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name.present ? name.value : this.name,
    garmentIds: garmentIds ?? this.garmentIds,
    createdAt: createdAt ?? this.createdAt,
  );
  OutfitsTableData copyWithCompanion(OutfitsTableCompanion data) {
    return OutfitsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      garmentIds: data.garmentIds.present
          ? data.garmentIds.value
          : this.garmentIds,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutfitsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('garmentIds: $garmentIds, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, name, garmentIds, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutfitsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.garmentIds == this.garmentIds &&
          other.createdAt == this.createdAt);
}

class OutfitsTableCompanion extends UpdateCompanion<OutfitsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> name;
  final Value<String> garmentIds;
  final Value<String> createdAt;
  final Value<int> rowid;
  const OutfitsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.garmentIds = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutfitsTableCompanion.insert({
    required String id,
    required String userId,
    this.name = const Value.absent(),
    required String garmentIds,
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       garmentIds = Value(garmentIds),
       createdAt = Value(createdAt);
  static Insertable<OutfitsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? garmentIds,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (garmentIds != null) 'garment_ids': garmentIds,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutfitsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String?>? name,
    Value<String>? garmentIds,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return OutfitsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      garmentIds: garmentIds ?? this.garmentIds,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (garmentIds.present) {
      map['garment_ids'] = Variable<String>(garmentIds.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutfitsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('garmentIds: $garmentIds, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WearLogsTableTable extends WearLogsTable
    with TableInfo<$WearLogsTableTable, WearLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WearLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _garmentIdMeta = const VerificationMeta(
    'garmentId',
  );
  @override
  late final GeneratedColumn<String> garmentId = GeneratedColumn<String>(
    'garment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outfitIdMeta = const VerificationMeta(
    'outfitId',
  );
  @override
  late final GeneratedColumn<String> outfitId = GeneratedColumn<String>(
    'outfit_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wornDateMeta = const VerificationMeta(
    'wornDate',
  );
  @override
  late final GeneratedColumn<String> wornDate = GeneratedColumn<String>(
    'worn_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weatherTempMeta = const VerificationMeta(
    'weatherTemp',
  );
  @override
  late final GeneratedColumn<double> weatherTemp = GeneratedColumn<double>(
    'weather_temp',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherCondMeta = const VerificationMeta(
    'weatherCond',
  );
  @override
  late final GeneratedColumn<String> weatherCond = GeneratedColumn<String>(
    'weather_cond',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    garmentId,
    outfitId,
    wornDate,
    weatherTemp,
    weatherCond,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wear_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WearLogsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('garment_id')) {
      context.handle(
        _garmentIdMeta,
        garmentId.isAcceptableOrUnknown(data['garment_id']!, _garmentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_garmentIdMeta);
    }
    if (data.containsKey('outfit_id')) {
      context.handle(
        _outfitIdMeta,
        outfitId.isAcceptableOrUnknown(data['outfit_id']!, _outfitIdMeta),
      );
    }
    if (data.containsKey('worn_date')) {
      context.handle(
        _wornDateMeta,
        wornDate.isAcceptableOrUnknown(data['worn_date']!, _wornDateMeta),
      );
    } else if (isInserting) {
      context.missing(_wornDateMeta);
    }
    if (data.containsKey('weather_temp')) {
      context.handle(
        _weatherTempMeta,
        weatherTemp.isAcceptableOrUnknown(
          data['weather_temp']!,
          _weatherTempMeta,
        ),
      );
    }
    if (data.containsKey('weather_cond')) {
      context.handle(
        _weatherCondMeta,
        weatherCond.isAcceptableOrUnknown(
          data['weather_cond']!,
          _weatherCondMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WearLogsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WearLogsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      garmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_id'],
      )!,
      outfitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outfit_id'],
      ),
      wornDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}worn_date'],
      )!,
      weatherTemp: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weather_temp'],
      ),
      weatherCond: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weather_cond'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $WearLogsTableTable createAlias(String alias) {
    return $WearLogsTableTable(attachedDatabase, alias);
  }
}

class WearLogsTableData extends DataClass
    implements Insertable<WearLogsTableData> {
  final String id;
  final String userId;
  final String garmentId;
  final String? outfitId;
  final String wornDate;
  final double? weatherTemp;
  final String? weatherCond;
  final String createdAt;
  const WearLogsTableData({
    required this.id,
    required this.userId,
    required this.garmentId,
    this.outfitId,
    required this.wornDate,
    this.weatherTemp,
    this.weatherCond,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['garment_id'] = Variable<String>(garmentId);
    if (!nullToAbsent || outfitId != null) {
      map['outfit_id'] = Variable<String>(outfitId);
    }
    map['worn_date'] = Variable<String>(wornDate);
    if (!nullToAbsent || weatherTemp != null) {
      map['weather_temp'] = Variable<double>(weatherTemp);
    }
    if (!nullToAbsent || weatherCond != null) {
      map['weather_cond'] = Variable<String>(weatherCond);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  WearLogsTableCompanion toCompanion(bool nullToAbsent) {
    return WearLogsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      garmentId: Value(garmentId),
      outfitId: outfitId == null && nullToAbsent
          ? const Value.absent()
          : Value(outfitId),
      wornDate: Value(wornDate),
      weatherTemp: weatherTemp == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherTemp),
      weatherCond: weatherCond == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherCond),
      createdAt: Value(createdAt),
    );
  }

  factory WearLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WearLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      garmentId: serializer.fromJson<String>(json['garmentId']),
      outfitId: serializer.fromJson<String?>(json['outfitId']),
      wornDate: serializer.fromJson<String>(json['wornDate']),
      weatherTemp: serializer.fromJson<double?>(json['weatherTemp']),
      weatherCond: serializer.fromJson<String?>(json['weatherCond']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'garmentId': serializer.toJson<String>(garmentId),
      'outfitId': serializer.toJson<String?>(outfitId),
      'wornDate': serializer.toJson<String>(wornDate),
      'weatherTemp': serializer.toJson<double?>(weatherTemp),
      'weatherCond': serializer.toJson<String?>(weatherCond),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  WearLogsTableData copyWith({
    String? id,
    String? userId,
    String? garmentId,
    Value<String?> outfitId = const Value.absent(),
    String? wornDate,
    Value<double?> weatherTemp = const Value.absent(),
    Value<String?> weatherCond = const Value.absent(),
    String? createdAt,
  }) => WearLogsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    garmentId: garmentId ?? this.garmentId,
    outfitId: outfitId.present ? outfitId.value : this.outfitId,
    wornDate: wornDate ?? this.wornDate,
    weatherTemp: weatherTemp.present ? weatherTemp.value : this.weatherTemp,
    weatherCond: weatherCond.present ? weatherCond.value : this.weatherCond,
    createdAt: createdAt ?? this.createdAt,
  );
  WearLogsTableData copyWithCompanion(WearLogsTableCompanion data) {
    return WearLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      garmentId: data.garmentId.present ? data.garmentId.value : this.garmentId,
      outfitId: data.outfitId.present ? data.outfitId.value : this.outfitId,
      wornDate: data.wornDate.present ? data.wornDate.value : this.wornDate,
      weatherTemp: data.weatherTemp.present
          ? data.weatherTemp.value
          : this.weatherTemp,
      weatherCond: data.weatherCond.present
          ? data.weatherCond.value
          : this.weatherCond,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WearLogsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('garmentId: $garmentId, ')
          ..write('outfitId: $outfitId, ')
          ..write('wornDate: $wornDate, ')
          ..write('weatherTemp: $weatherTemp, ')
          ..write('weatherCond: $weatherCond, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    garmentId,
    outfitId,
    wornDate,
    weatherTemp,
    weatherCond,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WearLogsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.garmentId == this.garmentId &&
          other.outfitId == this.outfitId &&
          other.wornDate == this.wornDate &&
          other.weatherTemp == this.weatherTemp &&
          other.weatherCond == this.weatherCond &&
          other.createdAt == this.createdAt);
}

class WearLogsTableCompanion extends UpdateCompanion<WearLogsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> garmentId;
  final Value<String?> outfitId;
  final Value<String> wornDate;
  final Value<double?> weatherTemp;
  final Value<String?> weatherCond;
  final Value<String> createdAt;
  final Value<int> rowid;
  const WearLogsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.garmentId = const Value.absent(),
    this.outfitId = const Value.absent(),
    this.wornDate = const Value.absent(),
    this.weatherTemp = const Value.absent(),
    this.weatherCond = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WearLogsTableCompanion.insert({
    required String id,
    required String userId,
    required String garmentId,
    this.outfitId = const Value.absent(),
    required String wornDate,
    this.weatherTemp = const Value.absent(),
    this.weatherCond = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       garmentId = Value(garmentId),
       wornDate = Value(wornDate),
       createdAt = Value(createdAt);
  static Insertable<WearLogsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? garmentId,
    Expression<String>? outfitId,
    Expression<String>? wornDate,
    Expression<double>? weatherTemp,
    Expression<String>? weatherCond,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (garmentId != null) 'garment_id': garmentId,
      if (outfitId != null) 'outfit_id': outfitId,
      if (wornDate != null) 'worn_date': wornDate,
      if (weatherTemp != null) 'weather_temp': weatherTemp,
      if (weatherCond != null) 'weather_cond': weatherCond,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WearLogsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? garmentId,
    Value<String?>? outfitId,
    Value<String>? wornDate,
    Value<double?>? weatherTemp,
    Value<String?>? weatherCond,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return WearLogsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      garmentId: garmentId ?? this.garmentId,
      outfitId: outfitId ?? this.outfitId,
      wornDate: wornDate ?? this.wornDate,
      weatherTemp: weatherTemp ?? this.weatherTemp,
      weatherCond: weatherCond ?? this.weatherCond,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (garmentId.present) {
      map['garment_id'] = Variable<String>(garmentId.value);
    }
    if (outfitId.present) {
      map['outfit_id'] = Variable<String>(outfitId.value);
    }
    if (wornDate.present) {
      map['worn_date'] = Variable<String>(wornDate.value);
    }
    if (weatherTemp.present) {
      map['weather_temp'] = Variable<double>(weatherTemp.value);
    }
    if (weatherCond.present) {
      map['weather_cond'] = Variable<String>(weatherCond.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WearLogsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('garmentId: $garmentId, ')
          ..write('outfitId: $outfitId, ')
          ..write('wornDate: $wornDate, ')
          ..write('weatherTemp: $weatherTemp, ')
          ..write('weatherCond: $weatherCond, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FamilyMembersTableTable extends FamilyMembersTable
    with TableInfo<$FamilyMembersTableTable, FamilyMembersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FamilyMembersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relationshipMeta = const VerificationMeta(
    'relationship',
  );
  @override
  late final GeneratedColumn<String> relationship = GeneratedColumn<String>(
    'relationship',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<String> birthDate = GeneratedColumn<String>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentSizeMeta = const VerificationMeta(
    'currentSize',
  );
  @override
  late final GeneratedColumn<String> currentSize = GeneratedColumn<String>(
    'current_size',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avatarUrlMeta = const VerificationMeta(
    'avatarUrl',
  );
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
    'avatar_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    relationship,
    birthDate,
    heightCm,
    weightKg,
    currentSize,
    avatarUrl,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'family_members_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FamilyMembersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('relationship')) {
      context.handle(
        _relationshipMeta,
        relationship.isAcceptableOrUnknown(
          data['relationship']!,
          _relationshipMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relationshipMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('current_size')) {
      context.handle(
        _currentSizeMeta,
        currentSize.isAcceptableOrUnknown(
          data['current_size']!,
          _currentSizeMeta,
        ),
      );
    }
    if (data.containsKey('avatar_url')) {
      context.handle(
        _avatarUrlMeta,
        avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FamilyMembersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FamilyMembersTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      relationship: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relationship'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}birth_date'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      currentSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_size'],
      ),
      avatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FamilyMembersTableTable createAlias(String alias) {
    return $FamilyMembersTableTable(attachedDatabase, alias);
  }
}

class FamilyMembersTableData extends DataClass
    implements Insertable<FamilyMembersTableData> {
  final String id;
  final String userId;
  final String name;
  final String relationship;
  final String? birthDate;
  final double? heightCm;
  final double? weightKg;
  final String? currentSize;
  final String? avatarUrl;
  final String createdAt;
  const FamilyMembersTableData({
    required this.id,
    required this.userId,
    required this.name,
    required this.relationship,
    this.birthDate,
    this.heightCm,
    this.weightKg,
    this.currentSize,
    this.avatarUrl,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    map['relationship'] = Variable<String>(relationship);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<String>(birthDate);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || currentSize != null) {
      map['current_size'] = Variable<String>(currentSize);
    }
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  FamilyMembersTableCompanion toCompanion(bool nullToAbsent) {
    return FamilyMembersTableCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      relationship: Value(relationship),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      currentSize: currentSize == null && nullToAbsent
          ? const Value.absent()
          : Value(currentSize),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      createdAt: Value(createdAt),
    );
  }

  factory FamilyMembersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FamilyMembersTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      relationship: serializer.fromJson<String>(json['relationship']),
      birthDate: serializer.fromJson<String?>(json['birthDate']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      currentSize: serializer.fromJson<String?>(json['currentSize']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'relationship': serializer.toJson<String>(relationship),
      'birthDate': serializer.toJson<String?>(birthDate),
      'heightCm': serializer.toJson<double?>(heightCm),
      'weightKg': serializer.toJson<double?>(weightKg),
      'currentSize': serializer.toJson<String?>(currentSize),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  FamilyMembersTableData copyWith({
    String? id,
    String? userId,
    String? name,
    String? relationship,
    Value<String?> birthDate = const Value.absent(),
    Value<double?> heightCm = const Value.absent(),
    Value<double?> weightKg = const Value.absent(),
    Value<String?> currentSize = const Value.absent(),
    Value<String?> avatarUrl = const Value.absent(),
    String? createdAt,
  }) => FamilyMembersTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    relationship: relationship ?? this.relationship,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    currentSize: currentSize.present ? currentSize.value : this.currentSize,
    avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
    createdAt: createdAt ?? this.createdAt,
  );
  FamilyMembersTableData copyWithCompanion(FamilyMembersTableCompanion data) {
    return FamilyMembersTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      relationship: data.relationship.present
          ? data.relationship.value
          : this.relationship,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      currentSize: data.currentSize.present
          ? data.currentSize.value
          : this.currentSize,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FamilyMembersTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('relationship: $relationship, ')
          ..write('birthDate: $birthDate, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('currentSize: $currentSize, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    relationship,
    birthDate,
    heightCm,
    weightKg,
    currentSize,
    avatarUrl,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FamilyMembersTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.relationship == this.relationship &&
          other.birthDate == this.birthDate &&
          other.heightCm == this.heightCm &&
          other.weightKg == this.weightKg &&
          other.currentSize == this.currentSize &&
          other.avatarUrl == this.avatarUrl &&
          other.createdAt == this.createdAt);
}

class FamilyMembersTableCompanion
    extends UpdateCompanion<FamilyMembersTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String> relationship;
  final Value<String?> birthDate;
  final Value<double?> heightCm;
  final Value<double?> weightKg;
  final Value<String?> currentSize;
  final Value<String?> avatarUrl;
  final Value<String> createdAt;
  final Value<int> rowid;
  const FamilyMembersTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.relationship = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.currentSize = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FamilyMembersTableCompanion.insert({
    required String id,
    required String userId,
    required String name,
    required String relationship,
    this.birthDate = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.currentSize = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       name = Value(name),
       relationship = Value(relationship),
       createdAt = Value(createdAt);
  static Insertable<FamilyMembersTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? relationship,
    Expression<String>? birthDate,
    Expression<double>? heightCm,
    Expression<double>? weightKg,
    Expression<String>? currentSize,
    Expression<String>? avatarUrl,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (relationship != null) 'relationship': relationship,
      if (birthDate != null) 'birth_date': birthDate,
      if (heightCm != null) 'height_cm': heightCm,
      if (weightKg != null) 'weight_kg': weightKg,
      if (currentSize != null) 'current_size': currentSize,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FamilyMembersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String>? relationship,
    Value<String?>? birthDate,
    Value<double?>? heightCm,
    Value<double?>? weightKg,
    Value<String?>? currentSize,
    Value<String?>? avatarUrl,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return FamilyMembersTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      relationship: relationship ?? this.relationship,
      birthDate: birthDate ?? this.birthDate,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      currentSize: currentSize ?? this.currentSize,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (relationship.present) {
      map['relationship'] = Variable<String>(relationship.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<String>(birthDate.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (currentSize.present) {
      map['current_size'] = Variable<String>(currentSize.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FamilyMembersTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('relationship: $relationship, ')
          ..write('birthDate: $birthDate, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('currentSize: $currentSize, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AlertsTableTable extends AlertsTable
    with TableInfo<$AlertsTableTable, AlertsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _garmentIdMeta = const VerificationMeta(
    'garmentId',
  );
  @override
  late final GeneratedColumn<String> garmentId = GeneratedColumn<String>(
    'garment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<int> isRead = GeneratedColumn<int>(
    'is_read',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isDismissedMeta = const VerificationMeta(
    'isDismissed',
  );
  @override
  late final GeneratedColumn<int> isDismissed = GeneratedColumn<int>(
    'is_dismissed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    type,
    garmentId,
    memberId,
    title,
    body,
    isRead,
    isDismissed,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alerts_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlertsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('garment_id')) {
      context.handle(
        _garmentIdMeta,
        garmentId.isAcceptableOrUnknown(data['garment_id']!, _garmentIdMeta),
      );
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('is_read')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta),
      );
    }
    if (data.containsKey('is_dismissed')) {
      context.handle(
        _isDismissedMeta,
        isDismissed.isAcceptableOrUnknown(
          data['is_dismissed']!,
          _isDismissedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlertsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlertsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      garmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_id'],
      ),
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      ),
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_read'],
      )!,
      isDismissed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_dismissed'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AlertsTableTable createAlias(String alias) {
    return $AlertsTableTable(attachedDatabase, alias);
  }
}

class AlertsTableData extends DataClass implements Insertable<AlertsTableData> {
  final String id;
  final String userId;
  final String type;
  final String? garmentId;
  final String? memberId;
  final String title;
  final String? body;
  final int isRead;
  final int isDismissed;
  final String createdAt;
  const AlertsTableData({
    required this.id,
    required this.userId,
    required this.type,
    this.garmentId,
    this.memberId,
    required this.title,
    this.body,
    required this.isRead,
    required this.isDismissed,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || garmentId != null) {
      map['garment_id'] = Variable<String>(garmentId);
    }
    if (!nullToAbsent || memberId != null) {
      map['member_id'] = Variable<String>(memberId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || body != null) {
      map['body'] = Variable<String>(body);
    }
    map['is_read'] = Variable<int>(isRead);
    map['is_dismissed'] = Variable<int>(isDismissed);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  AlertsTableCompanion toCompanion(bool nullToAbsent) {
    return AlertsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      type: Value(type),
      garmentId: garmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(garmentId),
      memberId: memberId == null && nullToAbsent
          ? const Value.absent()
          : Value(memberId),
      title: Value(title),
      body: body == null && nullToAbsent ? const Value.absent() : Value(body),
      isRead: Value(isRead),
      isDismissed: Value(isDismissed),
      createdAt: Value(createdAt),
    );
  }

  factory AlertsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlertsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      type: serializer.fromJson<String>(json['type']),
      garmentId: serializer.fromJson<String?>(json['garmentId']),
      memberId: serializer.fromJson<String?>(json['memberId']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String?>(json['body']),
      isRead: serializer.fromJson<int>(json['isRead']),
      isDismissed: serializer.fromJson<int>(json['isDismissed']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'type': serializer.toJson<String>(type),
      'garmentId': serializer.toJson<String?>(garmentId),
      'memberId': serializer.toJson<String?>(memberId),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String?>(body),
      'isRead': serializer.toJson<int>(isRead),
      'isDismissed': serializer.toJson<int>(isDismissed),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  AlertsTableData copyWith({
    String? id,
    String? userId,
    String? type,
    Value<String?> garmentId = const Value.absent(),
    Value<String?> memberId = const Value.absent(),
    String? title,
    Value<String?> body = const Value.absent(),
    int? isRead,
    int? isDismissed,
    String? createdAt,
  }) => AlertsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    type: type ?? this.type,
    garmentId: garmentId.present ? garmentId.value : this.garmentId,
    memberId: memberId.present ? memberId.value : this.memberId,
    title: title ?? this.title,
    body: body.present ? body.value : this.body,
    isRead: isRead ?? this.isRead,
    isDismissed: isDismissed ?? this.isDismissed,
    createdAt: createdAt ?? this.createdAt,
  );
  AlertsTableData copyWithCompanion(AlertsTableCompanion data) {
    return AlertsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      type: data.type.present ? data.type.value : this.type,
      garmentId: data.garmentId.present ? data.garmentId.value : this.garmentId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      isDismissed: data.isDismissed.present
          ? data.isDismissed.value
          : this.isDismissed,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlertsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('type: $type, ')
          ..write('garmentId: $garmentId, ')
          ..write('memberId: $memberId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('isRead: $isRead, ')
          ..write('isDismissed: $isDismissed, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    type,
    garmentId,
    memberId,
    title,
    body,
    isRead,
    isDismissed,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlertsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.type == this.type &&
          other.garmentId == this.garmentId &&
          other.memberId == this.memberId &&
          other.title == this.title &&
          other.body == this.body &&
          other.isRead == this.isRead &&
          other.isDismissed == this.isDismissed &&
          other.createdAt == this.createdAt);
}

class AlertsTableCompanion extends UpdateCompanion<AlertsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> type;
  final Value<String?> garmentId;
  final Value<String?> memberId;
  final Value<String> title;
  final Value<String?> body;
  final Value<int> isRead;
  final Value<int> isDismissed;
  final Value<String> createdAt;
  final Value<int> rowid;
  const AlertsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.type = const Value.absent(),
    this.garmentId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.isRead = const Value.absent(),
    this.isDismissed = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlertsTableCompanion.insert({
    required String id,
    required String userId,
    required String type,
    this.garmentId = const Value.absent(),
    this.memberId = const Value.absent(),
    required String title,
    this.body = const Value.absent(),
    this.isRead = const Value.absent(),
    this.isDismissed = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       type = Value(type),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<AlertsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? type,
    Expression<String>? garmentId,
    Expression<String>? memberId,
    Expression<String>? title,
    Expression<String>? body,
    Expression<int>? isRead,
    Expression<int>? isDismissed,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (type != null) 'type': type,
      if (garmentId != null) 'garment_id': garmentId,
      if (memberId != null) 'member_id': memberId,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (isRead != null) 'is_read': isRead,
      if (isDismissed != null) 'is_dismissed': isDismissed,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlertsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? type,
    Value<String?>? garmentId,
    Value<String?>? memberId,
    Value<String>? title,
    Value<String?>? body,
    Value<int>? isRead,
    Value<int>? isDismissed,
    Value<String>? createdAt,
    Value<int>? rowid,
  }) {
    return AlertsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      garmentId: garmentId ?? this.garmentId,
      memberId: memberId ?? this.memberId,
      title: title ?? this.title,
      body: body ?? this.body,
      isRead: isRead ?? this.isRead,
      isDismissed: isDismissed ?? this.isDismissed,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (garmentId.present) {
      map['garment_id'] = Variable<String>(garmentId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<int>(isRead.value);
    }
    if (isDismissed.present) {
      map['is_dismissed'] = Variable<int>(isDismissed.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('type: $type, ')
          ..write('garmentId: $garmentId, ')
          ..write('memberId: $memberId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('isRead: $isRead, ')
          ..write('isDismissed: $isDismissed, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GarmentsTableTable garmentsTable = $GarmentsTableTable(this);
  late final $OutfitsTableTable outfitsTable = $OutfitsTableTable(this);
  late final $WearLogsTableTable wearLogsTable = $WearLogsTableTable(this);
  late final $FamilyMembersTableTable familyMembersTable =
      $FamilyMembersTableTable(this);
  late final $AlertsTableTable alertsTable = $AlertsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    garmentsTable,
    outfitsTable,
    wearLogsTable,
    familyMembersTable,
    alertsTable,
  ];
}

typedef $$GarmentsTableTableCreateCompanionBuilder =
    GarmentsTableCompanion Function({
      required String id,
      required String userId,
      Value<String?> memberId,
      required String name,
      required String category,
      Value<String?> subcategory,
      Value<String?> colorHex,
      Value<String?> colorName,
      Value<String?> secondaryColors,
      Value<String?> size,
      Value<String?> brand,
      Value<double?> price,
      Value<String> currency,
      Value<String?> purchaseDate,
      Value<String?> occasions,
      Value<String?> seasons,
      Value<String?> moodTags,
      Value<String?> fabric,
      Value<String?> washInstructions,
      Value<String?> barcode,
      Value<String?> photoUrls,
      Value<String?> imageHash,
      Value<int> wearCount,
      Value<String?> lastWornDate,
      required String laundryStatus,
      Value<String?> dirtySince,
      Value<int> conditionScore,
      Value<int?> ecoScore,
      Value<double?> resaleEstimate,
      Value<int> isArchived,
      Value<String?> archivedReason,
      required String createdAt,
      Value<String?> updatedAt,
      Value<int> rowid,
    });
typedef $$GarmentsTableTableUpdateCompanionBuilder =
    GarmentsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String?> memberId,
      Value<String> name,
      Value<String> category,
      Value<String?> subcategory,
      Value<String?> colorHex,
      Value<String?> colorName,
      Value<String?> secondaryColors,
      Value<String?> size,
      Value<String?> brand,
      Value<double?> price,
      Value<String> currency,
      Value<String?> purchaseDate,
      Value<String?> occasions,
      Value<String?> seasons,
      Value<String?> moodTags,
      Value<String?> fabric,
      Value<String?> washInstructions,
      Value<String?> barcode,
      Value<String?> photoUrls,
      Value<String?> imageHash,
      Value<int> wearCount,
      Value<String?> lastWornDate,
      Value<String> laundryStatus,
      Value<String?> dirtySince,
      Value<int> conditionScore,
      Value<int?> ecoScore,
      Value<double?> resaleEstimate,
      Value<int> isArchived,
      Value<String?> archivedReason,
      Value<String> createdAt,
      Value<String?> updatedAt,
      Value<int> rowid,
    });

class $$GarmentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $GarmentsTableTable> {
  $$GarmentsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subcategory => $composableBuilder(
    column: $table.subcategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorName => $composableBuilder(
    column: $table.colorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondaryColors => $composableBuilder(
    column: $table.secondaryColors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get occasions => $composableBuilder(
    column: $table.occasions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seasons => $composableBuilder(
    column: $table.seasons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moodTags => $composableBuilder(
    column: $table.moodTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fabric => $composableBuilder(
    column: $table.fabric,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get washInstructions => $composableBuilder(
    column: $table.washInstructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoUrls => $composableBuilder(
    column: $table.photoUrls,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageHash => $composableBuilder(
    column: $table.imageHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wearCount => $composableBuilder(
    column: $table.wearCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastWornDate => $composableBuilder(
    column: $table.lastWornDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get laundryStatus => $composableBuilder(
    column: $table.laundryStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dirtySince => $composableBuilder(
    column: $table.dirtySince,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conditionScore => $composableBuilder(
    column: $table.conditionScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ecoScore => $composableBuilder(
    column: $table.ecoScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get resaleEstimate => $composableBuilder(
    column: $table.resaleEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get archivedReason => $composableBuilder(
    column: $table.archivedReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GarmentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GarmentsTableTable> {
  $$GarmentsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subcategory => $composableBuilder(
    column: $table.subcategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorName => $composableBuilder(
    column: $table.colorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondaryColors => $composableBuilder(
    column: $table.secondaryColors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occasions => $composableBuilder(
    column: $table.occasions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seasons => $composableBuilder(
    column: $table.seasons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moodTags => $composableBuilder(
    column: $table.moodTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fabric => $composableBuilder(
    column: $table.fabric,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get washInstructions => $composableBuilder(
    column: $table.washInstructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUrls => $composableBuilder(
    column: $table.photoUrls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageHash => $composableBuilder(
    column: $table.imageHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wearCount => $composableBuilder(
    column: $table.wearCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastWornDate => $composableBuilder(
    column: $table.lastWornDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get laundryStatus => $composableBuilder(
    column: $table.laundryStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dirtySince => $composableBuilder(
    column: $table.dirtySince,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conditionScore => $composableBuilder(
    column: $table.conditionScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ecoScore => $composableBuilder(
    column: $table.ecoScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get resaleEstimate => $composableBuilder(
    column: $table.resaleEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get archivedReason => $composableBuilder(
    column: $table.archivedReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GarmentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GarmentsTableTable> {
  $$GarmentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get subcategory => $composableBuilder(
    column: $table.subcategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get colorName =>
      $composableBuilder(column: $table.colorName, builder: (column) => column);

  GeneratedColumn<String> get secondaryColors => $composableBuilder(
    column: $table.secondaryColors,
    builder: (column) => column,
  );

  GeneratedColumn<String> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get occasions =>
      $composableBuilder(column: $table.occasions, builder: (column) => column);

  GeneratedColumn<String> get seasons =>
      $composableBuilder(column: $table.seasons, builder: (column) => column);

  GeneratedColumn<String> get moodTags =>
      $composableBuilder(column: $table.moodTags, builder: (column) => column);

  GeneratedColumn<String> get fabric =>
      $composableBuilder(column: $table.fabric, builder: (column) => column);

  GeneratedColumn<String> get washInstructions => $composableBuilder(
    column: $table.washInstructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<String> get photoUrls =>
      $composableBuilder(column: $table.photoUrls, builder: (column) => column);

  GeneratedColumn<String> get imageHash =>
      $composableBuilder(column: $table.imageHash, builder: (column) => column);

  GeneratedColumn<int> get wearCount =>
      $composableBuilder(column: $table.wearCount, builder: (column) => column);

  GeneratedColumn<String> get lastWornDate => $composableBuilder(
    column: $table.lastWornDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get laundryStatus => $composableBuilder(
    column: $table.laundryStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dirtySince => $composableBuilder(
    column: $table.dirtySince,
    builder: (column) => column,
  );

  GeneratedColumn<int> get conditionScore => $composableBuilder(
    column: $table.conditionScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ecoScore =>
      $composableBuilder(column: $table.ecoScore, builder: (column) => column);

  GeneratedColumn<double> get resaleEstimate => $composableBuilder(
    column: $table.resaleEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<String> get archivedReason => $composableBuilder(
    column: $table.archivedReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$GarmentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GarmentsTableTable,
          GarmentsTableData,
          $$GarmentsTableTableFilterComposer,
          $$GarmentsTableTableOrderingComposer,
          $$GarmentsTableTableAnnotationComposer,
          $$GarmentsTableTableCreateCompanionBuilder,
          $$GarmentsTableTableUpdateCompanionBuilder,
          (
            GarmentsTableData,
            BaseReferences<
              _$AppDatabase,
              $GarmentsTableTable,
              GarmentsTableData
            >,
          ),
          GarmentsTableData,
          PrefetchHooks Function()
        > {
  $$GarmentsTableTableTableManager(_$AppDatabase db, $GarmentsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GarmentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GarmentsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GarmentsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> memberId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> subcategory = const Value.absent(),
                Value<String?> colorHex = const Value.absent(),
                Value<String?> colorName = const Value.absent(),
                Value<String?> secondaryColors = const Value.absent(),
                Value<String?> size = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<double?> price = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String?> purchaseDate = const Value.absent(),
                Value<String?> occasions = const Value.absent(),
                Value<String?> seasons = const Value.absent(),
                Value<String?> moodTags = const Value.absent(),
                Value<String?> fabric = const Value.absent(),
                Value<String?> washInstructions = const Value.absent(),
                Value<String?> barcode = const Value.absent(),
                Value<String?> photoUrls = const Value.absent(),
                Value<String?> imageHash = const Value.absent(),
                Value<int> wearCount = const Value.absent(),
                Value<String?> lastWornDate = const Value.absent(),
                Value<String> laundryStatus = const Value.absent(),
                Value<String?> dirtySince = const Value.absent(),
                Value<int> conditionScore = const Value.absent(),
                Value<int?> ecoScore = const Value.absent(),
                Value<double?> resaleEstimate = const Value.absent(),
                Value<int> isArchived = const Value.absent(),
                Value<String?> archivedReason = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GarmentsTableCompanion(
                id: id,
                userId: userId,
                memberId: memberId,
                name: name,
                category: category,
                subcategory: subcategory,
                colorHex: colorHex,
                colorName: colorName,
                secondaryColors: secondaryColors,
                size: size,
                brand: brand,
                price: price,
                currency: currency,
                purchaseDate: purchaseDate,
                occasions: occasions,
                seasons: seasons,
                moodTags: moodTags,
                fabric: fabric,
                washInstructions: washInstructions,
                barcode: barcode,
                photoUrls: photoUrls,
                imageHash: imageHash,
                wearCount: wearCount,
                lastWornDate: lastWornDate,
                laundryStatus: laundryStatus,
                dirtySince: dirtySince,
                conditionScore: conditionScore,
                ecoScore: ecoScore,
                resaleEstimate: resaleEstimate,
                isArchived: isArchived,
                archivedReason: archivedReason,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> memberId = const Value.absent(),
                required String name,
                required String category,
                Value<String?> subcategory = const Value.absent(),
                Value<String?> colorHex = const Value.absent(),
                Value<String?> colorName = const Value.absent(),
                Value<String?> secondaryColors = const Value.absent(),
                Value<String?> size = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<double?> price = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String?> purchaseDate = const Value.absent(),
                Value<String?> occasions = const Value.absent(),
                Value<String?> seasons = const Value.absent(),
                Value<String?> moodTags = const Value.absent(),
                Value<String?> fabric = const Value.absent(),
                Value<String?> washInstructions = const Value.absent(),
                Value<String?> barcode = const Value.absent(),
                Value<String?> photoUrls = const Value.absent(),
                Value<String?> imageHash = const Value.absent(),
                Value<int> wearCount = const Value.absent(),
                Value<String?> lastWornDate = const Value.absent(),
                required String laundryStatus,
                Value<String?> dirtySince = const Value.absent(),
                Value<int> conditionScore = const Value.absent(),
                Value<int?> ecoScore = const Value.absent(),
                Value<double?> resaleEstimate = const Value.absent(),
                Value<int> isArchived = const Value.absent(),
                Value<String?> archivedReason = const Value.absent(),
                required String createdAt,
                Value<String?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GarmentsTableCompanion.insert(
                id: id,
                userId: userId,
                memberId: memberId,
                name: name,
                category: category,
                subcategory: subcategory,
                colorHex: colorHex,
                colorName: colorName,
                secondaryColors: secondaryColors,
                size: size,
                brand: brand,
                price: price,
                currency: currency,
                purchaseDate: purchaseDate,
                occasions: occasions,
                seasons: seasons,
                moodTags: moodTags,
                fabric: fabric,
                washInstructions: washInstructions,
                barcode: barcode,
                photoUrls: photoUrls,
                imageHash: imageHash,
                wearCount: wearCount,
                lastWornDate: lastWornDate,
                laundryStatus: laundryStatus,
                dirtySince: dirtySince,
                conditionScore: conditionScore,
                ecoScore: ecoScore,
                resaleEstimate: resaleEstimate,
                isArchived: isArchived,
                archivedReason: archivedReason,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GarmentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GarmentsTableTable,
      GarmentsTableData,
      $$GarmentsTableTableFilterComposer,
      $$GarmentsTableTableOrderingComposer,
      $$GarmentsTableTableAnnotationComposer,
      $$GarmentsTableTableCreateCompanionBuilder,
      $$GarmentsTableTableUpdateCompanionBuilder,
      (
        GarmentsTableData,
        BaseReferences<_$AppDatabase, $GarmentsTableTable, GarmentsTableData>,
      ),
      GarmentsTableData,
      PrefetchHooks Function()
    >;
typedef $$OutfitsTableTableCreateCompanionBuilder =
    OutfitsTableCompanion Function({
      required String id,
      required String userId,
      Value<String?> name,
      required String garmentIds,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$OutfitsTableTableUpdateCompanionBuilder =
    OutfitsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String?> name,
      Value<String> garmentIds,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$OutfitsTableTableFilterComposer
    extends Composer<_$AppDatabase, $OutfitsTableTable> {
  $$OutfitsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentIds => $composableBuilder(
    column: $table.garmentIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutfitsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OutfitsTableTable> {
  $$OutfitsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentIds => $composableBuilder(
    column: $table.garmentIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutfitsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutfitsTableTable> {
  $$OutfitsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get garmentIds => $composableBuilder(
    column: $table.garmentIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$OutfitsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutfitsTableTable,
          OutfitsTableData,
          $$OutfitsTableTableFilterComposer,
          $$OutfitsTableTableOrderingComposer,
          $$OutfitsTableTableAnnotationComposer,
          $$OutfitsTableTableCreateCompanionBuilder,
          $$OutfitsTableTableUpdateCompanionBuilder,
          (
            OutfitsTableData,
            BaseReferences<_$AppDatabase, $OutfitsTableTable, OutfitsTableData>,
          ),
          OutfitsTableData,
          PrefetchHooks Function()
        > {
  $$OutfitsTableTableTableManager(_$AppDatabase db, $OutfitsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutfitsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutfitsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutfitsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String> garmentIds = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutfitsTableCompanion(
                id: id,
                userId: userId,
                name: name,
                garmentIds: garmentIds,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                Value<String?> name = const Value.absent(),
                required String garmentIds,
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => OutfitsTableCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                garmentIds: garmentIds,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutfitsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutfitsTableTable,
      OutfitsTableData,
      $$OutfitsTableTableFilterComposer,
      $$OutfitsTableTableOrderingComposer,
      $$OutfitsTableTableAnnotationComposer,
      $$OutfitsTableTableCreateCompanionBuilder,
      $$OutfitsTableTableUpdateCompanionBuilder,
      (
        OutfitsTableData,
        BaseReferences<_$AppDatabase, $OutfitsTableTable, OutfitsTableData>,
      ),
      OutfitsTableData,
      PrefetchHooks Function()
    >;
typedef $$WearLogsTableTableCreateCompanionBuilder =
    WearLogsTableCompanion Function({
      required String id,
      required String userId,
      required String garmentId,
      Value<String?> outfitId,
      required String wornDate,
      Value<double?> weatherTemp,
      Value<String?> weatherCond,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$WearLogsTableTableUpdateCompanionBuilder =
    WearLogsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> garmentId,
      Value<String?> outfitId,
      Value<String> wornDate,
      Value<double?> weatherTemp,
      Value<String?> weatherCond,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$WearLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $WearLogsTableTable> {
  $$WearLogsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentId => $composableBuilder(
    column: $table.garmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wornDate => $composableBuilder(
    column: $table.wornDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weatherTemp => $composableBuilder(
    column: $table.weatherTemp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weatherCond => $composableBuilder(
    column: $table.weatherCond,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WearLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WearLogsTableTable> {
  $$WearLogsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentId => $composableBuilder(
    column: $table.garmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outfitId => $composableBuilder(
    column: $table.outfitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wornDate => $composableBuilder(
    column: $table.wornDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weatherTemp => $composableBuilder(
    column: $table.weatherTemp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weatherCond => $composableBuilder(
    column: $table.weatherCond,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WearLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WearLogsTableTable> {
  $$WearLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get garmentId =>
      $composableBuilder(column: $table.garmentId, builder: (column) => column);

  GeneratedColumn<String> get outfitId =>
      $composableBuilder(column: $table.outfitId, builder: (column) => column);

  GeneratedColumn<String> get wornDate =>
      $composableBuilder(column: $table.wornDate, builder: (column) => column);

  GeneratedColumn<double> get weatherTemp => $composableBuilder(
    column: $table.weatherTemp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weatherCond => $composableBuilder(
    column: $table.weatherCond,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$WearLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WearLogsTableTable,
          WearLogsTableData,
          $$WearLogsTableTableFilterComposer,
          $$WearLogsTableTableOrderingComposer,
          $$WearLogsTableTableAnnotationComposer,
          $$WearLogsTableTableCreateCompanionBuilder,
          $$WearLogsTableTableUpdateCompanionBuilder,
          (
            WearLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $WearLogsTableTable,
              WearLogsTableData
            >,
          ),
          WearLogsTableData,
          PrefetchHooks Function()
        > {
  $$WearLogsTableTableTableManager(_$AppDatabase db, $WearLogsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WearLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WearLogsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WearLogsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> garmentId = const Value.absent(),
                Value<String?> outfitId = const Value.absent(),
                Value<String> wornDate = const Value.absent(),
                Value<double?> weatherTemp = const Value.absent(),
                Value<String?> weatherCond = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearLogsTableCompanion(
                id: id,
                userId: userId,
                garmentId: garmentId,
                outfitId: outfitId,
                wornDate: wornDate,
                weatherTemp: weatherTemp,
                weatherCond: weatherCond,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String garmentId,
                Value<String?> outfitId = const Value.absent(),
                required String wornDate,
                Value<double?> weatherTemp = const Value.absent(),
                Value<String?> weatherCond = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => WearLogsTableCompanion.insert(
                id: id,
                userId: userId,
                garmentId: garmentId,
                outfitId: outfitId,
                wornDate: wornDate,
                weatherTemp: weatherTemp,
                weatherCond: weatherCond,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WearLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WearLogsTableTable,
      WearLogsTableData,
      $$WearLogsTableTableFilterComposer,
      $$WearLogsTableTableOrderingComposer,
      $$WearLogsTableTableAnnotationComposer,
      $$WearLogsTableTableCreateCompanionBuilder,
      $$WearLogsTableTableUpdateCompanionBuilder,
      (
        WearLogsTableData,
        BaseReferences<_$AppDatabase, $WearLogsTableTable, WearLogsTableData>,
      ),
      WearLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$FamilyMembersTableTableCreateCompanionBuilder =
    FamilyMembersTableCompanion Function({
      required String id,
      required String userId,
      required String name,
      required String relationship,
      Value<String?> birthDate,
      Value<double?> heightCm,
      Value<double?> weightKg,
      Value<String?> currentSize,
      Value<String?> avatarUrl,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$FamilyMembersTableTableUpdateCompanionBuilder =
    FamilyMembersTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> name,
      Value<String> relationship,
      Value<String?> birthDate,
      Value<double?> heightCm,
      Value<double?> weightKg,
      Value<String?> currentSize,
      Value<String?> avatarUrl,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$FamilyMembersTableTableFilterComposer
    extends Composer<_$AppDatabase, $FamilyMembersTableTable> {
  $$FamilyMembersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentSize => $composableBuilder(
    column: $table.currentSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FamilyMembersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FamilyMembersTableTable> {
  $$FamilyMembersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentSize => $composableBuilder(
    column: $table.currentSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FamilyMembersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FamilyMembersTableTable> {
  $$FamilyMembersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => column,
  );

  GeneratedColumn<String> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<String> get currentSize => $composableBuilder(
    column: $table.currentSize,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FamilyMembersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FamilyMembersTableTable,
          FamilyMembersTableData,
          $$FamilyMembersTableTableFilterComposer,
          $$FamilyMembersTableTableOrderingComposer,
          $$FamilyMembersTableTableAnnotationComposer,
          $$FamilyMembersTableTableCreateCompanionBuilder,
          $$FamilyMembersTableTableUpdateCompanionBuilder,
          (
            FamilyMembersTableData,
            BaseReferences<
              _$AppDatabase,
              $FamilyMembersTableTable,
              FamilyMembersTableData
            >,
          ),
          FamilyMembersTableData,
          PrefetchHooks Function()
        > {
  $$FamilyMembersTableTableTableManager(
    _$AppDatabase db,
    $FamilyMembersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FamilyMembersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FamilyMembersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FamilyMembersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> relationship = const Value.absent(),
                Value<String?> birthDate = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<String?> currentSize = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FamilyMembersTableCompanion(
                id: id,
                userId: userId,
                name: name,
                relationship: relationship,
                birthDate: birthDate,
                heightCm: heightCm,
                weightKg: weightKg,
                currentSize: currentSize,
                avatarUrl: avatarUrl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String name,
                required String relationship,
                Value<String?> birthDate = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<String?> currentSize = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => FamilyMembersTableCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                relationship: relationship,
                birthDate: birthDate,
                heightCm: heightCm,
                weightKg: weightKg,
                currentSize: currentSize,
                avatarUrl: avatarUrl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FamilyMembersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FamilyMembersTableTable,
      FamilyMembersTableData,
      $$FamilyMembersTableTableFilterComposer,
      $$FamilyMembersTableTableOrderingComposer,
      $$FamilyMembersTableTableAnnotationComposer,
      $$FamilyMembersTableTableCreateCompanionBuilder,
      $$FamilyMembersTableTableUpdateCompanionBuilder,
      (
        FamilyMembersTableData,
        BaseReferences<
          _$AppDatabase,
          $FamilyMembersTableTable,
          FamilyMembersTableData
        >,
      ),
      FamilyMembersTableData,
      PrefetchHooks Function()
    >;
typedef $$AlertsTableTableCreateCompanionBuilder =
    AlertsTableCompanion Function({
      required String id,
      required String userId,
      required String type,
      Value<String?> garmentId,
      Value<String?> memberId,
      required String title,
      Value<String?> body,
      Value<int> isRead,
      Value<int> isDismissed,
      required String createdAt,
      Value<int> rowid,
    });
typedef $$AlertsTableTableUpdateCompanionBuilder =
    AlertsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> type,
      Value<String?> garmentId,
      Value<String?> memberId,
      Value<String> title,
      Value<String?> body,
      Value<int> isRead,
      Value<int> isDismissed,
      Value<String> createdAt,
      Value<int> rowid,
    });

class $$AlertsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AlertsTableTable> {
  $$AlertsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentId => $composableBuilder(
    column: $table.garmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isDismissed => $composableBuilder(
    column: $table.isDismissed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlertsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AlertsTableTable> {
  $$AlertsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentId => $composableBuilder(
    column: $table.garmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isDismissed => $composableBuilder(
    column: $table.isDismissed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlertsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlertsTableTable> {
  $$AlertsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get garmentId =>
      $composableBuilder(column: $table.garmentId, builder: (column) => column);

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<int> get isDismissed => $composableBuilder(
    column: $table.isDismissed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AlertsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertsTableTable,
          AlertsTableData,
          $$AlertsTableTableFilterComposer,
          $$AlertsTableTableOrderingComposer,
          $$AlertsTableTableAnnotationComposer,
          $$AlertsTableTableCreateCompanionBuilder,
          $$AlertsTableTableUpdateCompanionBuilder,
          (
            AlertsTableData,
            BaseReferences<_$AppDatabase, $AlertsTableTable, AlertsTableData>,
          ),
          AlertsTableData,
          PrefetchHooks Function()
        > {
  $$AlertsTableTableTableManager(_$AppDatabase db, $AlertsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlertsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlertsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> garmentId = const Value.absent(),
                Value<String?> memberId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> body = const Value.absent(),
                Value<int> isRead = const Value.absent(),
                Value<int> isDismissed = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertsTableCompanion(
                id: id,
                userId: userId,
                type: type,
                garmentId: garmentId,
                memberId: memberId,
                title: title,
                body: body,
                isRead: isRead,
                isDismissed: isDismissed,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String type,
                Value<String?> garmentId = const Value.absent(),
                Value<String?> memberId = const Value.absent(),
                required String title,
                Value<String?> body = const Value.absent(),
                Value<int> isRead = const Value.absent(),
                Value<int> isDismissed = const Value.absent(),
                required String createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AlertsTableCompanion.insert(
                id: id,
                userId: userId,
                type: type,
                garmentId: garmentId,
                memberId: memberId,
                title: title,
                body: body,
                isRead: isRead,
                isDismissed: isDismissed,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlertsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertsTableTable,
      AlertsTableData,
      $$AlertsTableTableFilterComposer,
      $$AlertsTableTableOrderingComposer,
      $$AlertsTableTableAnnotationComposer,
      $$AlertsTableTableCreateCompanionBuilder,
      $$AlertsTableTableUpdateCompanionBuilder,
      (
        AlertsTableData,
        BaseReferences<_$AppDatabase, $AlertsTableTable, AlertsTableData>,
      ),
      AlertsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GarmentsTableTableTableManager get garmentsTable =>
      $$GarmentsTableTableTableManager(_db, _db.garmentsTable);
  $$OutfitsTableTableTableManager get outfitsTable =>
      $$OutfitsTableTableTableManager(_db, _db.outfitsTable);
  $$WearLogsTableTableTableManager get wearLogsTable =>
      $$WearLogsTableTableTableManager(_db, _db.wearLogsTable);
  $$FamilyMembersTableTableTableManager get familyMembersTable =>
      $$FamilyMembersTableTableTableManager(_db, _db.familyMembersTable);
  $$AlertsTableTableTableManager get alertsTable =>
      $$AlertsTableTableTableManager(_db, _db.alertsTable);
}
