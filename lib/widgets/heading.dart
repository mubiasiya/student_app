import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget heading(String str){
  return Text(
    str,
   
      style: GoogleFonts.lato(
        // Change 'lato' to 'poppins', 'roboto', etc.
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),

    
    

  );
}