import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/analytics_providers.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analyticsAsync = ref.watch(analyticsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: analyticsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                _StatCard(label: 'Total Items', value: '${data.totalGarments}', color: const Color(0xFF6C5CE7)),
                const SizedBox(width: 12),
                _StatCard(label: 'Total Wears', value: '${data.totalWears}', color: const Color(0xFF00B894)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatCard(label: 'This Month', value: '${data.thisMonthWears}', color: const Color(0xFFFDAA4F)),
                const SizedBox(width: 12),
                _StatCard(
                  label: 'Most Worn',
                  value: data.mostWorn != null ? '${data.mostWornCount}x' : '-',
                  subtitle: data.mostWorn?.name,
                  color: const Color(0xFFE17055),
                ),
              ],
            ),
            if (data.categoryCount.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Text('Categories', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...data.categoryCount.entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    SizedBox(width: 100, child: Text(e.key, style: const TextStyle(color: Color(0xFF6B7280)))),
                    Expanded(child: LinearProgressIndicator(value: e.value / data.totalGarments)),
                    const SizedBox(width: 8),
                    Text('${e.value}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              )),
            ],
            if (data.cpwList.any((e) => e.costPerWear != null)) ...[
              const SizedBox(height: 24),
              const Text('Cost Per Wear', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...data.cpwList.where((e) => e.costPerWear != null).map((e) => Card(
                margin: const EdgeInsets.only(bottom: 6),
                child: ListTile(
                  title: Text(e.garment.name),
                  subtitle: Text('${e.wears} wears'),
                  trailing: Text('\$${e.costPerWear!.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
              )),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String? subtitle;
  final Color color;
  const _StatCard({required this.label, required this.value, this.subtitle, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: color)),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(subtitle!, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)), maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ],
        ),
      ),
    );
  }
}
