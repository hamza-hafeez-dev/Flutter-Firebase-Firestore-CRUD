import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_firebase_check/firebase_assingment.dart/student_model.dart';

class StudentService {
  final col = FirebaseFirestore.instance.collection('Students');

  // Stream to Listen Data
  Stream<List<Students>> streamStudents() {
    return col.snapshots().map((snap) {
      final list = snap.docs.map((doc) => Students.fromDoc(doc)).toList();

      list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      return list;
    });
  }

  // Add Data in FireBase
  Future<void> addStudent(Students students) async {
    await col.add(students.toMap());
  }

  // Update Data in FireBase
  Future<void> updateStudent(Students students) async {
    await col.doc(students.id).update(students.toMap());
  }

  // Delete Data in FireBase
  Future<void> deleteStudent(Students students) async {
    await col.doc(students.id).delete();
  }
}
