import 'package:cloud_firestore/cloud_firestore.dart';

class Students {
  String? id;
  final String name;
  final String email;
  final String phone;
  final int age;
  final String course;
  final String city;

  Students({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.age,
    required this.course,
    required this.city,
  });

  Students copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    int? age,
    String? course,
    String? city,
  }) {
    return Students(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      age: age ?? this.age,
      course: course ?? this.course,
      city: city ?? this.city,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'age': age,
      'course': course,
      'city': city,
    };
  }

  factory Students.fromDoc(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    return Students(
      id: doc.id,
      name: data['name'] as String? ?? '',
      email: data['email'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      age: (data['age'] as num?)?.toInt() ?? 0,
      course: data['course'] as String? ?? '',
      city: data['city'] as String? ?? '',
    );
  }

  factory Students.fromMap(Map<String, dynamic> map) {
    return Students(
      id: map['id'] != null ? map['id'] as String : null,
      name: map['name'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      age: map['age'] as int,
      course: map['course'] as String,
      city: map['city'] as String,
    );
  }
}
