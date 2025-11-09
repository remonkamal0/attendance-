import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';

class EmptyStateCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const EmptyStateCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 26),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 12, offset: Offset(0,4))],
      ),
      child: Column(
        children: [
          const Icon(Icons.image_not_supported_outlined, size: 42, color: AppColors.textMute),
          const SizedBox(height: 8),
          Text(title, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: t.bodySmall?.copyWith(color: AppColors.textMute),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
