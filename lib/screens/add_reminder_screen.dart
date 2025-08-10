import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../models/reminder.dart';
import '../providers/reminder_provider.dart';
import '../services/ai_service.dart';

class AddReminderScreen extends ConsumerStatefulWidget {
  const AddReminderScreen({super.key});

  @override
  ConsumerState<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends ConsumerState<AddReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  final _quantityController = TextEditingController();
  
  ReminderCategory? _selectedCategory;
  TimeOfDay _selectedTime = TimeOfDay.now();
  final List<int> _selectedDays = [];
  final List<TimeOfDay> _medicineTimes = [
    const TimeOfDay(hour: 8, minute: 0),
    const TimeOfDay(hour: 14, minute: 0),
    const TimeOfDay(hour: 20, minute: 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('add_reminder'.tr()),
        actions: [
          TextButton(
            onPressed: _saveReminder,
            child: Text('save'.tr()),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildCategorySelection(),
            const SizedBox(height: 24),
            _buildNameField(),
            const SizedBox(height: 16),
            _buildNotesField(),
            const SizedBox(height: 16),
            _buildTimeSelection(),
            const SizedBox(height: 16),
            _buildDaysSelection(),
            if (_selectedCategory == ReminderCategory.water) ...[
              const SizedBox(height: 16),
              _buildQuantityField(),
            ],
            if (_selectedCategory == ReminderCategory.medicine) ...[
              const SizedBox(height: 16),
              _buildMedicineTimesField(),
            ],
            const SizedBox(height: 24),
            _buildAISuggestions(),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'select_category'.tr(),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: ReminderCategory.values.map((category) {
            final isSelected = _selectedCategory == category;
            return FilterChip(
              selected: isSelected,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(category.emoji),
                  const SizedBox(width: 8),
                  Text(category.name.tr()),
                ],
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = selected ? category : null;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: InputDecoration(
        labelText: 'reminder_name'.tr(),
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter a reminder name';
        }
        return null;
      },
    );
  }

  Widget _buildNotesField() {
    return TextFormField(
      controller: _notesController,
      decoration: InputDecoration(
        labelText: 'notes'.tr(),
        border: const OutlineInputBorder(),
      ),
      maxLines: 3,
    );
  }

  Widget _buildTimeSelection() {
    return ListTile(
      title: Text('reminder_time'.tr()),
      subtitle: Text(_selectedTime.format(context)),
      trailing: const Icon(Icons.access_time),
      onTap: () async {
        final time = await showTimePicker(
          context: context,
          initialTime: _selectedTime,
        );
        if (time != null) {
          setState(() {
            _selectedTime = time;
          });
        }
      },
    );
  }

  Widget _buildDaysSelection() {
    final days = [
      'monday',
      'tuesday',
      'wednesday',
      'thursday',
      'friday',
      'saturday',
      'sunday'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'repeat_days'.tr(),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: List.generate(7, (index) {
            final dayIndex = index + 1;
            final isSelected = _selectedDays.contains(dayIndex);
            return FilterChip(
              selected: isSelected,
              label: Text(days[index].tr()),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedDays.add(dayIndex);
                  } else {
                    _selectedDays.remove(dayIndex);
                  }
                });
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildQuantityField() {
    return TextFormField(
      controller: _quantityController,
      decoration: InputDecoration(
        labelText: 'quantity'.tr(),
        border: const OutlineInputBorder(),
        hintText: '250ml, 1L, etc.',
      ),
    );
  }

  Widget _buildMedicineTimesField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Medicine Times',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        ...List.generate(3, (index) {
          final labels = ['morning'.tr(), 'noon'.tr(), 'evening'.tr()];
          return ListTile(
            title: Text(labels[index]),
            subtitle: Text(_medicineTimes[index].format(context)),
            trailing: const Icon(Icons.access_time),
            onTap: () async {
              final time = await showTimePicker(
                context: context,
                initialTime: _medicineTimes[index],
              );
              if (time != null) {
                setState(() {
                  _medicineTimes[index] = time;
                });
              }
            },
          );
        }),
      ],
    );
  }

  Widget _buildAISuggestions() {
    if (_selectedCategory == null) return const SizedBox.shrink();

    final suggestions = AIService.getSuggestions(_selectedCategory!);
    final optimalTime = AIService.suggestOptimalTime(_selectedCategory!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb_outline),
                const SizedBox(width: 8),
                Text(
                  'AI Suggestions',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...suggestions.map((suggestion) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text('• $suggestion'),
            )),
            if (optimalTime != null) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedTime = TimeOfDay.fromDateTime(optimalTime);
                  });
                },
                child: Text('Use suggested time: ${TimeOfDay.fromDateTime(optimalTime).format(context)}'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _saveReminder() {
    if (_formKey.currentState!.validate() && 
        _selectedCategory != null && 
        _selectedDays.isNotEmpty) {
      
      final now = DateTime.now();
      final reminderTime = DateTime(
        now.year,
        now.month,
        now.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      List<DateTime>? medicineTimes;
      if (_selectedCategory == ReminderCategory.medicine) {
        medicineTimes = _medicineTimes.map((time) => DateTime(
          now.year,
          now.month,
          now.day,
          time.hour,
          time.minute,
        )).toList();
      }

      final reminder = Reminder(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        notes: _notesController.text,
        category: _selectedCategory!,
        time: reminderTime,
        repeatDays: _selectedDays,
        quantity: _quantityController.text.isNotEmpty ? _quantityController.text : null,
        medicineTimes: medicineTimes,
        createdAt: now,
      );

      ref.read(reminderProvider.notifier).addReminder(reminder);
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    _quantityController.dispose();
    super.dispose();
  }
}