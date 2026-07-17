import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/supabase_service.dart';
import '../../../models/family_member.dart';
import '../../../models/enums.dart';
import '../providers/family_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(familyMembersProvider);
    final user = SupabaseService.client.auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: const Color(0xFFEDEAFD),
                child: Text(
                  (user?.email?.isNotEmpty == true ? user!.email![0] : '?').toUpperCase(),
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF6C5CE7)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user?.email ?? 'User', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    const Text('Personal Account', style: TextStyle(color: Color(0xFF6B7280))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Family Members', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
              TextButton.icon(
                onPressed: () => _addMember(context, ref),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          membersAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (members) {
              if (members.isEmpty) {
                return const Card(child: ListTile(title: Text('No family members yet')));
              }
              return Column(
                children: members.map((m) => Card(
                  margin: const EdgeInsets.only(bottom: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFEDEAFD),
                      child: Text(m.name[0].toUpperCase(), style: const TextStyle(color: Color(0xFF6C5CE7), fontWeight: FontWeight.w700)),
                    ),
                    title: Text(m.name),
                    subtitle: Text('${m.relationship.label}${m.currentSize != null ? ' · Size ${m.currentSize}' : ''}'),
                    trailing: m.relationship != RelationshipType.self
                        ? IconButton(
                            icon: const Icon(Icons.delete_outline, color: Color(0xFFE17055)),
                            onPressed: () => _deleteMember(context, ref, m),
                          )
                        : null,
                  ),
                )).toList(),
              );
            },
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () async {
                await SupabaseService.client.auth.signOut();
              },
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFE17055)),
            ),
          ),
        ],
      ),
    );
  }

  void _addMember(BuildContext context, WidgetRef ref) {
    final nameCtl = TextEditingController();
    final sizeCtl = TextEditingController();
    RelationshipType rel = RelationshipType.child;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Family Member'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtl,
                decoration: const InputDecoration(labelText: 'Name', isDense: true),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<RelationshipType>(
                initialValue: rel,
                items: [RelationshipType.child, RelationshipType.partner, RelationshipType.other]
                    .map((r) => DropdownMenuItem(value: r, child: Text(r.label)))
                    .toList(),
                onChanged: (v) => setDialogState(() => rel = v!),
                decoration: const InputDecoration(labelText: 'Relationship', isDense: true),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: sizeCtl,
                decoration: const InputDecoration(labelText: 'Size (optional)', isDense: true),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () async {
                final name = nameCtl.text.trim();
                if (name.isEmpty) return;
                final repo = ref.read(familyRepositoryProvider);
                await repo.create(FamilyMember(
                  id: '',
                  userId: SupabaseService.client.auth.currentUser!.id,
                  name: name,
                  relationship: rel,
                  currentSize: sizeCtl.text.trim().isEmpty ? null : sizeCtl.text.trim(),
                  createdAt: DateTime.now(),
                ));
                ref.invalidate(familyMembersProvider);
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteMember(BuildContext context, WidgetRef ref, FamilyMember member) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove Member'),
        content: Text('Remove ${member.name} from your family?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final repo = ref.read(familyRepositoryProvider);
              await repo.delete(member.id);
              ref.invalidate(familyMembersProvider);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE17055)),
            child: const Text('Remove', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
