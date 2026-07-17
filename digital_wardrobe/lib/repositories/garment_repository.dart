import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/services/supabase_service.dart';
import '../models/garment.dart';

class GarmentRepository {
  final SupabaseClient _client;

  GarmentRepository() : _client = SupabaseService.client;

  Future<List<Garment>> getAll({bool includeArchived = false}) async {
    var query = _client.from('garments').select();
    if (!includeArchived) query = query.eq('is_archived', false);
    final data = await query.order('created_at', ascending: false);
    return data.map((json) => Garment.fromJson(json)).toList();
  }

  Future<Garment> getById(String id) async {
    final data = await _client.from('garments').select().eq('id', id).single();
    return Garment.fromJson(data);
  }

  Future<Garment> create(Garment garment) async {
    final data = await _client.from('garments').insert(garment.toJson()).select().single();
    return Garment.fromJson(data);
  }

  Future<Garment> update(Garment garment) async {
    final data = await _client.from('garments').update(garment.toJson()).eq('id', garment.id).select().single();
    return Garment.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('garments').update({'is_archived': true}).eq('id', id);
  }

  Future<void> logWear(String garmentId, {String? outfitId, double? temp, String? condition}) async {
    await _client.from('wear_log').insert({
      'user_id': _client.auth.currentUser!.id,
      'garment_id': garmentId,
      'outfit_id': outfitId,
      'weather_temp': temp,
      'weather_cond': condition,
    });
  }

  Future<List<Map<String, dynamic>>> getWearLogs({int? limit, DateTime? since}) async {
    var query = _client.from('wear_log').select('id, garment_id, worn_date, created_at').eq('user_id', _client.auth.currentUser!.id);
    if (since != null) query = query.gte('worn_date', since.toIso8601String().split('T')[0]);
    final result = query.order('worn_date', ascending: false);
    return limit != null ? await result.limit(limit) : await result;
  }
}
