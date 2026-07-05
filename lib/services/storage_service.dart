import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/reminder.dart';

class StorageService {
  static const String remindersKey = "replymate_reminders";

  Future<void> saveReminders(List<Reminder> reminders) async {
    final prefs = await SharedPreferences.getInstance();

    final data = reminders.map((e) => e.toJson()).toList();

    await prefs.setString(
      remindersKey,
      jsonEncode(data),
    );
  }

  Future<List<Reminder>> loadReminders() async {
    final prefs = await SharedPreferences.getInstance();

    final json = prefs.getString(remindersKey);

    if (json == null) {
      return [];
    }

    final List decoded = jsonDecode(json);

    return decoded
        .map(
          (e) => Reminder.fromJson(
            Map<String, dynamic>.from(e),
          ),
        )
        .toList();
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(remindersKey);
  }
}