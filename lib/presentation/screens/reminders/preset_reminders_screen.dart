import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/preset_reminders.dart';
import '../../../domain/entities/reminder.dart';
import '../../../presentation/providers/auth_providers.dart';
import '../../../presentation/providers/reminder_providers.dart';
import '../../../services/preset_reminder_service.dart';

class PresetRemindersScreen extends ConsumerStatefulWidget {
  const PresetRemindersScreen({super.key});

  @override
  ConsumerState<PresetRemindersScreen> createState() => _PresetRemindersScreenState();
}

class _PresetRemindersScreenState extends ConsumerState<PresetRemindersScreen> {
  final Set<String> _selectedPresets = {};
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(currentUserStreamProvider);
    final userId = userAsync.value?.id;
    final categories = PresetReminders.getCategories();

    if (userId == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preset Reminders'),
        actions: [
          if (_selectedPresets.isNotEmpty)
            TextButton(
              onPressed: _isLoading ? null : () => _addSelectedPresets(context, userId),
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text('Add ${_selectedPresets.length}'),
            ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, categoryIndex) {
          final category = categories[categoryIndex];
          final presets = PresetReminders.getByCategory(category);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  category,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...presets.map((preset) => _buildPresetCard(preset)),
              if (categoryIndex < categories.length - 1)
                const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPresetCard(PresetReminder preset) {
    final isSelected = _selectedPresets.contains(preset.title);
    final timeString = '${preset.hour.toString().padLeft(2, '0')}:${preset.minute.toString().padLeft(2, '0')}';
    final repeatText = _getRepeatText(preset.repeatType);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: CheckboxListTile(
        value: isSelected,
        onChanged: (value) {
          setState(() {
            if (value == true) {
              _selectedPresets.add(preset.title);
            } else {
              _selectedPresets.remove(preset.title);
            }
          });
        },
        title: Row(
          children: [
            Icon(preset.icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    preset.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (preset.description != null)
                    Text(
                      preset.description!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(left: 40, top: 4),
          child: Row(
            children: [
              Icon(Icons.access_time, size: 16, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6)),
              const SizedBox(width: 4),
              Text(
                '$timeString • $repeatText',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getRepeatText(RepeatType repeatType) {
    switch (repeatType) {
      case RepeatType.daily:
        return 'Daily';
      case RepeatType.weekly:
        return 'Weekly';
      case RepeatType.monthly:
        return 'Monthly';
      case RepeatType.yearly:
        return 'Yearly';
      case RepeatType.none:
        return 'Once';
    }
  }

  Future<void> _addSelectedPresets(BuildContext context, String userId) async {
    setState(() {
      _isLoading = true;
    });

    final repository = ref.read(reminderRepositoryProvider);
    final service = PresetReminderService(repository);
    
    final selectedPresets = PresetReminders.all
        .where((preset) => _selectedPresets.contains(preset.title))
        .toList();

    final result = await service.createMultipleFromPresets(
      userId: userId,
      presets: selectedPresets,
    );

    setState(() {
      _isLoading = false;
      _selectedPresets.clear();
    });

    if (!mounted) return;

    if (result.failureCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully added ${result.successCount} reminder(s)'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Added ${result.successCount} reminder(s). ${result.failureCount} failed.',
          ),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }
}

