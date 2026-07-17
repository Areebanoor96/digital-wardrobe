import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/outfit.dart';
import '../../../repositories/outfit_repository.dart';

final outfitRepositoryProvider = Provider<OutfitRepository>((ref) => OutfitRepository());

final outfitsProvider = FutureProvider<List<Outfit>>((ref) async {
  final repo = ref.watch(outfitRepositoryProvider);
  return repo.getAll();
});
