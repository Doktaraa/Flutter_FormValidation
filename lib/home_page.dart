import 'package:flutter/material.dart';
import 'dream_journal_page.dart'; // Import halaman baru

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Profil Singkat
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("DreamVault", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2)),
                      Text("Koneksi Kolektif: Aktif", style: TextStyle(color: Colors.cyanAccent, fontSize: 12, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  CircleAvatar(backgroundColor: Colors.white.withOpacity(0.1), child: const Icon(Icons.bolt, color: Colors.yellowAccent)),
                ],
              ),
              const SizedBox(height: 30),
              
              // Grid Menu
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  children: [
                    _buildGridItem(context, Icons.edit_note_rounded, "Journal", "Catat mimpi semalam", 
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DreamJournalPage()))),
                    _buildGridItem(context, Icons.cloud_circle_outlined, "Collective", "Mimpi orang lain"),
                    _buildGridItem(context, Icons.auto_graph_rounded, "Analytics", "Pola bawah sadar"),
                    _buildGridItem(context, Icons.language_rounded, "Global Feed", "Trending topik"),
                    _buildGridItem(context, Icons.security_outlined, "Private", "Vault terkunci"),
                    _buildGridItem(context, Icons.settings_rounded, "Settings", "Konfigurasi"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(25),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.cyanAccent.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, size: 32, color: Colors.cyanAccent),
              ),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.white38), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}