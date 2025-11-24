import 'package:flutter/material.dart';

class RoleDropdown extends StatefulWidget {
  final List<String> roles;
  final Function(String) updateRole;

  const RoleDropdown({
    required this.roles,
    required this.updateRole,
    super.key,
  });

  @override
  State<RoleDropdown> createState() => _RoleDropdownState();
}

class _RoleDropdownState extends State<RoleDropdown> {
  String? selectedRole;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select Role",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButton<String>(
            value: selectedRole ?? widget.roles[0],
            isExpanded: true,
            underline: const SizedBox(),
            items: widget.roles.map((r) {
              return DropdownMenuItem(value: r, child: Text(r));
            }).toList(),
            onChanged: (String? role) {
              setState(() {
                selectedRole = role!;
                widget.updateRole(selectedRole!);
              });
            },
          ),
        ),
      ],
    );
  }
}
