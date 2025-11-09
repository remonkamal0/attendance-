import 'package:flutter/material.dart';
import 'card_container.dart';
import '../../../core/app_theme.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  const StatCard({super.key, required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return CardContainer(
      child: Row(
        children: [
          Container(
            height: 44, width: 44,
            decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: t.bodySmall?.copyWith(color: AppColors.textMute)),
                const SizedBox(height: 4),
                Text(value, style: t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
