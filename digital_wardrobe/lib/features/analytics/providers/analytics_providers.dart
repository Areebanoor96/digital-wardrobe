import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/garment.dart';
import '../../wardrobe/providers/garment_providers.dart';

class AnalyticsData {
  final int totalGarments;
  final int totalWears;
  final int thisMonthWears;
  final Garment? mostWorn;
  final int mostWornCount;
  final List<CPWEntry> cpwList;
  final Map<String, int> categoryCount;

  AnalyticsData({
    required this.totalGarments,
    required this.totalWears,
    required this.thisMonthWears,
    this.mostWorn,
    required this.mostWornCount,
    required this.cpwList,
    required this.categoryCount,
  });
}

class CPWEntry {
  final Garment garment;
  final int wears;
  final double? costPerWear;
  CPWEntry({required this.garment, required this.wears, this.costPerWear});
}

final analyticsProvider = FutureProvider<AnalyticsData>((ref) async {
  final repo = ref.watch(garmentRepositoryProvider);
  final garments = ref.watch(garmentsProvider).asData?.value ?? [];

  final now = DateTime.now();
  final monthStart = DateTime(now.year, now.month, 1);

  final allLogs = await repo.getWearLogs();
  final monthLogs = allLogs.where((l) {
    final d = DateTime.parse(l['worn_date'] as String);
    return d.isAfter(monthStart.subtract(const Duration(days: 1)));
  }).toList();

  final totalWears = allLogs.length;
  final thisMonthWears = monthLogs.length;

  final wearCounts = <String, int>{};
  for (final l in allLogs) {
    final gid = l['garment_id'] as String;
    wearCounts[gid] = (wearCounts[gid] ?? 0) + 1;
  }

  MapEntry<String, int>? top;
  for (final e in wearCounts.entries) {
    if (top == null || e.value > top.value) top = e;
  }

  final topEntry = top;
  Garment? mostWorn;
  int mostWornCount = 0;
  if (topEntry != null) {
    mostWorn = garments.where((g) => g.id == topEntry.key).firstOrNull;
    mostWornCount = topEntry.value;
  }

  final cpwList = <CPWEntry>[];
  for (final g in garments) {
    final wears = wearCounts[g.id] ?? 0;
    double? cpw;
    if (g.price != null && g.price! > 0 && wears > 0) {
      cpw = g.price! / wears;
    }
    cpwList.add(CPWEntry(garment: g, wears: wears, costPerWear: cpw));
  }
  cpwList.sort((a, b) {
    if (a.costPerWear == null && b.costPerWear == null) return 0;
    if (a.costPerWear == null) return 1;
    if (b.costPerWear == null) return -1;
    return a.costPerWear!.compareTo(b.costPerWear!);
  });

  final categoryCount = <String, int>{};
  for (final g in garments) {
    final cat = g.category.label;
    categoryCount[cat] = (categoryCount[cat] ?? 0) + 1;
  }

  return AnalyticsData(
    totalGarments: garments.length,
    totalWears: totalWears,
    thisMonthWears: thisMonthWears,
    mostWorn: mostWorn,
    mostWornCount: mostWornCount,
    cpwList: cpwList,
    categoryCount: categoryCount,
  );
});
