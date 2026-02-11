import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gnome_alone/src/core/theme/colors.dart';

class GuardianScreen extends StatefulWidget {
  const GuardianScreen({super.key});

  @override
  State<GuardianScreen> createState() => _GuardianScreenState();
}

class _GuardianScreenState extends State<GuardianScreen> {
  DateTime? _returnTime;
  Timer? _countdownTimer;
  Duration _timeLeft = Duration.zero;
  bool _isActive = false;

  void _startGuardian() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(DateTime.now().add(const Duration(hours: 4))),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: ForestTheme.goldAccent,
              onPrimary: Colors.black,
              surface: ForestTheme.darkGreen,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      final now = DateTime.now();
      var returnDateTime = DateTime(now.year, now.month, now.day, pickedTime.hour, pickedTime.minute);
      
      if (returnDateTime.isBefore(now)) {
        returnDateTime = returnDateTime.add(const Duration(days: 1));
      }

      setState(() {
        _returnTime = returnDateTime;
        _isActive = true;
        _timeLeft = _returnTime!.difference(DateTime.now());
      });

      _startTimer();
      
      // Safety Timer initiated locally.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Guardian: Safety Timer active.')),
        );
      }
    }
  }

  void _startTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeLeft = _returnTime!.difference(DateTime.now());
        if (_timeLeft.isNegative) {
          _timeLeft = Duration.zero;
          timer.cancel();
          // Mock alert triggered
        }
      });
    });
  }

  void _checkIn() {
    _countdownTimer?.cancel();
    setState(() {
      _isActive = false;
      _returnTime = null;
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Safe Return Confirmed. Alerts cancelled.'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String hours = twoDigits(d.inHours);
    String minutes = twoDigits(d.inMinutes.remainder(60));
    String seconds = twoDigits(d.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Text(
            'GUARDIAN',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 10),
          const Text(
            'Your Silent Forest Watcher',
            style: TextStyle(color: ForestTheme.goldAccent, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!_isActive) ...[
                  const Icon(Icons.security, size: 100, color: ForestTheme.goldAccent),
                  const SizedBox(height: 20),
                  const Text(
                    'Set your expected return time.\nIf you don\'t check in, we notify help.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton.icon(
                    onPressed: _startGuardian,
                    icon: const Icon(Icons.timer),
                    label: const Text('ACTIVATE SAFETY TIMER'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    ),
                  ),
                ] else ...[
                  Text(
                    'TIME UNTIL ALERT',
                    style: TextStyle(color: _timeLeft.inMinutes < 30 ? Colors.redAccent : ForestTheme.goldAccent, letterSpacing: 2),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _formatDuration(_timeLeft),
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, fontFamily: 'monospace'),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _checkIn,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[800],
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                    ),
                    child: const Text('I AM SAFE (CHECK-IN)', style: TextStyle(fontSize: 18)),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: _startGuardian,
                    child: const Text('EXTEND TIMER', style: TextStyle(color: ForestTheme.goldAccent)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
