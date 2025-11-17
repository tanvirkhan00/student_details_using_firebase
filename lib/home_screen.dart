import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Future<void> _getStudentsInfo() async {
    final snapshots = await FirebaseFirestore.instance.collection('students').get();
    for (QueryDocumentSnapshot<Map<String,dynamic>> doc in snapshots.docs) {

    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text('Student Information'),
      ),
      body: ListView.builder(
        itemCount: 5,
          itemBuilder: (context, index) {
          return  Card(
            margin: EdgeInsets.all(10),
            elevation: 5,
            child: ListTile(
              title: Text('Tanvir'),
              subtitle: Text('Flutter Development'),
              trailing: Text('3'),
            ),
          );
          }),
    );
  }
}
