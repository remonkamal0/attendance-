import 'package:flutter/material.dart';

class SelectMembersPage extends StatefulWidget {
  const SelectMembersPage({Key? key}) : super(key: key);

  @override
  State<SelectMembersPage> createState() => _SelectMembersPageState();
}

class _SelectMembersPageState extends State<SelectMembersPage> {
  final List<Map<String, dynamic>> members = [
    {
      "name": "Aarav Sharma",
      "role": "Team Lead",
      "id": 5821,
      "selected": false,
      "avatar": "https://i.pravatar.cc/150?img=3"
    },
    {
      "name": "Beatrice Miller",
      "role": "UX Designer",
      "id": 6034,
      "selected": true,
      "avatar": "https://i.pravatar.cc/150?img=5"
    },
    {
      "name": "Chen Wei",
      "role": "Frontend Dev",
      "id": 7109,
      "selected": false,
      "avatar": "https://i.pravatar.cc/150?img=1"
    },
    {
      "name": "Sofia Rossi",
      "role": "QA Engineer",
      "id": 6833,
      "selected": true,
      "avatar": "https://i.pravatar.cc/150?img=7"
    },
  ];
  int selectedPoints = 3;
  final TextEditingController reasonController =
      TextEditingController(text: "Excellent Teamwork");

  @override
  Widget build(BuildContext context) {
    final selectedCount = members.where((m) => m['selected']).length;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Assign Reward Points",
            style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search team members",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                        backgroundImage: NetworkImage(member['avatar'])),
                    title: Text(member['name']),
                    subtitle: Text("${member['role']} - ID: ${member['id']}"),
                    trailing: Checkbox(
                      shape: const CircleBorder(),
                      activeColor: Colors.amber,
                      value: member['selected'],
                      onChanged: (v) =>
                          setState(() => member['selected'] = v ?? false),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Select Points & Reason",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(5, (i) {
                    final point = i + 1;
                    final selected = selectedPoints == point;
                    return GestureDetector(
                      onTap: () => setState(() => selectedPoints = point),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: selected ? Colors.amber : Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "$point",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: selected ? Colors.white : Colors.black),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: reasonController,
                  decoration: InputDecoration(
                    hintText: "Enter reason",
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: selectedCount > 0
                      ? () {
                          final selectedMembers =
                              members.where((m) => m['selected']).toList();
                          Navigator.pop(context, selectedMembers);
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    selectedCount > 0
                        ? "Assign Points to $selectedCount Member${selectedCount > 1 ? 's' : ''}"
                        : "Select Members",
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
