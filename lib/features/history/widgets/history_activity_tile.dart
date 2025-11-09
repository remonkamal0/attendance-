import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';
import '../../history/models/history_activity.dart';

class HistoryActivityTile extends StatelessWidget {
  final HistoryActivity item;
  const HistoryActivityTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    final Color sideColor;
    if (item.pointsDelta > 0) {
      sideColor = AppColors.success;
    } else if (item.pointsDelta < 0) {
      sideColor = AppColors.danger;
    } else {
      sideColor = AppColors.textMute;
    }

    final String pointsText = '${item.pointsDelta > 0 ? '+' : ''}${item.pointsDelta} '
        '${item.pointsDelta.abs() == 1 ? 'Point' : 'Points'}';

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 10, offset: Offset(0,4))],
      ),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 62,
            decoration: BoxDecoration(
              color: sideColor.withOpacity(.9),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
            ),
          ),
          Expanded(
            child: ListTile(
              leading: CircleAvatar(
                radius: 18,
                backgroundColor: sideColor.withOpacity(.1),
                child: Icon(item.icon, color: sideColor),
              ),
              title: Text(
                item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(item.subtitle, style: t.bodySmall?.copyWith(color: AppColors.textMute)),
              trailing: Text(
                (item.pointsDelta > 0 ? '+' : '') + pointsText.split(' ').first,
                style: t.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: item.pointsDelta > 0 ? AppColors.success : (item.pointsDelta < 0 ? AppColors.danger : Colors.black87),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}
