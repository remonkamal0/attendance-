import 'package:flutter/material.dart';
import '../../../core/app_theme.dart';
import '../../../core/responsive.dart';
import '../../history/pages/member_history_page.dart'; // NEW
import '../models/member.dart';
import '../widgets/range_selector.dart';
import '../widgets/stat_card.dart';
import '../widgets/card_container.dart';
import '../widgets/card_header.dart';
import '../widgets/simple_bar_chart.dart';
import '../widgets/avatar_row.dart';
import '../widgets/section_title.dart';
import '../widgets/member_tile.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedRange = 0;
  int bottomIndex = 0;

  final int present = 18, total = 20, absent = 2;
  final List<double> pointsBars = const [24, 48, 62, 40, 70, 30, 58];
  final int highlightedBarIndex = 2;

  final List<Member> top5 = const [
    Member('Aarav Sharma', 1500, 'https://i.pravatar.cc/150?img=15'),
    Member('Priya Patel', 1450, 'https://i.pravatar.cc/150?img=12'),
    Member('Rohan Mehta', 1420, 'https://i.pravatar.cc/150?img=14'),
    Member('Sneha Reddy', 1390, 'https://i.pravatar.cc/150?img=32'),
    Member('Vikram Singh', 1350, 'https://i.pravatar.cc/150?img=30'),
  ];

  final List<Member> lowest5 = const [
    Member('Anjali Rao', 150, 'https://i.pravatar.cc/150?img=21'),
    Member('Sameer Khan', 180, 'https://i.pravatar.cc/150?img=22'),
    Member('Neha Gupta', 210, 'https://i.pravatar.cc/150?img=25'),
    Member('Arjun Desai', 230, 'https://i.pravatar.cc/150?img=28'),
    Member('Aisha Kumar', 250, 'https://i.pravatar.cc/150?img=29'),
  ];

  final List<String> avatarUrls = const [
    'https://i.pravatar.cc/100?img=1',
    'https://i.pravatar.cc/100?img=2',
    'https://i.pravatar.cc/100?img=3',
    'https://i.pravatar.cc/100?img=4',
    'https://i.pravatar.cc/100?img=5',
    'https://i.pravatar.cc/100?img=6',
    'https://i.pravatar.cc/100?img=7',
    'https://i.pravatar.cc/100?img=8',
    'https://i.pravatar.cc/100?img=9',
  ];

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.pink,
        centerTitle: true,
        title: const Text('Team Dashboard',style: TextStyle(color: Colors.white),),
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none_rounded), onPressed: () {}),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, _) {
          final isWide = context.isTablet || context.isDesktop;
          return isWide ? _buildWide(t) : _buildMobile(t);
        },
      ),

    );
  }

  // ---------------- Mobile
  Widget _buildMobile(TextTheme t) {
    final w = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RangeSelector(selected: selectedRange, onChanged: (i) => setState(() => selectedRange = i)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: StatCard(title: 'Present Today', value: '$present/$total', icon: Icons.check_circle_outline, color: AppColors.success)),
              const SizedBox(width: 12),
              Expanded(child: StatCard(title: 'Absent Today', value: '$absent', icon: Icons.block_outlined, color: AppColors.danger)),
            ],
          ),
          const SizedBox(height: 12),
          CardContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CardHeader(title: 'Team Points Ranking'),
                const SizedBox(height: 12),
                SimpleBarChart(
                  values: pointsBars,
                  highlightIndex: highlightedBarIndex,
                  barColor: AppColors.primary,
                  highlightColor: AppColors.accent,
                  maxValue: 100,
                  height: 140,
                  rounded: 14,
                  spacing: 12,
                  backgroundBarOpacity: 0.15,
                ),
                const SizedBox(height: 10),
                AvatarRow(urls: avatarUrls, maxVisible: 9),
              ],
            ),
          ),
          const SizedBox(height: 12),
          CardContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle(title: 'Top 5 Members', icon: Icons.emoji_events),
                const SizedBox(height: 6),
                ...top5.map((m) => MemberTile(
                  member: m,
                  trailing: Text('${m.points} pts', style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => MemberHistoryPage(initialMember: m.name)),
                    );
                  },
                )),
              ],
            ),
          ),
          const SizedBox(height: 12),
          CardContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle(title: 'Lowest 5 Members', icon: Icons.warning_amber_rounded),
                const SizedBox(height: 6),
                ...lowest5.map((m) => MemberTile(
                  member: m,
                  trailing: Text('${m.points} pts', style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => MemberHistoryPage(initialMember: m.name)),
                    );
                  },
                )),
              ],
            ),
          ),
          SizedBox(height: w * 0.22),
        ],
      ),
    );
  }

  // ---------------- Wide (Tablet/Desktop)
  Widget _buildWide(TextTheme t) {
    final chartH = context.chartHeight(tablet: 170, desktop: 200);

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              children: [
                RangeSelector(selected: selectedRange, onChanged: (i) => setState(() => selectedRange = i)),
                const SizedBox(height: 12),
                GridView(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: context.gridColumns,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2.7,
                  ),
                  children: const [
                    StatCard(title: 'Present Today', value: '18/20', icon: Icons.check_circle_outline, color: AppColors.success),
                    StatCard(title: 'Absent Today',  value: '2',     icon: Icons.block_outlined,   color: AppColors.danger),
                  ],
                ),
                const SizedBox(height: 12),
                CardContainer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CardHeader(title: 'Team Points Ranking'),
                      const SizedBox(height: 12),
                      SimpleBarChart(
                        values: pointsBars,
                        highlightIndex: highlightedBarIndex,
                        barColor: AppColors.primary,
                        highlightColor: AppColors.accent,
                        maxValue: 100,
                        height: chartH,
                        rounded: 14,
                        spacing: 12,
                        backgroundBarOpacity: 0.15,
                      ),
                      const SizedBox(height: 10),
                      AvatarRow(urls: avatarUrls, maxVisible: 9),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              children: [
                CardContainer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionTitle(title: 'Top 5 Members', icon: Icons.emoji_events),
                      const SizedBox(height: 6),
                      ...top5.map((m) => MemberTile(
                        member: m,
                        trailing: Text('${m.points} pts', style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => MemberHistoryPage(initialMember: m.name)),
                          );
                        },
                      )),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CardContainer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionTitle(title: 'Lowest 5 Members', icon: Icons.warning_amber_rounded),
                      const SizedBox(height: 6),
                      ...lowest5.map((m) => MemberTile(
                        member: m,
                        trailing: Text('${m.points} pts', style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => MemberHistoryPage(initialMember: m.name)),
                          );
                        },
                      )),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
