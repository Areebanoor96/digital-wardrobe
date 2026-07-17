import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/services/supabase_service.dart';
import '../models/family_member.dart';

class FamilyRepository {
  final SupabaseClient _client;

  FamilyRepository() : _client = SupabaseService.client;

  Future<List<FamilyMember>> getAll() async {
    final data = await _client.from('family_members').select().order('created_at');
    return data.map((json) => FamilyMember.fromJson(json)).toList();
  }

  Future<FamilyMember> create(FamilyMember member) async {
    final data = await _client.from('family_members').insert(member.toJson()).select().single();
    return FamilyMember.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('family_members').delete().eq('id', id);
  }
}
