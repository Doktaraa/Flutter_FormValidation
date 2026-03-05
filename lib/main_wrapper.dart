import 'package:flutter/material.dart';
import 'home_page.dart';
import 'dream_journal_page.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const DreamJournalPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF1A2A33),
        selectedItemColor: Colors.cyanAccent,
        unselectedItemColor: Colors.white24,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'New Log'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text("Vault Keeper Profile"), centerTitle: true, backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.cyanAccent,
              child: CircleAvatar(radius: 57, backgroundColor: Color(0xFF0F2027), child: Icon(Icons.rocket_launch, size: 50, color: Colors.cyanAccent)),
            ),
            const SizedBox(height: 20),
            const Text("Dwi Okta", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const Text("Dreamer ID: #2026_OKTA", style: TextStyle(color: Colors.cyanAccent)),
            const SizedBox(height: 30),
            _buildTile(Icons.school, "Institusi", "Politeknik Negeri Jember"),
            _buildTile(Icons.business_center, "Program Studi", "Bisnis Digital"),
            _buildTile(Icons.auto_awesome_motion, "Semester", "Mahasiswa Semester 4"),
            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text("Portfolio Mimpi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
            const SizedBox(height: 10),
            _buildDreamMiniCard("Lucid City Journey", "12 Feb 2026"),
            _buildDreamMiniCard("Cyberpunk Jember", "10 Feb 2026"),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent.withOpacity(0.1), 
                side: const BorderSide(color: Colors.redAccent), 
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
              ),
              onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
              child: const Text("TERMINATE SESSION", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.white10)),
      child: Row(children: [
        Icon(icon, color: Colors.cyanAccent),
        const SizedBox(width: 20),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(color: Colors.white38, fontSize: 11)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        ])
      ]),
    );
  }

  Widget _buildDreamMiniCard(String title, String date) {
    return Card(
      color: Colors.white.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: const Icon(Icons.auto_stories, color: Colors.cyanAccent, size: 20),
        title: Text(title, style: const TextStyle(fontSize: 14)), 
        trailing: Text(date, style: const TextStyle(fontSize: 11, color: Colors.white38))
      ),
    );
  }
}