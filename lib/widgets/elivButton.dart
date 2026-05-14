import 'package:flutter/material.dart';

Widget elivButton(void Function() onpressed){
  return ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Color.fromARGB(118, 127, 158, 00),
    foregroundColor: Colors.black,     
    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    elevation: 5, 
  ),
  onPressed: onpressed,
  child: const Text(
    'SUBMIT',
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
);
}