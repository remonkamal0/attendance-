import 'package:flutter/material.dart';
import '../../Points/PointsPage.dart';
import '../../SettingsPage/SettingsPage.dart';
import '../../history/pages/member_history_page.dart';
import '../../scan/ScanPage.dart';
import '../pages/dashboard_page.dart';

class MainMenu extends StatefulWidget {
  const MainMenu({super.key});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  int _currentIndex = 0;

  // ترتيب الصفحات متطابق مع الـ Bottom Bar
  final List<Widget> _pages = const [
    DashboardPage(),          // 0
    MemberHistoryPage(),      // 1
    scanPage(),               // 2
    AssignRewardPointsPage(), // 3
    SettingsPage(),           // 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: FancyBottomBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

class FancyBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FancyBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFFFC107), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _BottomItem(icon: Icons.home_rounded, label: 'Dashboard', selected: currentIndex == 0, onTap: () => onTap(0)),
            _BottomItem(icon: Icons.history_rounded, label: 'History', selected: currentIndex == 1, onTap: () => onTap(1)),
            _BottomItem(icon: Icons.qr_code_scanner_rounded, label: 'Scan', selected: currentIndex == 2, onTap: () => onTap(2)),
            _BottomItem(icon: Icons.workspace_premium_rounded, label: 'Points', selected: currentIndex == 3, onTap: () => onTap(3)),
            _BottomItem(icon: Icons.settings_rounded, label: 'Settings', selected: currentIndex == 4, onTap: () => onTap(4)),
          ],
        ),
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _BottomItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.pink : const Color(0xFF00B8B8);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
