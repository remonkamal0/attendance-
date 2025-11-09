import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const SectionTitle({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textMute),
        const SizedBox(width: 6),
        Text(title, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
      ],
    );
  }
}
