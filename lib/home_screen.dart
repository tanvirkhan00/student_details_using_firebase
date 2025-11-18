import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<StudentInfo> _studentInfo = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text('Student Information'),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('students').snapshots(),
        builder: (context, snapshots) {
          if (snapshots.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshots.hasError) {
            return Center(child: Text(snapshots.error.toString()));
          } else if (snapshots.hasData) {
            _studentInfo.clear();
            for (QueryDocumentSnapshot<Map<String, dynamic>> doc
                in snapshots.data!.docs) {
              _studentInfo.add(
                StudentInfo(
                  id: doc.id,
                  name: doc.get('name'),
                  roll: doc.get('roll'),
                  course: doc.get('course'),
                ),
              );
            }
            return ListView.builder(
              itemCount: _studentInfo.length,
              itemBuilder: (context, index) {
                final studentInfo = _studentInfo[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  elevation: 5,
                  child: ListTile(
                    title: Text('Name: ${studentInfo.name}'),
                    subtitle: Text('Course Name: ${studentInfo.course}'),
                    trailing: Text('Roll: ${studentInfo.roll}'),
                  ),
                );
              },
            );
          }
          return SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        FirebaseFirestore.instance.collection('students').doc('student6').set({
            'name':'rifat',
            'roll': 12334,
            'course': 'EEE'
        });
      }, child: Icon(Icons.add),),
    );
  }
}

class StudentInfo {
  final String id;
  final String name;
  final int roll;
  final String course;

  StudentInfo({
    required this.id,
    required this.name,
    required this.roll,
    required this.course,
  });
}
