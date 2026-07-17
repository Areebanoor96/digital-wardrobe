import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/garment.dart';
import '../providers/garment_providers.dart';

class ItemDetailScreen extends ConsumerWidget {
  final Garment garment;

  const ItemDetailScreen({super.key, required this.garment});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(garment.name),
        actions: [
          PopupMenuButton(
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'edit', child: Text('Edit')),
              const PopupMenuItem(value: 'archive', child: Text('Archive')),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 300,
              width: double.infinity,
              color: const Color(0xFFF4F4F8),
              child: garment.photoUrls.isNotEmpty
                  ? Image.network(garment.photoUrls.first, fit: BoxFit.cover)
                  : const Center(child: Icon(Icons.image_outlined, size: 64, color: Color(0xFFD1D5DB))),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Chip(garment.category.label),
                      if (garment.size != null) _Chip(garment.size!),
                      if (garment.brand != null) _Chip(garment.brand!),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _StatCard(label: 'Worn', value: '${garment.wearCount}'),
                      const SizedBox(width: 12),
                      _StatCard(
                        label: 'Cost/Wear',
                        value: garment.price != null && garment.wearCount > 0
                            ? 'Rs. ${(garment.price! / garment.wearCount).toStringAsFixed(0)}'
                            : garment.price != null
                                ? 'Rs. ${garment.price!.toStringAsFixed(0)}'
                                : '--',
                      ),
                      const SizedBox(width: 12),
                      _StatCard(
                        label: 'Last Worn',
                        value: garment.lastWornDate != null
                            ? '${DateTime.now().difference(garment.lastWornDate!).inDays}d ago'
                            : 'Never',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final repo = ref.read(garmentRepositoryProvider);
                        await repo.logWear(garment.id);
                        ref.invalidate(garmentsProvider);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Logged as worn today!')),
                          );
                        }
                      },
                      icon: const Icon(Icons.check),
                      label: const Text('Worn Today'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (garment.fabric != null) ...[
                    const SizedBox(height: 16),
                    const Text('Fabric', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF6B7280))),
                    const SizedBox(height: 4),
                    Text(garment.fabric!, style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A2E))),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  const _Chip(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFEDEAFD),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF6C5CE7))),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
          ],
        ),
      ),
    );
  }
}
