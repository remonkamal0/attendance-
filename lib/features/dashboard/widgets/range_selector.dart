import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';

class RangeSelector extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;
  const RangeSelector({super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const items = ['Today', 'This Week', 'This Month'];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.chipBG,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        children: List.generate(items.length, (i) {
          final active = i == selected;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 36,
                decoration: BoxDecoration(
                  color: active ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: active
                      ? [BoxShadow(color: Colors.black.withOpacity(.06), blurRadius: 8, offset: const Offset(0,2))]
                      : null,
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => onChanged(i),
                  child: Center(
                    child: Text(
                      items[i],
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: active ? AppColors.primary : AppColors.textMute,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
