import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';
import '../../../core/responsive.dart';
import '../../history/models/history_activity.dart';
import '../widgets/history_stat_card.dart';
import '../widgets/history_filter_chips.dart';
import '../widgets/history_activity_tile.dart';
import '../widgets/empty_state_card.dart';

class MemberHistoryPage extends StatefulWidget {
  final String? initialMember; // NEW

  const MemberHistoryPage({super.key, this.initialMember}); // NEW

  @override
  State<MemberHistoryPage> createState() => _MemberHistoryPageState();
}

class _MemberHistoryPageState extends State<MemberHistoryPage> {
  String _selectedMember = 'John Doe';
  HistoryType? _selectedFilter; // null => All

  int totalPoints = 1250;
  int deductions = -50;
  int attendancePercent = 98;

  final List<HistoryActivity> _all = const [
    HistoryActivity(
      title: 'Performance Bonus',
      subtitle: 'Oct 15, 2023 · Added by Admin',
      pointsDelta: 50,
      type: HistoryType.bonus,
    ),
    HistoryActivity(
      title: 'Present',
      subtitle: 'Oct 14, 2023 · Workshop',
      pointsDelta: 0,
      type: HistoryType.attendance,
    ),
    HistoryActivity(
      title: 'Late Arrival',
      subtitle: 'Oct 12, 2023 · Added by Manager',
      pointsDelta: -10,
      type: HistoryType.deduction,
    ),
    HistoryActivity(
      title: 'Absent',
      subtitle: 'Oct 11, 2023 · Unexcused',
      pointsDelta: -40,
      type: HistoryType.deduction,
    ),
  ];

  List<String> members = const [
    'John Doe',
    'Mary Jane',
    'Ahmed Ali',
    'Sara N.'
  ];

  List<HistoryActivity> get _filtered {
    if (_selectedFilter == null) return _all;
    return _all.where((e) => e.type == _selectedFilter).toList();
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialMember != null && widget.initialMember!.isNotEmpty) {
      _selectedMember = widget.initialMember!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final body = _buildBody(context);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('History',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),
      body: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: AppBreakpoints.maxContentWidth),
        child: body,
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final isWide = context.isTablet || context.isDesktop;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _MemberPicker(
            value: _selectedMember,
            options: members,
            onChanged: (v) => setState(() => _selectedMember = v),
          ),
          const SizedBox(height: 12),
          isWide
              ? Row(
                  children: [
                    Expanded(
                        child: HistoryStatCard(
                            title: 'Total Points',
                            value: totalPoints.toString(),
                            valueColor: AppColors.success)),
                    const SizedBox(width: 12),
                    Expanded(
                        child: HistoryStatCard(
                            title: 'Attendance', value: '$attendancePercent%')),
                    const SizedBox(width: 12),
                    Expanded(
                        child: HistoryStatCard(
                            title: 'Deductions',
                            value: deductions.toString(),
                            valueColor: AppColors.danger)),
                  ],
                )
              : Row(
                  children: [
                    HistoryStatCard(
                        title: 'Total Points',
                        value: totalPoints.toString(),
                        valueColor: AppColors.success),
                    const SizedBox(height: 10),
                    HistoryStatCard(
                        title: 'Attendance', value: '$attendancePercent%'),
                    const SizedBox(height: 10),
                    HistoryStatCard(
                        title: 'Deductions',
                        value: deductions.toString(),
                        valueColor: AppColors.danger),
                    HistoryStatCard(
                        title: 'Total Points',
                        value: totalPoints.toString(),
                        valueColor: AppColors.success),
                    const SizedBox(height: 10),
                  ],
                ),
          const SizedBox(height: 14),
          HistoryFilterChips(
            selected: _selectedFilter,
            onChanged: (v) => setState(() => _selectedFilter = v),
          ),
          const SizedBox(height: 14),
          if (_filtered.isEmpty)
            const EmptyStateCard(
              title: 'No Activity Found',
              subtitle:
                  'There are no records for the selected member or filter criteria. Try adjusting your filters.',
            )
          else
            Column(
              children:
                  _filtered.map((e) => HistoryActivityTile(item: e)).toList(),
            ),
        ],
      ),
    );
  }
}

class _MemberPicker extends StatelessWidget {
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const _MemberPicker({
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
              color: AppColors.cardShadow, blurRadius: 10, offset: Offset(0, 4))
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Select Member',
              style: t.bodySmall?.copyWith(color: AppColors.textMute)),
          DropdownButtonFormField<String>(
            value: value,
            icon: const Icon(Icons.keyboard_arrow_down_rounded),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
            ),
            items: options
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ],
      ),
    );
  }
}
