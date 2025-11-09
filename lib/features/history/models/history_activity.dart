import 'package:flutter/material.dart';

enum HistoryType { attendance, bonus, deduction }

class HistoryActivity {
  final String title;
  final String subtitle;      // ex: "Oct 15, 2023 · Added by Admin"
  final int pointsDelta;      // +50 / -10 / 0
  final HistoryType type;

  const HistoryActivity({
    required this.title,
    required this.subtitle,
    required this.pointsDelta,
    required this.type,
  });

  IconData get icon {
    switch (type) {
      case HistoryType.attendance: return Icons.check_circle_outline;
      case HistoryType.bonus:      return Icons.add_circle_outline;
      case HistoryType.deduction:  return Icons.remove_circle_outline;
    }
  }
}
