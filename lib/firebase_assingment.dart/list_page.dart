import 'package:flutter_firebase_check/firebase_assingment.dart/formpage.dart';
import 'package:flutter_firebase_check/firebase_assingment.dart/student_model.dart';
import 'package:flutter_firebase_check/firebase_assingment.dart/student_service.dart';
import 'package:material_ui/material_ui.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  // Delete se pehle poochho (delete wapas nahi hota)
  Future<void> _confirmDelete(
    BuildContext context,
    StudentService service,
    Students student,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Are You Sure?'),
        content: Text('${student.name} will delete Permantlly'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel', style: TextStyle(fontSize: 16)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red, fontSize: 17),
            ),
          ),
        ],
      ),
    );

    if (ok == true && student.id != null) {
      await service.deleteStudent(student);
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = StudentService();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F1FB),
      appBar: AppBar(
        title: const Text('Students'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Student'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormPage()),
          );
        },
      ),
      body: StreamBuilder<List<Students>>(
        stream: service.streamStudents(),
        builder: (context, snapshot) {
          // 1) Load ho raha hai
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2) Error aaya
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text('Error: ${snapshot.error}'),
              ),
            );
          }

          final students = snapshot.data ?? [];

          // 3) List khali hai
          if (students.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No Data Found',
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                ],
              ),
            );
          }

          // 4) Data hai: list dikhao
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
            itemCount: students.length,
            itemBuilder: (context, index) {
              final s = students[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                color: Colors.white,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  isThreeLine: true,
                  leading: CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.deepPurple.shade100,
                    foregroundColor: Colors.deepPurple,
                    child: Text(
                      s.name.isNotEmpty ? s.name[0].toUpperCase() : '?',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    s.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${s.course}  •  ${s.city}'),
                      Text(s.email),
                      Text('${s.phone}  •  Age: ${s.age}'),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _confirmDelete(context, service, s),
                  ),
                  // TAP: form kholo, poora student saath bhejo (autofill)
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FormPage(student: s)),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
