import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../models/enums.dart';

class AddGarmentScreen extends StatefulWidget {
  const AddGarmentScreen({super.key});

  @override
  State<AddGarmentScreen> createState() => _AddGarmentScreenState();
}

class _AddGarmentScreenState extends State<AddGarmentScreen> {
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();
  final _priceController = TextEditingController();
  final _sizeController = TextEditingController();

  GarmentCategory? _category;
  final List<OccasionType> _occasions = [];
  final List<SeasonType> _seasons = [];
  final List<MoodType> _moods = [];
  String? _colorHex;

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _priceController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    await picker.pickImage(source: ImageSource.camera);
    // TODO: compress + upload via ImageService
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Item')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F4F8),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFEEEFF3)),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.camera_alt, size: 40, color: Color(0xFF6B7280)),
                    SizedBox(height: 8),
                    Text('Add Photo', style: TextStyle(color: Color(0xFF6B7280))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Basics', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Name *')),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: GarmentCategory.values.map((cat) {
                final selected = _category == cat;
                return GestureDetector(
                  onTap: () => setState(() => _category = cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFF6C5CE7) : const Color(0xFFEDEAFD),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(cat.label, style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500,
                      color: selected ? Colors.white : const Color(0xFF6C5CE7),
                    )),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: TextField(controller: _sizeController, decoration: const InputDecoration(labelText: 'Size'))),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => _showColorPicker(),
                  child: Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      color: _colorHex != null
                          ? Color(int.parse('0xFF${_colorHex!.replaceFirst('#', '')}'))
                          : const Color(0xFFF4F4F8),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFEEEFF3)),
                    ),
                    child: _colorHex == null ? const Icon(Icons.palette, color: Color(0xFF6B7280)) : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Purchase', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            TextField(controller: _brandController, decoration: const InputDecoration(labelText: 'Brand')),
            const SizedBox(height: 12),
            TextField(controller: _priceController, decoration: const InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number),
            const SizedBox(height: 24),
            const Text('Style', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            const Text('Occasions', style: TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: OccasionType.values.map((occ) {
                final selected = _occasions.contains(occ);
                return GestureDetector(
                  onTap: () => setState(() => selected ? _occasions.remove(occ) : _occasions.add(occ)),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFF6C5CE7) : const Color(0xFFEDEAFD),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(occ.label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? Colors.white : const Color(0xFF6C5CE7))),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            const Text('Seasons', style: TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: SeasonType.values.map((s) {
                final selected = _seasons.contains(s);
                return GestureDetector(
                  onTap: () => setState(() => selected ? _seasons.remove(s) : _seasons.add(s)),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFF6C5CE7) : const Color(0xFFEDEAFD),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(s.label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? Colors.white : const Color(0xFF6C5CE7))),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            const Text('Moods', style: TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: MoodType.values.map((m) {
                final selected = _moods.contains(m);
                return GestureDetector(
                  onTap: () => setState(() => selected ? _moods.remove(m) : _moods.add(m)),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFF6C5CE7) : const Color(0xFFEDEAFD),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(m.label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? Colors.white : const Color(0xFF6C5CE7))),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Save Item'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showColorPicker() {
    final colors = ['#E74C3C', '#E67E22', '#F1C40F', '#2ECC71', '#1ABC9C', '#3498DB', '#9B59B6', '#34495E', '#000000', '#FFFFFF'];
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Pick a color', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12, runSpacing: 12,
              children: colors.map((hex) {
                final color = Color(int.parse('0xFF${hex.replaceFirst('#', '')}'));
                return GestureDetector(
                  onTap: () {
                    setState(() => _colorHex = hex);
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFEEEFF3)),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
