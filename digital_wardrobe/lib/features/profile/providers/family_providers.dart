import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/family_member.dart';
import '../../../repositories/family_repository.dart';

final familyRepositoryProvider = Provider<FamilyRepository>((ref) => FamilyRepository());

final familyMembersProvider = FutureProvider<List<FamilyMember>>((ref) async {
  final repo = ref.watch(familyRepositoryProvider);
  return repo.getAll();
});
