import 'package:flutter/material.dart';
import 'package:studentregistration/models/students.dart';
import 'package:studentregistration/screens/studentlist.dart';
import 'package:studentregistration/widgets/courseDropdown.dart';
import 'package:studentregistration/widgets/elivButton.dart';
import 'package:studentregistration/widgets/heading.dart';
import 'package:studentregistration/widgets/showMessage.dart';
import 'package:studentregistration/widgets/textfield.dart';
import 'package:studentregistration/widgets/gender.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController address = TextEditingController();

  List<String> courses = ['Computer', 'Accounting', 'Graphic design', 'Python'];
  String? selectedcourse;

  String? selectedGender;

  DateTime? selectedDate;
  TextEditingController _dobController = TextEditingController();

  List<Student> students = [];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;

        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void validate() {
    String pattern =
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
    RegExp regex = RegExp(pattern);
    RegExp phoneregex = RegExp(r'^[1-9]\d{9}');

    if (name.text == '' || name.text.isEmpty) {
      showMessage('Please enter your name', context);
      return;
    } else if (email.text == '' || email.text.isEmpty) {
      showMessage('Please enter email', context);
      return;
    } else if (!regex.hasMatch(email.text)) {
      showMessage('Please enter valid email', context);
      return;
    } else if (phone.text == '' || phone.text.isEmpty) {
      showMessage('Please enter phone number', context);
      return;
    } else if (!phoneregex.hasMatch(phone.text)) {
      showMessage('Please enter phone valid number', context);
      return;
    } else if (selectedcourse == null) {
      showMessage('Please select course', context);
      return;
    } else if (selectedGender == null) {
      showMessage('Please select gender', context);
      return;
    } else if (_dobController.text == '' || _dobController.text.isEmpty) {
      showMessage('Please select dob', context);
      return;
    } else if (address.text == '' || address.text.isEmpty) {
      showMessage('Please enter address', context);
      return;
    }

    showMessage('Successfully registered', context);

    students.add(
      Student(
        name: name.text,
        email: email.text,
        phone: phone.text,
        course: selectedcourse!,
        gender: selectedGender!,
        dob: _dobController.text,
        address: address.text,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => StutentList(students: students)),
    );

    name.clear();
    email.clear();
    phone.clear();
    _dobController.clear();
    selectedGender='';
    selectedcourse='';
    address.clear();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(centerTitle: true, title: heading('Create Account')),
      body: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 1),
        ),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 100),
              textfield(
                label: 'Name',
                hint: 'Enter name',
                controller: name,
                keyborad: TextInputType.text,
              ),
              SizedBox(height: 20),
              textfield(
                label: 'Email',
                hint: 'Enter email',
                controller: email,
                keyborad: TextInputType.emailAddress,
              ),
              SizedBox(height: 20),
              textfield(
                label: 'Phone',
                hint: 'Enter phone',
                controller: phone,
                keyborad: TextInputType.number,
              ),
              SizedBox(height: 20),

              courseDropdown(selectedcourse, courses, (String? newValue) {
                setState(() {
                  selectedcourse = newValue;
                });
              }),

              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(width: 50),
                          Text(
                            'Gender : ',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          genderOption('Male', selectedGender, (value) {
                            setState(() {
                              selectedGender = value;
                            });
                          }),
                          genderOption('Female', selectedGender, (value) {
                            setState(() {
                              selectedGender = value;
                            });
                          }),
                          genderOption('Other', selectedGender, (value) {
                            setState(() {
                              selectedGender = value;
                            });
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
              textfield(
                label: 'DOB',
                hint: 'Select your birth date',
                controller: _dobController,
                keyborad: TextInputType.none,
                onTap: () => _selectDate(context),
              ),
              SizedBox(height: 20),
              textfield(
                label: 'Address',
                hint: 'Enter address',
                controller: address,
                keyborad: TextInputType.none,
              ),

              SizedBox(height: 40),
              elivButton(validate),
            ],
          ),
        ),
      ),
    );
  }
}
