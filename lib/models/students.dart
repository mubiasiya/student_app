class Student {
  static int _counter = 0;
  final int id;
  final String name;
  final String email;
  final String phone;
  final String course;
  final String gender;
  final String dob;
  final String address;

  Student({
    required this.name,
    required this.email,
    required this.phone,
    required this.course,
    required this.gender,
    required this.dob,
    required this.address,
  }) : id = ++_counter;
}
