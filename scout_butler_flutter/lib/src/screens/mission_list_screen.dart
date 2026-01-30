import 'package:flutter/material.dart';
import 'package:scout_butler_client/scout_butler_client.dart';
import '../../main.dart'; // To access 'client'
import 'mission_detail_screen.dart';

class MissionListScreen extends StatefulWidget {
  const MissionListScreen({super.key});

  @override
  State<MissionListScreen> createState() => _MissionListScreenState();
}

class _MissionListScreenState extends State<MissionListScreen> {
  List<Mission>? _missions;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMissions();
  }

  Future<void> _loadMissions() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final missions = await client.butler.getMissions();
      setState(() {
        _missions = missions;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _runCheck(Mission mission) async {
    try {
      final result = await client.butler.runCheck(mission.id!);
      if (mounted) {
        showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            title: Text(result.success ? "Success" : "Failure"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(result.message),
                   if (result.data != null) ...[
                     const SizedBox(height: 8),
                     const Text("Details:", style: TextStyle(fontWeight: FontWeight.bold)),
                     Text(result.data!),
                   ]
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context), 
                child: const Text("OK")
              )
            ],
          )
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error running check: $e")),
        );
      }
    }
  }

  Future<void> _deleteMission(Mission mission) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Mission?"),
        content: Text("Delete '${mission.name}'?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Delete", style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await client.butler.deleteMission(mission.id!);
        _loadMissions();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text("Delete failed: $e")),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scout Butler Missions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadMissions,
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MissionDetailScreen()),
          );
          if (result == true) {
            _loadMissions();
          }
        },
        child: const Icon(Icons.add),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : _error != null 
          ? Center(child: Text("Error: $_error"))
          : _missions == null || _missions!.isEmpty
            ? const Center(child: Text("No missions yet. Add one!"))
            : ListView.builder(
                itemCount: _missions!.length,
                itemBuilder: (context, index) {
                  final mission = _missions![index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      title: Text(mission.name),
                      subtitle: Text(mission.url),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.play_arrow, color: Colors.green),
                            onPressed: () => _runCheck(mission),
                            tooltip: 'Run Check Now',
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => MissionDetailScreen(mission: mission)),
                              );
                              if (result == true) {
                                _loadMissions();
                              }
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteMission(mission),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
    );
  }
}
