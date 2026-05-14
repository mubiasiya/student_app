import 'package:flutter/material.dart';

void showMessage(String message,BuildContext context) {
  
  ScaffoldMessenger.of(context).removeCurrentSnackBar();

  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
