import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/reminder_provider.dart';
import '../widgets/reminder_card.dart';
import 'add_reminder_screen.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  @override
void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;
    context.read<ReminderProvider>().loadReminders();
  });
}

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReminderProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes rappels"),
      ),
      body: provider.reminders.isEmpty
          ? const Center(
              child: Text(
                "Aucun rappel",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: provider.reminders.length,
              itemBuilder: (context, index) {
                final reminder = provider.reminders[index];

                return ReminderCard(
                  reminder: reminder,
                  onToggle: () {
                    provider.toggleCompleted(reminder.id);
                  },
                  onDelete: () {
                    provider.deleteReminder(reminder.id);
                  },
                  onTap: () {
                    // Modification (Sprint suivant)
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddReminderScreen(),
            ),
          );
        },
      ),
    );
  }
}