import 'package:flutter/material.dart';

class CardHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onMenu;
  const CardHeader({super.key, required this.title, this.onMenu});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      children: [
        Text(title, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const Spacer(),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: onMenu,
          icon: const Icon(Icons.more_horiz_rounded),
        ),
      ],
    );
  }
}
