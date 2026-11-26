import 'package:flutter/material.dart';
import 'package:job_hive/features/saved/models/saved_data.dart';

class SavedView extends StatelessWidget {
  SavedView({super.key});

  final List<SavedData> jobList = [
    SavedData(jobTitle: "Software Enginner", company: "Flipkart"),
    SavedData(jobTitle: "Software Enginner", company: "Amazon"),
    SavedData(jobTitle: "Mobile Developer ", company: "Flipkart"),
    SavedData(jobTitle: "Data Analyt Enginner", company: "Microsoft"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Saved Jobs")),
      body: ListView.builder(
        itemBuilder: (BuildContext context, int index) {
          final data = jobList[index];
          return ListTile(
            title: Text(data.company),
            subtitle: Text(data.jobTitle),
          );
        },
        itemCount: jobList.length,
      ),
    );
  }
}
