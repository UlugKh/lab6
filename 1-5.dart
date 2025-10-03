import 'package:flutter/material.dart';

class UserNameField extends StatefulWidget {
  const UserNameField({super.key});

  @override
  State<UserNameField> createState() => _UserNameFieldState();
}

class _UserNameFieldState extends State<UserNameField> {
  String _name = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          onChanged: (value) {
            setState(() {
              _name = value;
            });
          },
          decoration: const InputDecoration(labelText: 'Username: '),
        ),
        const SizedBox(height: 12),
        Text(_name),
      ],
    );
  }
}
