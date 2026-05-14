import 'package:flutter/material.dart';
import 'package:studentregistration/screens/registration.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(118, 127, 158,00),
          shape: Border(bottom: BorderSide(
            width: 1,
            color: Colors.black
          ))
        )
      ),
      home:Registration()
    );
  }
}

