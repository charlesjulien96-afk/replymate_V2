import 'package:flutter/material.dart';

import '../models/reminder.dart';
import '../services/storage_service.dart';

class ReminderProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();

  List<Reminder> _reminders = [];

  List<Reminder> get reminders => _reminders;

  int get totalReminders => _reminders.length;

  int get completedReminders =>
      _reminders.where((r) => r.completed).length;

  int get pendingReminders =>
      _reminders.where((r) => !r.completed).length;

  Future<void> loadReminders() async {
    _reminders = await _storage.loadReminders();
    notifyListeners();
  }

  Future<void> addReminder(Reminder reminder) async {
    _reminders.add(reminder);
    await _storage.saveReminders(_reminders);
    notifyListeners();
  }

  Future<void> updateReminder(Reminder reminder) async {
    final index = _reminders.indexWhere((e) => e.id == reminder.id);

    if (index != -1) {
      _reminders[index] = reminder;
      await _storage.saveReminders(_reminders);
      notifyListeners();
    }
  }

  Future<void> deleteReminder(String id) async {
    _reminders.removeWhere((e) => e.id == id);

    await _storage.saveReminders(_reminders);

    notifyListeners();
  }

  Future<void> toggleCompleted(String id) async {
    final index = _reminders.indexWhere((e) => e.id == id);

    if (index == -1) return;

    _reminders[index] = _reminders[index].copyWith(
      completed: !_reminders[index].completed,
    );

    await _storage.saveReminders(_reminders);

    notifyListeners();
  }

  Future<void> clearAll() async {
    _reminders.clear();
    await _storage.clear();
    notifyListeners();
  }
}