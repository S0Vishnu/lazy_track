import 'package:equatable/equatable.dart';
import 'transaction.dart';

/// Category entity
class Category extends Equatable {
  final String id;
  final String userId;
  final String name;
  final TransactionType type;
  final String? icon; // Emoji or icon identifier
  final String? color; // Hex color code
  final bool isDefault;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Category({
    required this.id,
    required this.userId,
    required this.name,
    required this.type,
    this.icon,
    this.color,
    this.isDefault = false,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        name,
        type,
        icon,
        color,
        isDefault,
        isActive,
        createdAt,
        updatedAt,
      ];
}

