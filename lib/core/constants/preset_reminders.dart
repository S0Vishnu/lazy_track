import 'package:flutter/material.dart';
import '../../domain/entities/reminder.dart';

/// Preset reminder template
class PresetReminder {
  final String title;
  final String? description;
  final int hour;
  final int minute;
  final RepeatType repeatType;
  final IconData icon;
  final String category;

  const PresetReminder({
    required this.title,
    this.description,
    required this.hour,
    required this.minute,
    required this.repeatType,
    required this.icon,
    required this.category,
  });
}

/// Preset reminders available for users
class PresetReminders {
  static const List<PresetReminder> all = [
    // Morning routines
    PresetReminder(
      title: 'Wake Up',
      description: 'Time to start your day',
      hour: 7,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.wb_sunny,
      category: 'Morning',
    ),
    PresetReminder(
      title: 'Morning Exercise',
      description: 'Start your day with exercise',
      hour: 7,
      minute: 30,
      repeatType: RepeatType.daily,
      icon: Icons.fitness_center,
      category: 'Morning',
    ),
    PresetReminder(
      title: 'Breakfast',
      description: 'Time for breakfast',
      hour: 8,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.breakfast_dining,
      category: 'Meals',
    ),

    // Meals
    PresetReminder(
      title: 'Lunch',
      description: 'Time for lunch',
      hour: 12,
      minute: 30,
      repeatType: RepeatType.daily,
      icon: Icons.lunch_dining,
      category: 'Meals',
    ),
    PresetReminder(
      title: 'Dinner',
      description: 'Time for dinner',
      hour: 19,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.dinner_dining,
      category: 'Meals',
    ),
    PresetReminder(
      title: 'Snack Time',
      description: 'Time for a healthy snack',
      hour: 15,
      minute: 30,
      repeatType: RepeatType.daily,
      icon: Icons.cookie,
      category: 'Meals',
    ),

    // Health & Wellness
    PresetReminder(
      title: 'Take Medication',
      description: 'Don\'t forget your medication',
      hour: 9,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.medication,
      category: 'Health',
    ),
    PresetReminder(
      title: 'Drink Water',
      description: 'Stay hydrated',
      hour: 10,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.water_drop,
      category: 'Health',
    ),
    PresetReminder(
      title: 'Bedtime',
      description: 'Time to sleep',
      hour: 22,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.bedtime,
      category: 'Evening',
    ),

    // Work & Study
    PresetReminder(
      title: 'Work/Study Session',
      description: 'Focus time',
      hour: 9,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.work,
      category: 'Work',
    ),
    PresetReminder(
      title: 'Take a Break',
      description: 'Rest your mind',
      hour: 14,
      minute: 0,
      repeatType: RepeatType.daily,
      icon: Icons.coffee,
      category: 'Work',
    ),
  ];

  /// Get preset reminders by category
  static List<PresetReminder> getByCategory(String category) {
    return all.where((preset) => preset.category == category).toList();
  }

  /// Get all unique categories
  static List<String> getCategories() {
    return all.map((preset) => preset.category).toSet().toList()..sort();
  }

  /// Get default preset reminders (most common ones)
  static List<PresetReminder> getDefault() {
    return [
      all.firstWhere((p) => p.title == 'Wake Up'),
      all.firstWhere((p) => p.title == 'Breakfast'),
      all.firstWhere((p) => p.title == 'Lunch'),
      all.firstWhere((p) => p.title == 'Dinner'),
      all.firstWhere((p) => p.title == 'Bedtime'),
    ];
  }
}

