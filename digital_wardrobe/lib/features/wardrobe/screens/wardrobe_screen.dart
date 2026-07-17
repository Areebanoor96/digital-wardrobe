import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/garment_providers.dart';
import '../../../shared/widgets/garment_card.dart';
import 'add_garment_screen.dart';
import 'item_detail_screen.dart';

class WardrobeScreen extends ConsumerWidget {
  const WardrobeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final garmentsAsync = ref.watch(garmentsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wardrobe'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: SearchBar(
              hintText: 'Search your closet...',
              leading: const Icon(Icons.search),
              trailing: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.tune)),
              ],
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              children: [
                _CategoryChip(label: 'All', selected: true, onTap: () {}),
                _CategoryChip(label: 'Tops', selected: false, onTap: () {}),
                _CategoryChip(label: 'Bottoms', selected: false, onTap: () {}),
                _CategoryChip(label: 'Dresses', selected: false, onTap: () {}),
                _CategoryChip(label: 'Shoes', selected: false, onTap: () {}),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: garmentsAsync.when(
              data: (garments) {
                if (garments.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 100, height: 100,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEDEAFD),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(Icons.checkroom, size: 48, color: Color(0xFF6C5CE7)),
                        ),
                        const SizedBox(height: 24),
                        const Text('Your wardrobe is empty',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
                        const SizedBox(height: 8),
                        const Text('Tap + to add your first item',
                          style: TextStyle(fontSize: 15, color: Color(0xFF6B7280))),
                      ],
                    ),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    itemCount: garments.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (_, i) => GarmentCard(
                      garment: garments[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ItemDetailScreen(garment: garments[i])),
                      ),
                    ),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddGarmentScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFEDEAFD) : const Color(0xFFEEEFF3),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: selected ? const Color(0xFF6C5CE7) : const Color(0xFF6B7280),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
