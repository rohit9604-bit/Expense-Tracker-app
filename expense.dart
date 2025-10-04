import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

final formatter = DateFormat.yMd();
final timeFormatter = DateFormat.jm();
final monthFormatter = DateFormat.MMM();
final dayFormatter = DateFormat.d();
final yearFormatter = DateFormat.y();

const uuid = Uuid();

enum Category { food, travel, leisure, work }

// Enhanced category icons with more modern alternatives
const categoryIcons = {
  Category.food: Icons.restaurant,
  Category.travel: Icons.flight_takeoff,
  Category.leisure: Icons.local_movies,
  Category.work: Icons.work_outline,
};

// Category display names for better UX
const categoryDisplayNames = {
  Category.food: 'Food & Dining',
  Category.travel: 'Travel & Transport',
  Category.leisure: 'Entertainment',
  Category.work: 'Work & Business',
};

// Category colors for consistent theming
const categoryColors = {
  Category.food: Colors.orange,
  Category.travel: Colors.blue,
  Category.leisure: Colors.green,
  Category.work: Colors.purple,
};

// Category light colors for backgrounds
const categoryLightColors = {
  Category.food: Color(0xFFFFF3E0),
  Category.travel: Color(0xFFE3F2FD),
  Category.leisure: Color(0xFFE8F5E8),
  Category.work: Color(0xFFF3E5F5),
};

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.description,
  }) : id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;
  final String? description;

  // Enhanced date formatting methods
  String get formattedDate {
    return formatter.format(date);
  }

  String get formattedTime {
    return timeFormatter.format(date);
  }

  String get monthName {
    return monthFormatter.format(date);
  }

  String get dayNumber {
    return dayFormatter.format(date);
  }

  String get year {
    return yearFormatter.format(date);
  }

  // Relative date formatting for better UX
  String get relativeDate {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return weeks == 1 ? '1 week ago' : '$weeks weeks ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return months == 1 ? '1 month ago' : '$months months ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return years == 1 ? '1 year ago' : '$years years ago';
    }
  }

  // Category helper methods
  String get categoryDisplayName {
    return categoryDisplayNames[category] ?? category.name;
  }

  Color get categoryColor {
    switch (category) {
      case Category.food:
        return Colors.orange.shade600;
      case Category.travel:
        return Colors.blue.shade600;
      case Category.leisure:
        return Colors.green.shade600;
      case Category.work:
        return Colors.purple.shade600;
    }
  }

  Color get categoryLightColor {
    switch (category) {
      case Category.food:
        return Colors.orange.shade50;
      case Category.travel:
        return Colors.blue.shade50;
      case Category.leisure:
        return Colors.green.shade50;
      case Category.work:
        return Colors.purple.shade50;
    }
  }

  IconData get categoryIcon {
    return categoryIcons[category] ?? Icons.category;
  }

  // Utility methods for expense analysis
  bool get isToday {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  bool get isThisWeek {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    return date.isAfter(weekStart.subtract(const Duration(days: 1)));
  }

  bool get isThisMonth {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }

  bool get isThisYear {
    final now = DateTime.now();
    return date.year == now.year;
  }

  // Expense amount formatting
  String get formattedAmount {
    return '\$${amount.toStringAsFixed(2)}';
  }

  String get shortFormattedAmount {
    if (amount >= 1000000) {
      return '\$${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '\$${(amount / 1000).toStringAsFixed(1)}K';
    } else {
      return formattedAmount;
    }
  }

  // Create a copy of the expense with modified fields
  Expense copyWith({
    String? title,
    double? amount,
    DateTime? date,
    Category? category,
    String? description,
  }) {
    return Expense(
      title: title ?? this.title,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      description: description ?? this.description,
    );
  }

  // Convert to map for potential data persistence
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category.name,
      'description': description,
    };
  }

  // Create expense from map
  static Expense fromMap(Map<String, dynamic> map) {
    return Expense(
      title: map['title'],
      amount: map['amount'],
      date: DateTime.parse(map['date']),
      category: Category.values.firstWhere(
        (c) => c.name == map['category'],
        orElse: () => Category.food,
      ),
      description: map['description'],
    );
  }

  @override
  String toString() {
    return 'Expense(id: $id, title: $title, amount: $amount, date: $date, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Expense && other.id == id;
  }

  @override
  int get hashCode {
    return id.hashCode;
  }
}
