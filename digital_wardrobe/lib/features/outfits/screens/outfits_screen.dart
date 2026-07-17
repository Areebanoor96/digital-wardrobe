import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/outfit.dart';
import '../providers/outfit_providers.dart';
import '../providers/ootd_provider.dart';
import 'outfit_builder_screen.dart';

class OutfitsScreen extends ConsumerWidget {
  const OutfitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final outfitsAsync = ref.watch(outfitsProvider);
    final ootdAsync = ref.watch(ootdProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Outfits')),
      body: outfitsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (outfits) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ootdAsync.when(
                loading: () => const Card(child: ListTile(leading: CircularProgressIndicator(strokeWidth: 2), title: Text('Finding your OOTD...'))),
                error: (_, _) => const SizedBox.shrink(),
                data: (ootd) {
                  if (ootd == null) return const SizedBox.shrink();
                  final names = ootd.items.map((g) => g.name).join(', ');
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    color: const Color(0xFFEDEAFD),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 48, height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.wb_sunny, color: Color(0xFF6C5CE7)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Today's Pick", style: TextStyle(fontWeight: FontWeight.w600)),
                                Text(names, style: const TextStyle(color: Color(0xFF6B7280)), maxLines: 1, overflow: TextOverflow.ellipsis),
                                if (ootd.temp != null) Text('${ootd.temp!.toStringAsFixed(0)}°C · ${ootd.condition ?? ''}', style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: ootd.score > 60 ? const Color(0xFF00B894) : const Color(0xFF6C5CE7),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text('${ootd.score.toStringAsFixed(0)}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              if (outfits.isNotEmpty) ...[
                const Padding(padding: EdgeInsets.only(bottom: 8), child: Text('Saved Outfits', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600))),
                ...outfits.map((o) => _OutfitCard(outfit: o)),
              ] else ...[
                const SizedBox(height: 48),
                const Center(
                  child: Column(
                    children: [
                      Icon(Icons.checkroom, size: 64, color: Color(0xFFC7C4D9)),
                      SizedBox(height: 16),
                      Text('No outfits yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                      SizedBox(height: 8),
                      Text('Tap + to create your first outfit', style: TextStyle(color: Color(0xFF6B7280))),
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const OutfitBuilderScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _OutfitCard extends StatelessWidget {
  final Outfit outfit;
  const _OutfitCard({required this.outfit});

  @override
  Widget build(BuildContext context) {
    final name = outfit.name ?? 'Outfit #${outfit.id.length > 6 ? outfit.id.substring(0, 6) : outfit.id}';
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFEDEAFD),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.checkroom, color: Color(0xFF6C5CE7)),
        ),
        title: Text(name),
        subtitle: Text('${outfit.garmentIds.length} items'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
