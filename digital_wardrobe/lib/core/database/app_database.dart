import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

class GarmentsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn? get memberId => text().nullable()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn? get subcategory => text().nullable()();
  TextColumn? get colorHex => text().nullable()();
  TextColumn? get colorName => text().nullable()();
  TextColumn? get secondaryColors => text().nullable()();
  TextColumn? get size => text().nullable()();
  TextColumn? get brand => text().nullable()();
  RealColumn? get price => real().nullable()();
  TextColumn get currency => text().withDefault(const Constant('PKR'))();
  TextColumn? get purchaseDate => text().nullable()();
  TextColumn? get occasions => text().nullable()();
  TextColumn? get seasons => text().nullable()();
  TextColumn? get moodTags => text().nullable()();
  TextColumn? get fabric => text().nullable()();
  TextColumn? get washInstructions => text().nullable()();
  TextColumn? get barcode => text().nullable()();
  TextColumn? get photoUrls => text().nullable()();
  TextColumn? get imageHash => text().nullable()();
  IntColumn get wearCount => integer().withDefault(const Constant(0))();
  TextColumn? get lastWornDate => text().nullable()();
  TextColumn get laundryStatus => text()();
  TextColumn? get dirtySince => text().nullable()();
  IntColumn get conditionScore => integer().withDefault(const Constant(100))();
  IntColumn? get ecoScore => integer().nullable()();
  RealColumn? get resaleEstimate => real().nullable()();
  IntColumn get isArchived => integer().withDefault(const Constant(0))();
  TextColumn? get archivedReason => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn? get updatedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class OutfitsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn? get name => text().nullable()();
  TextColumn get garmentIds => text()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class WearLogsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get garmentId => text()();
  TextColumn? get outfitId => text().nullable()();
  TextColumn get wornDate => text()();
  RealColumn? get weatherTemp => real().nullable()();
  TextColumn? get weatherCond => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class FamilyMembersTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();
  TextColumn get relationship => text()();
  TextColumn? get birthDate => text().nullable()();
  RealColumn? get heightCm => real().nullable()();
  RealColumn? get weightKg => real().nullable()();
  TextColumn? get currentSize => text().nullable()();
  TextColumn? get avatarUrl => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class AlertsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get type => text()();
  TextColumn? get garmentId => text().nullable()();
  TextColumn? get memberId => text().nullable()();
  TextColumn get title => text()();
  TextColumn? get body => text().nullable()();
  IntColumn get isRead => integer().withDefault(const Constant(0))();
  IntColumn get isDismissed => integer().withDefault(const Constant(0))();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [
  GarmentsTable,
  OutfitsTable,
  WearLogsTable,
  FamilyMembersTable,
  AlertsTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'wardrobe_cache.sqlite'));
    return NativeDatabase(file);
  });
}
