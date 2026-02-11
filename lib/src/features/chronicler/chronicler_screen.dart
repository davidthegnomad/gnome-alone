import 'package:flutter/material.dart';
import 'package:gnome_alone/src/core/theme/colors.dart';
import 'package:gnome_alone/src/features/chronicler/trip_service.dart';

class ChroniclerScreen extends StatefulWidget {
  const ChroniclerScreen({super.key});

  @override
  State<ChroniclerScreen> createState() => _ChroniclerScreenState();
}

class _ChroniclerScreenState extends State<ChroniclerScreen> {
  final _tripService = TripService();
  bool _isRecording = false;
  List<Map<String, dynamic>> _pastTrips = [];
  final TextEditingController _tripNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isRecording = _tripService.activeTripId != null;
    _refreshTrips();
  }

  Future<void> _refreshTrips() async {
    final trips = await _tripService.getAllTrips();
    setState(() {
      _pastTrips = trips;
    });
  }

  void _toggleTrip() async {
    if (_isRecording) {
      await _tripService.stopTrip();
      setState(() => _isRecording = false);
      _refreshTrips();
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: ForestTheme.mossGreen,
          title: const Text('New Trip', style: TextStyle(color: ForestTheme.goldAccent)),
          content: TextField(
            controller: _tripNameController,
            decoration: const InputDecoration(
              hintText: 'Enter trip name (e.g., Summit Trail)',
              hintStyle: TextStyle(color: Colors.white54),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                final name = _tripNameController.text.isEmpty ? 'New Adventure' : _tripNameController.text;
                _tripService.startTrip(name);
                setState(() => _isRecording = true);
                _tripNameController.clear();
                Navigator.pop(context);
              },
              child: const Text('Start Recording'),
            ),
          ],
        ),
      );
    }
  }

  void _addJournalEntry() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: ForestTheme.mossGreen,
        title: const Text('Add Memory', style: TextStyle(color: ForestTheme.goldAccent)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(hintText: 'Title'),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: contentController,
              decoration: const InputDecoration(hintText: 'What happened?'),
              maxLines: 3,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await _tripService.addJournalEntry(
                title: titleController.text,
                content: contentController.text,
              );
              if (mounted) Navigator.pop(context);
            },
            child: const Text('Pin to Map'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 40),
          Text(
            'CHRONICLER',
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          if (_isRecording)
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: ForestTheme.mossGreen.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: ForestTheme.goldAccent.withOpacity(0.5)),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.fiber_manual_record, size: 80, color: Colors.red),
                      const SizedBox(height: 20),
                      const Text(
                        'RECORDING PATH...',
                        style: TextStyle(color: ForestTheme.goldAccent, letterSpacing: 2),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Past Adventures', style: TextStyle(color: ForestTheme.goldAccent, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Expanded(
                    child: _pastTrips.isEmpty
                        ? const Center(child: Text('No trips recorded yet.'))
                        : ListView.builder(
                            itemCount: _pastTrips.length,
                            itemBuilder: (context, index) {
                              final trip = _pastTrips[index];
                              return Card(
                                color: ForestTheme.mossGreen.withOpacity(0.5),
                                child: ListTile(
                                  leading: const Icon(Icons.map, color: ForestTheme.goldAccent),
                                  title: Text(trip['name'] ?? 'Adventure'),
                                  subtitle: Text(trip['start_time']?.split('T')[0] ?? ''),
                                  trailing: const Icon(Icons.chevron_right, color: ForestTheme.goldAccent),
                                  onTap: () {
                                    // Navigate to trip detail (to be implemented)
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Viewing ${trip['name']} details...')),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 20),
          if (_isRecording)
            ElevatedButton.icon(
              onPressed: _addJournalEntry,
              icon: const Icon(Icons.add_a_photo),
              label: const Text('PIN MEDIA / NOTE'),
              style: ElevatedButton.styleFrom(backgroundColor: ForestTheme.earthBrown, foregroundColor: Colors.white),
            ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: _toggleTrip,
            icon: Icon(_isRecording ? Icons.stop : Icons.play_arrow),
            label: Text(_isRecording ? 'STOP TRIP' : 'START NEW TRIP'),
          ),
        ],
      ),
    );
  }
}
