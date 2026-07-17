import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../core/services/supabase_service.dart';
import '../../auth/providers/auth_controller.dart';
import '../data/setup_repository.dart';

final mockSetupCompletedProvider = StateProvider<bool>((ref) => false);

final setupRepositoryProvider = Provider<SetupRepository>((ref) {
  return SetupRepository(SupabaseService.client);
});

final setupCompleteProvider = FutureProvider<bool>((ref) async {
  final session = await ref.watch(authSessionProvider.future);
  if (session == null) return false;

  if (!SupabaseService.isConfigured) {
    return ref.watch(mockSetupCompletedProvider);
  }

  return ref.watch(setupRepositoryProvider).isComplete(session.user.id);
});

final setupControllerProvider = AsyncNotifierProvider<SetupController, void>(
  SetupController.new,
);

class SetupController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> complete({
    required String city,
    required List<FamilyMemberDraft> familyMembers,
    required Map<String, bool> notificationPreferences,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final session = await ref.read(authSessionProvider.future);
      if (session == null) {
        throw StateError('Please sign in before completing setup.');
      }

      if (SupabaseService.isConfigured) {
        await ref.read(setupRepositoryProvider).save(
              userId: session.user.id,
              city: city,
              familyMembers: familyMembers,
              notificationPreferences: notificationPreferences,
            );
      } else {
        ref.read(mockSetupCompletedProvider.notifier).state = true;
      }

      ref.invalidate(setupCompleteProvider);
    });
  }
}
