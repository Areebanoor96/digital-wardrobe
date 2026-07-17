import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/alert.dart';
import '../../../repositories/alert_repository.dart';

final alertRepositoryProvider = Provider<AlertRepository>((ref) => AlertRepository());

final activeAlertsProvider = FutureProvider<List<Alert>>((ref) async {
  final repo = ref.watch(alertRepositoryProvider);
  return repo.getActive();
});
