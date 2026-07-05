import 'package:flutter/material.dart';

import '../models/reminder.dart';

class ReminderCard extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final VoidCallback? onToggle;

  const ReminderCard({
    super.key,
    required this.reminder,
    this.onTap,
    this.onDelete,
    this.onToggle,
  });

  Color get priorityColor {
    switch (reminder.priority) {
      case 3:
        return Colors.red;
      case 2:
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  String get priorityText {
    switch (reminder.priority) {
      case 3:
        return "Urgente";
      case 2:
        return "Importante";
      default:
        return "Normale";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: priorityColor,
          child: IconButton(
            icon: Icon(
              reminder.completed
                  ? Icons.check
                  : Icons.circle_outlined,
              color: Colors.white,
            ),
            onPressed: onToggle,
          ),
        ),
        title: Text(
          reminder.title,
          style: TextStyle(
            decoration: reminder.completed
                ? TextDecoration.lineThrough
                : null,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(reminder.description),
            const SizedBox(height: 6),
            Text(priorityText),
            Text(
              "${reminder.dateTime.day}/${reminder.dateTime.month}/${reminder.dateTime.year}",
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),
          onPressed: onDelete,
        ),
        onTap: onTap,
      ),
    );
  }
}