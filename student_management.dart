import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentPage(),
    );
  }
}

class StudentPage extends StatefulWidget {
  @override
  _StudentPageState createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  List<Map<String, String>> students = [];

  TextEditingController nameController = TextEditingController();
  TextEditingController idController = TextEditingController();
  TextEditingController gradeController = TextEditingController();

  // Add Student
  void addStudent() {
    String name = nameController.text;
    String id = idController.text;
    String grade = gradeController.text;

    if (name.isEmpty || id.isEmpty || grade.isEmpty) return;

    setState(() {
      students.add({
        "name": name,
        "id": id,
        "grade": grade,
      });
    });

    nameController.clear();
    idController.clear();
    gradeController.clear();
  }

  // Edit Student
  void editStudent(int index) {
    nameController.text = students[index]["name"]!;
    idController.text = students[index]["id"]!;
    gradeController.text = students[index]["grade"]!;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: idController, decoration: InputDecoration(labelText: "ID")),
            TextField(controller: gradeController, decoration: InputDecoration(labelText: "Grade")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                students[index] = {
                  "name": nameController.text,
                  "id": idController.text,
                  "grade": gradeController.text,
                };
              });
              Navigator.pop(context);
              nameController.clear();
              idController.clear();
              gradeController.clear();
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }

  // View Student Details
  void viewStudent(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Student Details"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Name: ${students[index]["name"]}"),
            Text("ID: ${students[index]["id"]}"),
            Text("Grade: ${students[index]["grade"]}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Manager"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Input Section
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Student Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),

                TextField(
                  controller: idController,
                  decoration: InputDecoration(
                    labelText: "Student ID",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),

                TextField(
                  controller: gradeController,
                  decoration: InputDecoration(
                    labelText: "Grade",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: addStudent,
                  child: Text("Add Student"),
                ),
              ],
            ),
          ),

          // Student List
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(students[index]["name"]!),
                    subtitle: Text("ID: ${students[index]["id"]}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.visibility),
                          onPressed: () => viewStudent(index),
                        ),
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () => editStudent(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}