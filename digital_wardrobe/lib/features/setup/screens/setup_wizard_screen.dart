import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/setup_repository.dart';
import '../providers/setup_controller.dart';

class SetupWizardScreen extends ConsumerStatefulWidget {
  const SetupWizardScreen({super.key});

  @override
  ConsumerState<SetupWizardScreen> createState() => _SetupWizardScreenState();
}

class _SetupWizardScreenState extends ConsumerState<SetupWizardScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  // Step 1: City Text Controller
  final _cityController = TextEditingController();

  // Step 2: Family Setup Variables
  final List<Map<String, String>> _familyMembers = [];
  final _memberNameController = TextEditingController();
  String _selectedRelation = 'child';

  // Step 3: Alerts/Notification Prefs[cite: 3]
  bool _notifUnused = true;
  bool _notifGrowth = true;
  bool _notifLaundry = true;

  @override
  void dispose() {
    _pageController.dispose();
    _cityController.dispose();
    _memberNameController.dispose();
    super.dispose();
  }

  Future<void> _moveToNextStep() async {
    if (_currentStep < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      await ref.read(setupControllerProvider.notifier).complete(
            city: _cityController.text,
            familyMembers: [
              for (final member in _familyMembers)
                FamilyMemberDraft(
                  name: member['name']!,
                  relationship: member['relation']!,
                ),
            ],
            notificationPreferences: {
              'unused': _notifUnused,
              'growth': _notifGrowth,
              'laundry': _notifLaundry,
              'lend': true,
              'ootd': true,
              'sale': true,
            },
          );
      if (!mounted) return;

      final setupState = ref.read(setupControllerProvider);
      if (setupState.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(setupState.error.toString())),
        );
        return;
      }
      context.go('/wardrobe');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Clean airy background tone[cite: 5]
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            _buildHeaderProgressIndicator(),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (index) => setState(() => _currentStep = index),
                children: [
                  _buildCityStep(),
                  _buildFamilyStep(),
                  _buildNotificationStep(),
                ],
              ),
            ),
            _buildBottomActionBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Setup Profile',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF6C5CE7), // Elegant theme accent primary color[cite: 5]
                ),
              ),
              Text('Step ${_currentStep + 1} of 3', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (_currentStep + 1) / 3,
            backgroundColor: const Color(0xFFEDEAFD),
            color: const Color(0xFF6C5CE7),
            borderRadius: BorderRadius.circular(999),
          ),
        ],
      ),
    );
  }

  // SLIDE 1: Location Settings[cite: 1, 4]
  Widget _buildCityStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Where is your closet located?', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('We use your city location to grab daily weather data details and match your outfit forecasts[cite: 1, 4].', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 32),
          TextFormField(
            controller: _cityController,
            decoration: const InputDecoration(
              labelText: 'Enter City Name',
              prefixIcon: Icon(Icons.location_city_outlined),
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => setState(() => _cityController.text = 'Wah, Punjab'),
            icon: const Icon(Icons.gps_fixed),
            label: const Text('Auto-detect location'),
            style: ElevatedButton.styleFrom(elevation: 0, backgroundColor: const Color(0xFFEDEAFD), foregroundColor: const Color(0xFF6C5CE7)),
          ),
        ],
      ),
    );
  }

  // SLIDE 2: Family Members Config[cite: 1, 4]
  Widget _buildFamilyStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your Family Framework', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Add profile members to easily keep track of household laundry cycles and growth alerts[cite: 4].', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _memberNameController,
                  decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: _selectedRelation,
                items: const [
                  DropdownMenuItem(value: 'child', child: Text('Child')),
                  DropdownMenuItem(value: 'partner', child: Text('Partner')),
                  DropdownMenuItem(value: 'other', child: Text('Other')),
                ],
                onChanged: (val) => setState(() => _selectedRelation = val ?? 'child'),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle, color: Color(0xFF6C5CE7)),
                onPressed: () {
                  if (_memberNameController.text.trim().isNotEmpty) {
                    setState(() {
                      _familyMembers.add({
                        'name': _memberNameController.text.trim(),
                        'relation': _selectedRelation,
                      });
                      _memberNameController.clear();
                    });
                  }
                },
              )
            ],
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _familyMembers.length,
            itemBuilder: (context, index) {
              final member = _familyMembers[index];
              return Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFFEEEFF3)), borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(member['name'] ?? ''),
                  subtitle: Text('Relationship: ${member['relation']}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => setState(() => _familyMembers.removeAt(index)),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // SLIDE 3: System Alert Customization[cite: 1, 4]
  Widget _buildNotificationStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tailor Alert Feeds', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Choose what automatic background checks send alerts onto your dashboard activity panel[cite: 2, 4].', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 24),
          SwitchListTile(
            title: const Text('Unused Wardrobe Alerts'),
            subtitle: const Text('Alert me if items sit completely un-worn for 6+ months[cite: 4].'),
            value: _notifUnused,
            onChanged: (val) => setState(() => _notifUnused = val),
          ),
          SwitchListTile(
            title: const Text('Kids Growth Predictions'),
            subtitle: const Text('Notify if sizing parameters indicate a child is outgrowing their items[cite: 4].'),
            value: _notifGrowth,
            onChanged: (val) => setState(() => _notifGrowth = val),
          ),
          SwitchListTile(
            title: const Text('Laundry Cycle Reminders'),
            subtitle: const Text('Ping status when items spend too long inside the dirty hamper basket[cite: 2, 4].'),
            value: _notifLaundry,
            onChanged: (val) => setState(() => _notifLaundry = val),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionBar() {
    final isSaving = ref.watch(setupControllerProvider).isLoading;
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: isSaving ? null : _moveToNextStep,
            child: const Text('Skip Item', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: isSaving ? null : _moveToNextStep,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C5CE7),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: isSaving && _currentStep == 2
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(_currentStep == 2 ? 'Finish Setup' : 'Continue'),
          ),
        ],
      ),
    );
  }
}
