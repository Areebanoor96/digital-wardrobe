import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/garment.dart';
import '../../../repositories/garment_repository.dart';
import '../../../core/database/database_provider.dart';
import '../../../services/sync_service.dart';

final garmentRepositoryProvider = Provider<GarmentRepository>((ref) => GarmentRepository());

final syncServiceProvider = Provider<SyncService>((ref) {
  final db = ref.watch(databaseProvider);
  return SyncService(db);
});

final garmentsProvider = FutureProvider<List<Garment>>((ref) async {
  final repo = ref.watch(garmentRepositoryProvider);
  final syncService = ref.watch(syncServiceProvider);

  try {
    final garments = await repo.getAll();
    await syncService.syncGarments();
    return garments;
  } catch (_) {
    return syncService.getCachedGarments();
  }
});
