import 'package:flutter/material.dart';
import 'package:scout_butler_client/scout_butler_client.dart';
import '../../main.dart'; // To access 'client'

class MissionDetailScreen extends StatefulWidget {
  final Mission? mission;
  const MissionDetailScreen({super.key, this.mission});

  @override
  State<MissionDetailScreen> createState() => _MissionDetailScreenState();
}

class _MissionDetailScreenState extends State<MissionDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _urlController;
  late TextEditingController _frequencyController;
  List<Condition> _conditions = [];
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.mission?.name ?? '');
    _urlController = TextEditingController(text: widget.mission?.url ?? 'https://');
    _frequencyController = TextEditingController(text: widget.mission?.frequency.toString() ?? '60');
    _conditions = widget.mission?.conditions?.toList() ?? [];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _frequencyController.dispose();
    super.dispose();
  }

  void _addCondition() {
    showDialog(
      context: context,
      builder: (context) => _ConditionDialog(
        onSave: (condition) {
          setState(() {
            _conditions.add(condition);
          });
        },
      ),
    );
  }

  void _editCondition(int index) {
      showDialog(
      context: context,
      builder: (context) => _ConditionDialog(
        initialCondition: _conditions[index],
        onSave: (condition) {
          setState(() {
            _conditions[index] = condition;
          });
        },
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    
    try {
      final mission = Mission(
        id: widget.mission?.id,
        name: _nameController.text,
        url: _urlController.text,
        frequency: int.parse(_frequencyController.text),
        isActive: true,
        userInfoId: widget.mission?.userInfoId ?? 0,
        conditions: _conditions, 
      );

      // Important: Ensure conditions link back if needed, 
      // though typically server handles relations or main mission object saves children depending on backend logic.
      // With Serverpod protocol objects, simple nesting usually works for pass-thru if endpoint handles it.
      
      await client.butler.saveMission(mission);
      
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Save failed: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.mission == null ? "New Mission" : "Edit Mission")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Mission Name'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            TextFormField(
              controller: _urlController,
              decoration: const InputDecoration(labelText: 'Target URL'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            TextFormField(
              controller: _frequencyController,
              decoration: const InputDecoration(labelText: 'Frequency (minutes)'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Conditions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(onPressed: _addCondition, icon: const Icon(Icons.add_circle)),
              ],
            ),
            if (_conditions.isEmpty)
              const Text("No conditions. Butler will just check if page loads.", style: TextStyle(color: Colors.grey)),
            ..._conditions.asMap().entries.map((entry) {
              final idx = entry.key;
              final cond = entry.value;
              return Card(
                child: ListTile(
                  title: Text(cond.type.name),
                  subtitle: Text(cond.param),
                  onTap: () => _editCondition(idx),
                  trailing: IconButton(
                    icon: const Icon(Icons.close), 
                    onPressed: () {
                      setState(() {
                        _conditions.removeAt(idx);
                      });
                    }
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isSaving ? null : _save, 
              child: _isSaving ? const CircularProgressIndicator() : const Text("Save Mission")
            )
          ],
        ),
      ),
    );
  }
}

class _ConditionDialog extends StatefulWidget {
  final Condition? initialCondition;
  final Function(Condition) onSave;

  const _ConditionDialog({this.initialCondition, required this.onSave});

  @override
  State<_ConditionDialog> createState() => _ConditionDialogState();
}

class _ConditionDialogState extends State<_ConditionDialog> {
  late ConditionType _type;
  late TextEditingController _paramController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _type = widget.initialCondition?.type ?? ConditionType.status200;
    _paramController = TextEditingController(text: widget.initialCondition?.param ?? '');
    _descController = TextEditingController(text: widget.initialCondition?.description ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Condition"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButton<ConditionType>(
              value: _type,
              isExpanded: true,
              items: ConditionType.values.map((t) => DropdownMenuItem(value: t, child: Text(t.name))).toList(),
              onChanged: (v) => setState(() => _type = v!),
            ),
            TextField(
              controller: _paramController,
              decoration: const InputDecoration(labelText: 'Parameter (Text/Selector)'),
            ),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Description (Optional)'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () {
            final c = Condition(
              description: _descController.text, 
              type: _type, 
              param: _paramController.text,
              missionId: widget.initialCondition?.missionId ?? (widget.initialCondition?.id ?? 0),
            );
            widget.onSave(c);
            Navigator.pop(context);
          }, 
          child: const Text("Apply")
        ),
      ],
    );
  }
}
