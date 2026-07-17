import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/services/supabase_service.dart';
import '../models/alert.dart';

class AlertRepository {
  final SupabaseClient _client;
  AlertRepository() : _client = SupabaseService.client;

  Future<List<Alert>> getActive() async {
    final data = await _client
        .from('alerts')
        .select()
        .eq('user_id', _client.auth.currentUser!.id)
        .eq('is_dismissed', false)
        .order('created_at', ascending: false);
    return data.map((json) => Alert.fromJson(json)).toList();
  }

  Future<void> markRead(String id) async {
    await _client.from('alerts').update({'is_read': true}).eq('id', id);
  }

  Future<void> dismiss(String id) async {
    await _client.from('alerts').update({'is_dismissed': true}).eq('id', id);
  }
}
