import 'package:flutter/material.dart';

class ReminderForm extends StatefulWidget {
  final void Function({
    required String title,
    required String description,
    required DateTime dateTime,
    required int priority,
  }) onSave;

  const ReminderForm({
    super.key,
    required this.onSave,
  });

  @override
  State<ReminderForm> createState() => _ReminderFormState();
}

class _ReminderFormState extends State<ReminderForm> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  int _priority = 1;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (time != null) {
      setState(() {
        _selectedTime = time;
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final dateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    widget.onSave(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      dateTime: dateTime,
      priority: _priority,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Titre',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.title),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Veuillez saisir un titre";
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          TextFormField(
            controller: _descriptionController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Description',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.description),
            ),
          ),

          const SizedBox(height: 20),

          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: Text(
              "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
            ),
            trailing: ElevatedButton(
              onPressed: _pickDate,
              child: const Text("Date"),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.access_time),
            title: Text(_selectedTime.format(context)),
            trailing: ElevatedButton(
              onPressed: _pickTime,
              child: const Text("Heure"),
            ),
          ),

          const SizedBox(height: 20),

          DropdownButtonFormField<int>(
            initialValue: _priority,
            decoration: const InputDecoration(
              labelText: "Priorité",
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 1,
                child: Text("Normale"),
              ),
              DropdownMenuItem(
                value: 2,
                child: Text("Importante"),
              ),
              DropdownMenuItem(
                value: 3,
                child: Text("Urgente"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _priority = value!;
              });
            },
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.save),
              label: const Text(
                "Enregistrer",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}