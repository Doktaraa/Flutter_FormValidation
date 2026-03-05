import 'package:flutter/material.dart';

class DreamJournalPage extends StatefulWidget {
  const DreamJournalPage({super.key});

  @override
  State<DreamJournalPage> createState() => _DreamJournalPageState();
}

class _DreamJournalPageState extends State<DreamJournalPage> {
  double _lucidityValue = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      appBar: AppBar(
        title: const Text("New Dream Log", style: TextStyle(fontSize: 18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Mimpi
            TextField(
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              decoration: InputDecoration(
                hintText: "Berikan judul mimpi...",
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
                border: InputBorder.none,
              ),
            ),
            const SizedBox(height: 10),
            Text("Kamis, 5 Maret 2026 • 06:30 AM", style: TextStyle(color: Colors.cyanAccent.withOpacity(0.6))),
            const SizedBox(height: 30),

            // Slider Lucidity
            const Text("Tingkat Kesadaran (Lucidity)", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white70)),
            Slider(
              value: _lucidityValue,
              max: 100,
              divisions: 10,
              activeColor: Colors.cyanAccent,
              label: "${_lucidityValue.round()}%",
              onChanged: (value) => setState(() => _lucidityValue = value),
            ),
            
            const SizedBox(height: 20),

            // Kategori Chip
            const Text("Tipe Mimpi", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white70)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: [
                _buildChip("Lucid Dream", true),
                _buildChip("Nightmare", false),
                _buildChip("Recurring", false),
                _buildChip("Flying", false),
              ],
            ),

            const SizedBox(height: 30),

            // Isi Cerita
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: const TextField(
                maxLines: 10,
                style: TextStyle(color: Colors.white, height: 1.5),
                decoration: InputDecoration(
                  hintText: "Ceritakan detail mimpimu di sini...",
                  hintStyle: TextStyle(color: Colors.white24),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyanAccent.shade700,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 10,
                  shadowColor: Colors.cyanAccent.withOpacity(0.3),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Mimpi berhasil disimpan ke dalam Vault!")),
                  );
                  Navigator.pop(context);
                },
                child: const Text("SIMPAN KE VAULT", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label, bool isSelected) {
    return FilterChip(
      label: Text(label, style: TextStyle(color: isSelected ? Colors.black : Colors.white70, fontSize: 12)),
      selected: isSelected,
      onSelected: (val) {},
      backgroundColor: Colors.white.withOpacity(0.05),
      selectedColor: Colors.cyanAccent,
      checkmarkColor: Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}