import 'package:flutter_firebase_check/firebase_assingment.dart/list_page.dart';
import 'package:flutter_firebase_check/firebase_assingment.dart/student_model.dart';
import 'package:flutter_firebase_check/firebase_assingment.dart/student_service.dart';
import 'package:material_ui/material_ui.dart';

class FormPage extends StatefulWidget {
  // null = naya form, student hai = edit form
  final Students? student;

  const FormPage({super.key, this.student});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _service = StudentService();

  final _nameC = TextEditingController();
  final _emailC = TextEditingController();
  final _phoneC = TextEditingController();
  final _ageC = TextEditingController();
  final _cityC = TextEditingController();
  final _courseC = TextEditingController();

  bool _isSaving = false;

  // student mila hai to edit, warna naya
  bool get _isEdit => widget.student != null;

  @override
  void initState() {
    super.initState();
    // AUTOFILL: list se aaya hua data TextFields mein bhar do
    final s = widget.student;
    if (s != null) {
      _nameC.text = s.name;
      _emailC.text = s.email;
      _phoneC.text = s.phone;
      _ageC.text = s.age == 0 ? '' : s.age.toString();
      _cityC.text = s.city;
      _courseC.text = s.course;
    }
  }

  @override
  void dispose() {
    _nameC.dispose();
    _emailC.dispose();
    _phoneC.dispose();
    _ageC.dispose();
    _cityC.dispose();
    _courseC.dispose();
    super.dispose();
  }

  void _clearForm() {
    _nameC.clear();
    _emailC.clear();
    _phoneC.clear();
    _ageC.clear();
    _cityC.clear();
    _courseC.clear();
  }

  Future<void> _save() async {
    // Pehle sab fields check karo
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final student = Students(
        id: widget.student?.id, // edit mein purani ID, naye mein null
        name: _nameC.text.trim(),
        email: _emailC.text.trim(),
        phone: _phoneC.text.trim(),
        age: int.parse(_ageC.text.trim()), // validator pehle check kar chuka
        city: _cityC.text.trim(),
        course: _courseC.text.trim(),
      );

      if (_isEdit) {
        await _service.updateStudent(student);
      } else {
        await _service.addStudent(student);
      }

      // await ke baad check: page abhi screen par hai?
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEdit ? 'Student update ho gaya ✅' : 'Student save ho gaya ✅',
          ),
        ),
      );

      if (!_isEdit) _clearForm();

      if (Navigator.canPop(context)) {
        // list se aaye the -> wapas list par
        Navigator.pop(context);
      } else {
        // pehla page hai -> list page kholo
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ListPage()),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  // Ek jaisi shakal ki TextField banane wala helper
  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType type = TextInputType.text,
    TextInputAction action = TextInputAction.next,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        textInputAction: action,
        validator: validator,
        decoration: InputDecoration(
          isDense: true,
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F1FB),
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Student' : 'New Student'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          // Pehle page par list dekhne ka shortcut
          if (!Navigator.canPop(context))
            IconButton(
              icon: const Icon(Icons.list_alt),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ListPage()),
                );
              },
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.deepPurple.shade300],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    _isEdit ? Icons.edit : Icons.person_add,
                    color: Colors.white,
                    size: 36,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isEdit ? 'Edit The Student' : 'Add New Student',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Fill The Fields Below',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Form card
            Card(
              elevation: 2,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _field(
                        controller: _nameC,
                        label: 'Full Name',
                        icon: Icons.person,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Enter Your Name'
                            : null,
                      ),
                      _field(
                        controller: _emailC,
                        label: 'Email',
                        icon: Icons.email,
                        type: TextInputType.emailAddress,
                        validator: (v) {
                          final text = v?.trim() ?? '';
                          final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(text);
                          return ok ? null : 'Enter right email';
                        },
                      ),
                      _field(
                        controller: _phoneC,
                        label: 'Phone',
                        icon: Icons.phone,
                        type: TextInputType.phone,
                        validator: (v) {
                          final text = v?.trim() ?? '';
                          final ok = RegExp(r'^[0-9+\- ]{10,15}$')
                              .hasMatch(text);
                          return ok ? null : 'Enter right phone number';
                        },
                      ),
                      _field(
                        controller: _ageC,
                        label: 'Age',
                        icon: Icons.cake,
                        type: TextInputType.number,
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1 || n > 120) {
                            return 'age must between (1 to 120)';
                          }
                          return null;
                        },
                      ),
                      _field(
                        controller: _cityC,
                        label: 'City',
                        icon: Icons.location_city,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Enter City'
                            : null,
                      ),
                      _field(
                        controller: _courseC,
                        label: 'Course',
                        icon: Icons.school,
                        action: TextInputAction.done,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Course likho'
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Save / Update button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _isSaving ? null : _save,
                icon: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(_isEdit ? Icons.update : Icons.save),
                label: Text(
                  _isEdit ? 'Update' : 'Save',
                  style: const TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
