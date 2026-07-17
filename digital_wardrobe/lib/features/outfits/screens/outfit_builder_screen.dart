import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/garment.dart';
import '../../../models/outfit.dart';
import '../../../models/enums.dart';
import '../../../engine/matching_engine.dart';
import '../../wardrobe/providers/garment_providers.dart';
import '../providers/outfit_providers.dart';

class OutfitBuilderScreen extends ConsumerStatefulWidget {
  final Garment? hero;
  const OutfitBuilderScreen({super.key, this.hero});

  @override
  ConsumerState<OutfitBuilderScreen> createState() => _OutfitBuilderScreenState();
}

class _OutfitBuilderScreenState extends ConsumerState<OutfitBuilderScreen> {
  final _engine = MatchingEngine();
  final _nameController = TextEditingController();
  Garment? _top;
  Garment? _bottom;
  Garment? _shoes;
  Garment? _dress;
  List<MatchResult> _suggestions = [];
  bool _useDress = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _generateSuggestions());
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _generateSuggestions() {
    final garments = ref.read(garmentsProvider).asData?.value ?? [];
    final results = _engine.findBestOutfits(
      allItems: garments,
      hero: widget.hero,
      maxResults: 5,
    );
    setState(() => _suggestions = results);
  }

  Future<void> _saveOutfit() async {
    final ids = _useDress
        ? [_dress!.id, _shoes!.id]
        : [_top!.id, _bottom!.id, _shoes!.id];

    final outfit = Outfit(
      id: '',
      userId: '',
      name: _nameController.text.isEmpty ? null : _nameController.text,
      garmentIds: ids,
      createdAt: DateTime.now(),
    );

    final repo = ref.read(outfitRepositoryProvider);
    await repo.create(outfit);
    ref.invalidate(outfitsProvider);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Outfit saved!')),
      );
      Navigator.pop(context);
    }
  }

  double get _currentScore {
    if (_useDress) {
      if (_dress == null || _shoes == null) return 0;
      return _engine.scoreOutfit([_dress!, _shoes!]);
    }
    if (_top == null || _bottom == null || _shoes == null) return 0;
    return _engine.scoreOutfit([_top!, _bottom!, _shoes!]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Outfit')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (_useDress)
                  _SlotCard(
                    label: 'Dress',
                    garment: _dress,
                    onTap: () => _pickItem(context, GarmentCategory.dress, (g) => setState(() => _dress = g)),
                  )
                else ...[
                  _SlotCard(
                    label: 'Top',
                    garment: _top,
                    onTap: () => _pickItem(context, GarmentCategory.top, (g) => setState(() => _top = g)),
                  ),
                  _SlotCard(
                    label: 'Bottom',
                    garment: _bottom,
                    onTap: () => _pickItem(context, GarmentCategory.bottom, (g) => setState(() => _bottom = g)),
                  ),
                ],
                _SlotCard(
                  label: 'Shoes',
                  garment: _shoes,
                  onTap: () => _pickItem(context, GarmentCategory.shoe, (g) => setState(() => _shoes = g)),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: () => setState(() {
                    _useDress = !_useDress;
                    _top = null;
                    _bottom = null;
                    _dress = null;
                  }),
                  icon: Icon(_useDress ? Icons.checkroom : Icons.checkroom_outlined),
                  label: Text(_useDress ? 'Switch to Top + Bottom' : 'Switch to Dress'),
                ),
                if (_suggestions.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text('Suggestions', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  ..._suggestions.take(3).map((r) {
                    final names = r.items.map((g) => g.name).join(', ');
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: r.score > 60 ? const Color(0xFF00B894).withValues(alpha: 0.15) : const Color(0xFFEDEAFD),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text('${r.score.toStringAsFixed(0)}%',
                              style: TextStyle(fontWeight: FontWeight.w700, color: r.score > 60 ? const Color(0xFF00B894) : const Color(0xFF6C5CE7))),
                          ),
                        ),
                        title: Text(names, maxLines: 1, overflow: TextOverflow.ellipsis),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          if (_useDress) {
                            setState(() {
                              _dress = r.items.firstWhere((g) => g.category == GarmentCategory.dress);
                              _shoes = r.items.firstWhere((g) => g.category == GarmentCategory.shoe);
                            });
                          } else {
                            setState(() {
                              _top = r.items.firstWhere((g) => g.category == GarmentCategory.top);
                              _bottom = r.items.firstWhere((g) => g.category == GarmentCategory.bottom);
                              _shoes = r.items.firstWhere((g) => g.category == GarmentCategory.shoe);
                            });
                          }
                        },
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFEEEFF3))),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      hintText: 'Outfit name (optional)',
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Match Score', style: TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
                            Text(
                              '${_currentScore.toStringAsFixed(0)}%',
                              style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.w700,
                                color: _currentScore > 60 ? const Color(0xFF00B894) : const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _currentScore > 0 ? _saveOutfit : null,
                        child: const Text('Save Outfit'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _pickItem(BuildContext context, GarmentCategory category, void Function(Garment) onPicked) {
    final garments = ref.read(garmentsProvider).asData?.value ?? [];
    final filtered = garments.where((g) =>
      g.category == category && !g.isArchived && g.laundryStatus != LaundryStatus.dirty
    ).toList();

    showModalBottomSheet(
      context: context,
      builder: (_) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Select ${category.label}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          ...filtered.map((g) => ListTile(
            leading: Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFEDEAFD),
                borderRadius: BorderRadius.circular(10),
              ),
              child: g.photoUrls.isNotEmpty
                  ? ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(g.photoUrls.first, fit: BoxFit.cover))
                  : const Icon(Icons.checkroom, color: Color(0xFF6C5CE7)),
            ),
            title: Text(g.name),
            subtitle: Text(g.colorName ?? ''),
            onTap: () {
              onPicked(g);
              Navigator.pop(context);
            },
          )),
        ],
      ),
    );
  }
}

class _SlotCard extends StatelessWidget {
  final String label;
  final Garment? garment;
  final VoidCallback onTap;

  const _SlotCard({required this.label, this.garment, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: garment?.photoUrls.isNotEmpty == true ? Colors.transparent : const Color(0xFFEDEAFD),
            borderRadius: BorderRadius.circular(12),
          ),
          child: garment?.photoUrls.isNotEmpty == true
              ? ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(garment!.photoUrls.first, fit: BoxFit.cover))
              : const Icon(Icons.checkroom, color: Color(0xFF6C5CE7)),
        ),
        title: Text(garment?.name ?? label),
        subtitle: Text(garment?.category.label ?? 'Tap to select'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
