import 'package:flutter/material.dart';

Widget courseDropdown(
  String? selected,
  List<String> courses,
  final ValueChanged<String?> onChanged,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        'Course : ',
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      Flexible(
        child: SizedBox(
          width: 300,
          child: DropdownButtonFormField<String>(
            dropdownColor: Colors.white,
            value: selected,
            hint: const Text('Select your course'),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
            decoration: InputDecoration(border: InputBorder.none),
            items:
                courses.map((String city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(city),
                  );
                }).toList(),
            onChanged: onChanged,
            validator: (value) => value == null ? 'Please select a city' : null,
          ),
        ),
      ),
    ],
  );
}
