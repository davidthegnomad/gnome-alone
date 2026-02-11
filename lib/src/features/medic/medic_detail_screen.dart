import 'package:flutter/material.dart';
import 'package:gnome_alone/src/core/theme/colors.dart';
import 'package:gnome_alone/src/features/medic/medic_content.dart';

class MedicDetailScreen extends StatelessWidget {
  final MedicGuide guide;
  final bool isK9;

  const MedicDetailScreen({super.key, required this.guide, required this.isK9});

  @override
  Widget build(BuildContext context) {
    final instructions = isK9 ? guide.k9Instructions : guide.humanInstructions;

    return Scaffold(
      appBar: AppBar(
        title: Text('${guide.title} (${isK9 ? "K9" : "Human"})'),
        backgroundColor: ForestTheme.darkGreen,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: instructions.entries.map((entry) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    entry.key,
                    style: const TextStyle(
                      color: ForestTheme.goldAccent,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ...entry.value.map((step) => Padding(
                      padding: const EdgeInsets.only(bottom: 8, left: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• ', style: TextStyle(color: ForestTheme.goldAccent, fontSize: 18)),
                          Expanded(child: Text(step, style: const TextStyle(fontSize: 16))),
                        ],
                      ),
                    )),
                const Divider(color: Colors.white24),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
