import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/time_entry.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  String? projectId;
  String? taskId;
  final TextEditingController hoursController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Add Entry")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              items: provider.projects
                  .map((p) => DropdownMenuItem(
                        value: p.id,
                        child: Text(p.name),
                      ))
                  .toList(),
              onChanged: (val) => projectId = val,
              decoration: const InputDecoration(labelText: "Project"),
            ),
            DropdownButtonFormField<String>(
              items: provider.tasks
                  .map((t) => DropdownMenuItem(
                        value: t.id,
                        child: Text(t.name),
                      ))
                  .toList(),

              onChanged: (val) {
  setState(() {
    projectId = val;
  });
},

              decoration: const InputDecoration(labelText: "Task"),
            ),
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Hours"),
            ),
            TextField(
              controller: notesController,
              decoration:
                  const InputDecoration(labelText: "Notes"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () {
                  provider.addEntry(TimeEntry(
                    id: DateTime.now().toString(),
                    projectId: projectId ?? "",
                    taskId: taskId ?? "",
                    hours: double.tryParse(hoursController.text) ?? 0.0,
                    date: DateTime.now(),
                    notes: notesController.text,
                  ));
                  Navigator.pop(context);
                },
                child: const Text("Save"))
          ],
        ),
      ),
    );
  }
}
