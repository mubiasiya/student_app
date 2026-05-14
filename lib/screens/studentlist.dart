import 'package:flutter/material.dart';
import 'package:studentregistration/models/students.dart';
import 'package:studentregistration/screens/studentDetails.dart';
import 'package:studentregistration/widgets/heading.dart';

// ignore: must_be_immutable
class StutentList
 extends StatelessWidget {
  List<Student> students;
   StutentList
  ({super.key,required this.students});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: heading('List of students'),
        centerTitle: true,
      ),

      body: Container(
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context,index){
            final student = students[index];
            return Card(
              color: Color.fromARGB(232, 223, 223, 186),
              
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: ListTile(
               
                leading: CircleAvatar(
                  backgroundColor: Colors.green[50],
                  child: Text(student.name[0].toUpperCase()), 
                ),
                title: Text(
                  student.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${student.id}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Studentdetails(student: student),
                    ),
                  );
                 
                },
              ),
            );
          })
      ),
    );
  }
}