import 'package:flutter/material.dart';

class TimeSelector extends StatelessWidget {
  final TimeOfDay? selectedTime;
  final Function(TimeOfDay) onTimeSelected;

  const TimeSelector({
    super.key,
    required this.selectedTime,
    required this.onTimeSelected,
  });

  Future<void> _pickTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null && picked != selectedTime) {
      onTimeSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () => _pickTime(context),
        child: InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Hora',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.access_time),
          ),
          child: Text(
            selectedTime == null ? 'Seleccionar' : selectedTime!.format(context),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}