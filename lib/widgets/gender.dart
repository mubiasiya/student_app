import 'package:flutter/material.dart';

Widget genderOption(String title,String? selectedGender,
  final ValueChanged<String?> onChanged,
) {
  return Expanded(
    child: RadioListTile<String>(
      activeColor: Colors.black,
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontSize: 14)),
      value: title,
      groupValue: selectedGender,
      onChanged: onChanged
    ),
  );
}