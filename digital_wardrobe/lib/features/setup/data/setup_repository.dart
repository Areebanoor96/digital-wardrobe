import 'package:supabase_flutter/supabase_flutter.dart';

class FamilyMemberDraft {
  const FamilyMemberDraft({required this.name, required this.relationship});

  final String name;
  final String relationship;
}

class SetupRepository {
  SetupRepository(this._client);

  final SupabaseClient _client;

  Future<bool> isComplete(String userId) async {
    final profile = await _client
        .from('profiles')
        .select('setup_completed')
        .eq('id', userId)
        .maybeSingle();

    return profile?['setup_completed'] == true;
  }

  Future<void> save({
    required String userId,
    required String city,
    required List<FamilyMemberDraft> familyMembers,
    required Map<String, bool> notificationPreferences,
  }) async {
    await _client.from('profiles').update({
      'location_city': city.trim().isEmpty ? null : city.trim(),
      'notif_prefs': notificationPreferences,
      'setup_completed': true,
    }).eq('id', userId);

    if (familyMembers.isNotEmpty) {
      await _client.from('family_members').insert([
        for (final member in familyMembers)
          {
            'user_id': userId,
            'name': member.name,
            'relationship': member.relationship,
          },
      ]);
    }
  }
}
