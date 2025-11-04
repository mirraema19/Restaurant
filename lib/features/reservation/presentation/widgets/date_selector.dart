import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateSelector extends StatelessWidget {
  final DateTime? selectedDate;
  final Function(DateTime) onDateSelected;

  const DateSelector({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)), // Límite de 30 días para reservar
    );
    if (picked != null && picked != selectedDate) {
      onDateSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final shortDateFormat = DateFormat('EEE, d MMM', 'es_MX');

    return Expanded(
      child: InkWell(
        onTap: () => _pickDate(context),
        child: InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Fecha',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.calendar_today),
          ),
          child: Text(
            selectedDate == null ? 'Seleccionar' : shortDateFormat.format(selectedDate!),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}