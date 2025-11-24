import 'package:flutter/material.dart';

class UrgentCheckbox extends StatelessWidget {
  final bool urgent;
  final Function(bool) updateUrgent;

  const UrgentCheckbox({
    required this.urgent,
    required this.updateUrgent,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: urgent,
          activeColor: const Color.fromARGB(255, 0, 191, 255),
          onChanged: (val) => updateUrgent(val ?? false),
        ),
        const Text(
          "Mark as Urgent",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
