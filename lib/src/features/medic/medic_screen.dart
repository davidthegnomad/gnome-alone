import 'package:flutter/material.dart';
import 'package:gnome_alone/src/core/theme/colors.dart';
import 'package:gnome_alone/src/features/medic/medic_content.dart';
import 'package:gnome_alone/src/features/medic/medic_detail_screen.dart';

class MedicScreen extends StatefulWidget {
  const MedicScreen({super.key});

  @override
  State<MedicScreen> createState() => _MedicScreenState();
}

class _MedicScreenState extends State<MedicScreen> {
  bool _isK9Mode = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Text(
            'MEDIC',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 20),
          // Mode Toggle
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildModeButton(Icons.person, 'HUMAN', !_isK9Mode, () => setState(() => _isK9Mode = false)),
              const SizedBox(width: 20),
              _buildModeButton(Icons.pets, 'K9', _isK9Mode, () => setState(() => _isK9Mode = true)),
            ],
          ),
          const SizedBox(height: 30),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: MedicContent.guides.length,
              itemBuilder: (context, index) {
                final guide = MedicContent.guides[index];
                return _buildMedicTile(context, guide);
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              '⚠️ ALWAYS SEEK PROFESSIONAL HELP IF POSSIBLE',
              style: TextStyle(color: Colors.redAccent, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeButton(IconData icon, String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? ForestTheme.goldAccent : ForestTheme.mossGreen,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: ForestTheme.goldAccent),
        ),
        child: Row(
          children: [
            Icon(icon, color: isActive ? Colors.black : ForestTheme.goldAccent),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: isActive ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicTile(BuildContext context, MedicGuide guide) {
    return Card(
      color: ForestTheme.mossGreen.withOpacity(0.5),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MedicDetailScreen(guide: guide, isK9: _isK9Mode),
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(guide.icon, size: 40, color: ForestTheme.goldAccent),
            const SizedBox(height: 10),
            Text(guide.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
