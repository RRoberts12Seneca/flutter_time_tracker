import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'add_entry_screen.dart';
import 'project_screen.dart';
import 'task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    controller = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Time Tracker"),
        bottom: TabBar(
          controller: controller,
          tabs: const [
            Tab(text: "All Entries"),
            Tab(text: "Grouped"),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text("Menu")),
            ListTile(
              title: const Text("Manage Projects"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProjectScreen()),
              ),
            ),
            ListTile(
              title: const Text("Manage Tasks"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TaskScreen()),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const AddEntryScreen())),
        child: const Icon(Icons.add),
      ),
      body: TabBarView(
        controller: controller,
        children: [
          provider.entries.isEmpty
              ? const Center(child: Text("No Entries Yet"))
              : ListView.builder(
                  itemCount: provider.entries.length,
                  itemBuilder: (_, i) {
                    var e = provider.entries[i];
                    return ListTile(
                      title: Text("${e.hours} hrs"),
                      subtitle: Text(e.notes),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () =>
                            provider.deleteEntry(e.id),
                      ),
                    );
                  },
                ),
          provider.groupedEntries().isEmpty
              ? const Center(child: Text("No Grouped Entries"))
              : ListView(
                  children:
                      provider.groupedEntries().entries.map((entry) {
                    return ExpansionTile(
                      title: Text("Project: ${entry.key}"),
                      children: entry.value
                          .map((e) =>
                              ListTile(title: Text("${e.hours} hrs")))
                          .toList(),
                    );
                  }).toList(),
                )
        ],
      ),
    );
  }
}
