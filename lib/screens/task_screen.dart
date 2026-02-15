import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context.watch<AppProvider>();
    TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Tasks")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Add Task"),
              content: TextField(controller: controller),
              actions: [
                ElevatedButton(
                    onPressed: () {
                      provider.addTask(controller.text);
                      Navigator.pop(context);
                    },
                    child: const Text("Add"))
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListView(
        children: provider.tasks
            .map((t) => ListTile(title: Text(t.name)))
            .toList(),
      ),
    );
  }
}

