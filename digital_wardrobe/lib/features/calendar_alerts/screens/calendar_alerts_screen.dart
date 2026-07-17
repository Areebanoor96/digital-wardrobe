import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/alert.dart';
import '../../../models/enums.dart';
import '../providers/alerts_providers.dart';

IconData _alertIcon(AlertType type) {
  switch (type) {
    case AlertType.unused: return Icons.inventory_2_outlined;
    case AlertType.growth: return Icons.trending_up;
    case AlertType.laundry: return Icons.local_laundry_service_outlined;
    case AlertType.lendReturn: return Icons.swap_horiz;
    case AlertType.handMeDown: return Icons.child_care_outlined;
    case AlertType.expiry: return Icons.schedule;
    case AlertType.sale: return Icons.local_offer_outlined;
    case AlertType.ootd: return Icons.wb_sunny_outlined;
  }
}

class CalendarAlertsScreen extends ConsumerWidget {
  const CalendarAlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alertsAsync = ref.watch(activeAlertsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: alertsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (alerts) {
          if (alerts.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_none, size: 64, color: Color(0xFFC7C4D9)),
                  SizedBox(height: 16),
                  Text('All clear!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  SizedBox(height: 8),
                  Text('No alerts right now', style: TextStyle(color: Color(0xFF6B7280))),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: alerts.length,
            itemBuilder: (_, i) => _AlertCard(
              alert: alerts[i],
              onTap: () {
                ref.read(alertRepositoryProvider).markRead(alerts[i].id);
                ref.invalidate(activeAlertsProvider);
              },
              onDismiss: () {
                ref.read(alertRepositoryProvider).dismiss(alerts[i].id);
                ref.invalidate(activeAlertsProvider);
              },
            ),
          );
        },
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final Alert alert;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  const _AlertCard({required this.alert, required this.onTap, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(alert.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismiss(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: const Color(0xFFE17055),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: alert.isRead ? const Color(0xFFF3F4F6) : const Color(0xFFEDEAFD),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _alertIcon(alert.type),
              color: alert.isRead ? const Color(0xFF9CA3AF) : const Color(0xFF6C5CE7),
              size: 22,
            ),
          ),
          title: Text(alert.title, style: TextStyle(fontWeight: alert.isRead ? FontWeight.normal : FontWeight.w600)),
          subtitle: alert.body != null ? Text(alert.body!, maxLines: 2, overflow: TextOverflow.ellipsis) : null,
          trailing: alert.isRead ? null : Container(
            width: 8, height: 8,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF6C5CE7)),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
