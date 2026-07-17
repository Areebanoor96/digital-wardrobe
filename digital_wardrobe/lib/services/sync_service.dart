import 'package:drift/drift.dart';
import '../core/database/app_database.dart';
import '../core/services/supabase_service.dart';
import '../models/enums.dart';
import '../models/garment.dart';
import '../models/outfit.dart';
import '../models/family_member.dart';
import '../models/wear_log.dart';
import '../models/alert.dart';

class SyncService {
  final AppDatabase _db;
  SyncService(this._db);

  Future<void> syncAll() async {
    await Future.wait([
      syncGarments(),
      syncOutfits(),
      syncWearLogs(),
      syncFamilyMembers(),
      syncAlerts(),
    ]);
  }

  Future<void> syncGarments() async {
    final data = await SupabaseService.client
        .from('garments').select().eq('user_id', SupabaseService.client.auth.currentUser!.id);
    await _db.batch((b) {
      b.deleteAll(_db.garmentsTable);
      for (final row in data) {
        final g = Garment.fromJson(row);
        b.insert(_db.garmentsTable, GarmentsTableCompanion.insert(
          id: g.id,
          userId: g.userId,
          memberId: Value<String?>(g.memberId),
          name: g.name,
          category: g.category.name,
          subcategory: Value<String?>(g.subcategory),
          colorHex: Value<String?>(g.colorHex),
          colorName: Value<String?>(g.colorName),
          secondaryColors: Value<String?>(g.secondaryColors?.join(',')),
          size: Value<String?>(g.size),
          brand: Value<String?>(g.brand),
          price: Value<double?>(g.price),
          currency: Value<String>(g.currency),
          purchaseDate: Value<String?>(g.purchaseDate?.toIso8601String().split('T')[0]),
          occasions: Value<String?>(g.occasions.map((e) => e.name).join(',')),
          seasons: Value<String?>(g.seasons.map((e) => e.name).join(',')),
          moodTags: Value<String?>(g.moodTags.map((e) => e.name).join(',')),
          fabric: Value<String?>(g.fabric),
          washInstructions: Value<String?>(g.washInstructions),
          barcode: Value<String?>(g.barcode),
          photoUrls: Value<String?>(g.photoUrls.join(',')),
          imageHash: Value<String?>(g.imageHash),
          wearCount: Value<int>(g.wearCount),
          lastWornDate: Value<String?>(g.lastWornDate?.toIso8601String().split('T')[0]),
          laundryStatus: g.laundryStatus.name,
          dirtySince: Value<String?>(g.dirtySince?.toIso8601String()),
          conditionScore: Value<int>(g.conditionScore),
          ecoScore: Value<int?>(g.ecoScore),
          resaleEstimate: Value<double?>(g.resaleEstimate),
          isArchived: Value<int>(g.isArchived ? 1 : 0),
          archivedReason: Value<String?>(g.archivedReason),
          createdAt: g.createdAt.toIso8601String(),
          updatedAt: Value<String?>(g.updatedAt?.toIso8601String()),
        ));
      }
    });
  }

  Future<void> syncOutfits() async {
    final data = await SupabaseService.client
        .from('outfits').select().eq('user_id', SupabaseService.client.auth.currentUser!.id);
    await _db.batch((b) {
      b.deleteAll(_db.outfitsTable);
      for (final row in data) {
        final o = Outfit.fromJson(row);
        b.insert(_db.outfitsTable, OutfitsTableCompanion.insert(
          id: o.id,
          userId: o.userId,
          name: Value<String?>(o.name),
          garmentIds: o.garmentIds.join(','),
          createdAt: o.createdAt.toIso8601String(),
        ));
      }
    });
  }

  Future<void> syncWearLogs() async {
    final data = await SupabaseService.client
        .from('wear_log').select().eq('user_id', SupabaseService.client.auth.currentUser!.id);
    await _db.batch((b) {
      b.deleteAll(_db.wearLogsTable);
      for (final row in data) {
        final w = WearLog.fromJson(row);
        b.insert(_db.wearLogsTable, WearLogsTableCompanion.insert(
          id: w.id,
          userId: w.userId,
          garmentId: w.garmentId,
          outfitId: Value<String?>(w.outfitId),
          wornDate: w.wornDate.toIso8601String().split('T')[0],
          weatherTemp: Value<double?>(w.weatherTemp),
          weatherCond: Value<String?>(w.weatherCond),
          createdAt: w.createdAt.toIso8601String(),
        ));
      }
    });
  }

  Future<void> syncFamilyMembers() async {
    final data = await SupabaseService.client
        .from('family_members').select().eq('user_id', SupabaseService.client.auth.currentUser!.id);
    await _db.batch((b) {
      b.deleteAll(_db.familyMembersTable);
      for (final row in data) {
        final m = FamilyMember.fromJson(row);
        b.insert(_db.familyMembersTable, FamilyMembersTableCompanion.insert(
          id: m.id,
          userId: m.userId,
          name: m.name,
          relationship: m.relationship.name,
          birthDate: Value<String?>(m.birthDate?.toIso8601String().split('T')[0]),
          heightCm: Value<double?>(m.heightCm),
          weightKg: Value<double?>(m.weightKg),
          currentSize: Value<String?>(m.currentSize),
          avatarUrl: Value<String?>(m.avatarUrl),
          createdAt: m.createdAt.toIso8601String(),
        ));
      }
    });
  }

  Future<void> syncAlerts() async {
    final data = await SupabaseService.client
        .from('alerts').select().eq('user_id', SupabaseService.client.auth.currentUser!.id);
    await _db.batch((b) {
      b.deleteAll(_db.alertsTable);
      for (final row in data) {
        final a = Alert.fromJson(row);
        b.insert(_db.alertsTable, AlertsTableCompanion.insert(
          id: a.id,
          userId: a.userId,
          type: a.type.name,
          garmentId: Value<String?>(a.garmentId),
          memberId: Value<String?>(a.memberId),
          title: a.title,
          body: Value<String?>(a.body),
          isRead: Value<int>(a.isRead ? 1 : 0),
          isDismissed: Value<int>(a.isDismissed ? 1 : 0),
          createdAt: a.createdAt.toIso8601String(),
        ));
      }
    });
  }

  Future<List<Garment>> getCachedGarments() async {
    final rows = await _db.select(_db.garmentsTable).get();
    return rows.map(_rowToGarment).toList();
  }

  Garment _rowToGarment(GarmentsTableData r) {
    return Garment(
      id: r.id,
      userId: r.userId,
      memberId: r.memberId,
      name: r.name,
      category: GarmentCategory.values.byName(r.category),
      subcategory: r.subcategory,
      colorHex: r.colorHex,
      colorName: r.colorName,
      secondaryColors: r.secondaryColors?.split(',').where((s) => s.isNotEmpty).toList(),
      size: r.size,
      brand: r.brand,
      price: r.price,
      currency: r.currency,
      purchaseDate: r.purchaseDate != null ? DateTime.parse(r.purchaseDate!) : null,
      occasions: (r.occasions?.split(',').where((s) => s.isNotEmpty).map((e) => OccasionType.values.byName(e)).toList() ?? [OccasionType.casual]),
      seasons: (r.seasons?.split(',').where((s) => s.isNotEmpty).map((e) => SeasonType.values.byName(e)).toList() ?? [SeasonType.all]),
      moodTags: (r.moodTags?.split(',').where((s) => s.isNotEmpty).map((e) => MoodType.values.byName(e)).toList() ?? []),
      fabric: r.fabric,
      washInstructions: r.washInstructions,
      barcode: r.barcode,
      photoUrls: (r.photoUrls?.split(',').where((s) => s.isNotEmpty).toList() ?? []),
      imageHash: r.imageHash,
      wearCount: r.wearCount,
      lastWornDate: r.lastWornDate != null ? DateTime.parse(r.lastWornDate!) : null,
      laundryStatus: LaundryStatus.values.byName(r.laundryStatus),
      dirtySince: r.dirtySince != null ? DateTime.parse(r.dirtySince!) : null,
      conditionScore: r.conditionScore,
      ecoScore: r.ecoScore,
      resaleEstimate: r.resaleEstimate,
      isArchived: r.isArchived == 1,
      archivedReason: r.archivedReason,
      createdAt: DateTime.parse(r.createdAt),
      updatedAt: r.updatedAt != null ? DateTime.parse(r.updatedAt!) : null,
    );
  }
}
