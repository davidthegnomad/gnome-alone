import 'package:flutter/material.dart';
import 'package:gnome_alone/src/core/theme/colors.dart';
import 'package:gnome_alone/src/features/chronicler/chronicler_screen.dart';
import 'package:gnome_alone/src/features/guardian/guardian_screen.dart';
import 'package:gnome_alone/src/features/medic/medic_screen.dart';
import 'package:gnome_alone/src/features/vault/vault_screen.dart';
import 'package:gnome_alone/src/features/wayfinder/wayfinder_screen.dart';

void main() {
  runApp(const GnomeAloneApp());
}

class GnomeAloneApp extends StatelessWidget {
  const GnomeAloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gnome Alone',
      theme: ForestTheme.themeData,
      home: const MainNavigationWrapper(),
    );
  }
}

class MainNavigationWrapper extends StatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  State<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends State<MainNavigationWrapper> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const WayfinderScreen(),
    const ChroniclerScreen(),
    const VaultScreen(),
    const MedicScreen(),
    const GuardianScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: ForestTheme.mossGreen,
        selectedItemColor: ForestTheme.goldAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Wayfinder'),
          BottomNavigationBarItem(icon: Icon(Icons.history_edu), label: 'Chronicler'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Vault'),
          BottomNavigationBarItem(icon: Icon(Icons.medical_services), label: 'Medic'),
          BottomNavigationBarItem(icon: Icon(Icons.security), label: 'Guardian'),
        ],
      ),
    );
  }
}
