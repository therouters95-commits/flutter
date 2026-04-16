import 'package:flutter/material.dart';

void main() {
  runApp(EmployeeApp());
}

class Employee {
  String name;
  String position;
  String salary;

  Employee({
    required this.name,
    required this.position,
    required this.salary,
  });
}

class EmployeeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Employee Manager',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: EmployeeListScreen(),
    );
  }
}

class EmployeeListScreen extends StatefulWidget {
  @override
  _EmployeeListScreenState createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  List<Employee> employees = [];

  void addOrEditEmployee({Employee? employee, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmployeeFormScreen(employee: employee),
      ),
    );

    if (result != null && result is Employee) {
      setState(() {
        if (index == null) {
          employees.add(result);
        } else {
          employees[index] = result;
        }
      });
    }
  }

  void deleteEmployee(int index) {
    setState(() {
      employees.removeAt(index);
    });
  }

  void viewEmployee(Employee employee, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmployeeDetailScreen(
          employee: employee,
          onEdit: () =>
              addOrEditEmployee(employee: employee, index: index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Employees")),
      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(employees[index].name),
            subtitle: Text(employees[index].position),
            onTap: () => viewEmployee(employees[index], index),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => deleteEmployee(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addOrEditEmployee(),
        child: Icon(Icons.add),
      ),
    );
  }
}

class EmployeeFormScreen extends StatefulWidget {
  final Employee? employee;

  EmployeeFormScreen({this.employee});

  @override
  _EmployeeFormScreenState createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends State<EmployeeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController positionController;
  late TextEditingController salaryController;

  @override
  void initState() {
    super.initState();
    nameController =
        TextEditingController(text: widget.employee?.name ?? "");
    positionController =
        TextEditingController(text: widget.employee?.position ?? "");
    salaryController =
        TextEditingController(text: widget.employee?.salary ?? "");
  }

  void saveEmployee() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        Employee(
          name: nameController.text,
          position: positionController.text,
          salary: salaryController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.employee == null ? "Add Employee" : "Edit Employee"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Name"),
                validator: (value) =>
                    value!.isEmpty ? "Enter name" : null,
              ),
              TextFormField(
                controller: positionController,
                decoration: InputDecoration(labelText: "Position"),
                validator: (value) =>
                    value!.isEmpty ? "Enter position" : null,
              ),
              TextFormField(
                controller: salaryController,
                decoration: InputDecoration(labelText: "Salary"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "Enter salary" : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveEmployee,
                child: Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmployeeDetailScreen extends StatelessWidget {
  final Employee employee;
  final VoidCallback onEdit;

  EmployeeDetailScreen({required this.employee, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(employee.name),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: onEdit,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${employee.name}", style: TextStyle(fontSize: 18)),
            Text("Position: ${employee.position}", style: TextStyle(fontSize: 18)),
            Text("Salary: ₹${employee.salary}", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}