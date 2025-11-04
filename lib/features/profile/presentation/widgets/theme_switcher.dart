import 'package:flutter/material.dart';

class ThemeSwitcher extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChanged;

  const ThemeSwitcher({
    super.key,
    required this.isDarkMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: const Text('Modo Oscuro'),
      value: isDarkMode,
      onChanged: onChanged,
      secondary: Icon(isDarkMode ? Icons.dark_mode_outlined : Icons.light_mode_outlined),
    );
  }
}