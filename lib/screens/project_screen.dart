import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context.watch<AppProvider>();
    TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Projects")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Add Project"),
              content: TextField(controller: controller),
              actions: [
                ElevatedButton(
                    onPressed: () {
                      provider.addProject(controller.text);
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
        children: provider.projects
            .map((p) => ListTile(title: Text(p.name)))
            .toList(),
      ),
    );
  }
}
