import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_firebase_check/firebase_assingment.dart/formpage.dart';
import 'package:flutter_firebase_check/firebase_options.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: FormPage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Future<void> readStudent() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('Student')
        .get();

    print('Docoment ki count ${snapshot.docs.length}');

    for (final doc in snapshot.docs) {
      print('ID   : ${doc.id}');
      print('Data : ${doc.data()}');
    }
  }

  Future<void> addStudent() async {
    try {
      await FirebaseFirestore.instance.collection('Student').add({
        'name': 'Noman',
        'age': 22,
      });

      print('Data Add Hogaya');
    } catch (e) {
      print('Error ${e}');
    }
  }

  Future<void> updateStudent() async {
    try {
      await FirebaseFirestore.instance
          .collection('Student')
          .doc('ZqiJt1FNRURunAvxvPTK')
          .update({'age': 30});

      print('Update ho gaya!');
    } catch (e) {
      print('Error ${e}');
    }
  }

  Future<void> delStudent() async {
    try {
      await FirebaseFirestore.instance
          .collection('Student')
          .doc('KPUna7eI9Auz40arY07P')
          .delete();

      print('Data Delete hogaya ');
    } catch (e) {
      print('Error ${e}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent,
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            delStudent();
          },
          child: Text('Add Students'),
        ),
      ),
    );
  }
}
