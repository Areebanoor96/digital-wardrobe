import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/services/supabase_service.dart';
import '../models/outfit.dart';

class OutfitRepository {
  final SupabaseClient _client;

  OutfitRepository() : _client = SupabaseService.client;

  Future<List<Outfit>> getAll() async {
    final data = await _client.from('outfits').select().order('created_at', ascending: false);
    return data.map((json) => Outfit.fromJson(json)).toList();
  }

  Future<Outfit> getById(String id) async {
    final data = await _client.from('outfits').select().eq('id', id).single();
    return Outfit.fromJson(data);
  }

  Future<Outfit> create(Outfit outfit) async {
    final data = await _client.from('outfits').insert(outfit.toJson()).select().single();
    return Outfit.fromJson(data);
  }

  Future<Outfit> update(Outfit outfit) async {
    final data = await _client.from('outfits').update(outfit.toJson()).eq('id', outfit.id).select().single();
    return Outfit.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('outfits').delete().eq('id', id);
  }
}
