import 'package:flutter/material.dart';
import '../models/member.dart';

class MemberTile extends StatelessWidget {
  final Member member;
  final Widget trailing;
  final VoidCallback? onTap; // NEW

  const MemberTile({
    super.key,
    required this.member,
    required this.trailing,
    this.onTap, // NEW
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap, // NEW
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(member.avatarUrl), radius: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                member.name,
                style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: .1),
              ),
            ),
            const SizedBox(width: 8),
            trailing,
            const SizedBox(width: 6),
            Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
