import 'package:attendance2/features/Points/select_members_page.dart';
import 'package:flutter/material.dart';

class AssignRewardPointsPage extends StatefulWidget {
  const AssignRewardPointsPage({super.key});

  @override
  State<AssignRewardPointsPage> createState() => _AssignRewardPointsPageState();
}

class _AssignRewardPointsPageState extends State<AssignRewardPointsPage> {
  int selectedPoints = 3;
  String? selectedReason;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Assign Reward Points',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  Expanded(
                    child: _TabButton(
                      title: 'Scan QR',
                      selected: true,
                      onTap: () {}, // ممكن تحط هنا كود الاسكان لو حبيت
                    ),
                  ),
                  Expanded(
                    child: _TabButton(
                      title: 'Select Members',
                      selected: false,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SelectMembersPage(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 220,
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFCBD5E1), width: 1.2),
              ),
              child: const Center(
                child: Icon(Icons.camera_alt_rounded, color: Colors.white54, size: 64),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Align QR code within the frame to scan',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Color(0xFFE0F2FE),
                    child: Icon(Icons.person, color: Color(0xFF0284C7)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Alex Green', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                      Text('Lead Designer', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Select Points & Reason',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(5, (index) {
                int point = index + 1;
                final selected = selectedPoints == point;
                return GestureDetector(
                  onTap: () => setState(() => selectedPoints = point),
                  child: Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFF059D96) : Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: selected ? const Color(0xFF059D96) : const Color(0xFFE2E8F0)),
                    ),
                    child: Text(
                      '$point',
                      style: TextStyle(
                        color: selected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedReason,
              hint: const Text('Select a reason'),
              items: const [
                DropdownMenuItem(value: 'Hard Work', child: Text('Hard Work')),
                DropdownMenuItem(value: 'Team Spirit', child: Text('Team Spirit')),
                DropdownMenuItem(value: 'Punctuality', child: Text('Punctuality')),
              ],
              onChanged: (value) => setState(() => selectedReason = value),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.star_rounded, color: Colors.white),
              label: const Text(
                'Assign Points',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF059D96),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF059D96).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected ? const Color(0xFF059D96) : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }
}
