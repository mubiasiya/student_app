import 'package:flutter/material.dart';
void _defaultVoid() {}

Widget textfield({
  required String label,
  required String hint,
  required TextEditingController controller,
  required TextInputType keyborad,
   VoidCallback onTap =_defaultVoid,
  
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
       '$label : ',
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      Flexible(
        child: SizedBox(
          width: 300,
         
          child: TextField(
           
            keyboardType: keyborad,
            controller: controller,
            // maxLines: maxlines,
            style: TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.w500
            ),
            decoration: InputDecoration(
              hintText: hint,
              fillColor: Color.fromARGB(232, 223, 223, 186),
              filled: true,
              border: InputBorder.none,
             
            ),
            onTap:onTap ,
          ),
        ),
      ),
    ],
  );
}
