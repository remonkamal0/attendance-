import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';
import '../../history/models/history_activity.dart';

class HistoryFilterChips extends StatelessWidget {
  final HistoryType? selected;        // null => All
  final ValueChanged<HistoryType?> onChanged;

  const HistoryFilterChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isAll = selected == null;

    ChoiceChip buildChip(String label, {required bool selected, required VoidCallback onTap}) {
      return ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        labelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          color: selected ? AppColors.primary : AppColors.textMute,
        ),
        selectedColor: Colors.white,
        backgroundColor: const Color(0xFFF7FBFF),
        shape: StadiumBorder(side: BorderSide(color: selected ? AppColors.primary : AppColors.cardBorder)),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        buildChip('All', selected: isAll, onTap: () => onChanged(null)),
        buildChip('Attendance', selected: selected == HistoryType.attendance, onTap: () => onChanged(HistoryType.attendance)),
        buildChip('Bonus', selected: selected == HistoryType.bonus, onTap: () => onChanged(HistoryType.bonus)),
        buildChip('Deduction', selected: selected == HistoryType.deduction, onTap: () => onChanged(HistoryType.deduction)),
      ],
    );
  }
}
