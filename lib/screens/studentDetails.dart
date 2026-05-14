import 'package:flutter/material.dart';
import 'package:studentregistration/models/students.dart';
import 'package:studentregistration/widgets/heading.dart';

class Studentdetails extends StatelessWidget {
  final Student student;
  Studentdetails({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: heading(
          student.name[0].toUpperCase() + student.name.substring(1),
        ),
        // leading: Text(student.id.toString(),style: TextStyle(
        //   color: Colors.purple,
        //   fontSize: 20,
        //   fontWeight: FontWeight.w700
        // ),),
      ),
      body: Center(
      
        child: SizedBox(
          height: 300,
          width: 300,
          child: Card(
            
            color: Colors.brown[50],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(45),
            ),
          
            child:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Detail(Icons.email, student.email),
                Detail(Icons.phone, student.phone),
                Detail(Icons.book, student.course),
                Detail(Icons.person, student.gender),
                Detail(Icons.cake, student.dob),
                Detail(Icons.location_on, student.address),
              ],
            )
          ),
        ),
      ),
    );
  }
}


Widget Detail(
  IconData icon,
  String label
){
  return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40,),
              Icon(icon,color: Colors.black,),
              SizedBox(width: 10,),
              Text(label,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w500
              ),)
            ],
          );
}