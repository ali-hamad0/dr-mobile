import 'package:flutter/material.dart';

class TypeRadio extends StatelessWidget {
  final String role;
  final String selectedType; 
  final Function(String) updateType;

  const TypeRadio({
    required this.role,
    required this.selectedType,
    required this.updateType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
     if (role == "Doctor") {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Text(
            "Post Type:",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 10),

          // Advice radio
          Radio<String>(
            value: "Advice",
            groupValue: selectedType,
            activeColor: const Color.fromARGB(255, 0, 191, 255),
            onChanged: (val) {
              if (val != null) updateType(val);
            },
          ),
          const Text("Advice", style: TextStyle(fontSize: 14)),

          const SizedBox(width: 10),

          // Question radio
          Radio<String>(
            value: "Question",
            groupValue: selectedType,
            activeColor: const Color.fromARGB(255, 0, 191, 255),
            onChanged: (val) {
              if (val != null) updateType(val);
            },
          ),
          const Text("Question", style: TextStyle(fontSize: 14)),
        ],
      );
    }

     return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: const [
        Text(
          "Post Type:",
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        SizedBox(width: 10),
        Text("Question", style: TextStyle(fontSize: 14)),
      ],
    );
  }
}
