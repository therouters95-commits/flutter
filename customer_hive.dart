//1️⃣ Add dependencies
//dependencies:
//flutter:
//sdk: flutter
//hive: ^2.2.3
//hive_flutter: ^1.1.0
//
//Run:
//
//flutter pub get

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('customers');

  runApp(MyApp());
}

// ================== MODEL ==================
class Customer {
  String name;
  int age;
  String phone;

  Customer({required this.name, required this.age, required this.phone});

  Map<String, dynamic> toMap() {
    return {'name': name, 'age': age, 'phone': phone};
  }

  factory Customer.fromMap(Map map) {
    return Customer(name: map['name'], age: map['age'], phone: map['phone']);
  }
}

// ================== APP ==================
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CustomerScreen(),
    );
  }
}

class CustomerScreen extends StatefulWidget {
  @override
  _CustomerScreenState createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  final box = Hive.box('customers');

  List<Customer> customers = [];

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final phoneController = TextEditingController();

  int? editingIndex;

  @override
  void initState() {
    super.initState();
    loadCustomers();
  }

  void loadCustomers() {
    final data = box.values.toList();
    customers = data
        .map((e) => Customer.fromMap(Map<String, dynamic>.from(e)))
        .toList();
    setState(() {});
  }

  void saveCustomer() {
    String name = nameController.text;
    int age = int.parse(ageController.text);
    String phone = phoneController.text;

    Customer c = Customer(name: name, age: age, phone: phone);

    if (editingIndex == null) {
      box.add(c.toMap());
    } else {
      box.putAt(editingIndex!, c.toMap());
      editingIndex = null;
    }

    nameController.clear();
    ageController.clear();
    phoneController.clear();

    loadCustomers();
  }

  void editCustomer(int index) {
    final c = customers[index];
    editingIndex = index;

    nameController.text = c.name;
    ageController.text = c.age.toString();
    phoneController.text = c.phone;
  }

  void deleteCustomer(int index) {
    box.deleteAt(index);

    if (editingIndex == index) {
      editingIndex = null;
      nameController.clear();
      ageController.clear();
      phoneController.clear();
    }

    loadCustomers();
  }

  void confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Delete Customer"),
        content: Text("Are you sure you want to delete this customer?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              deleteCustomer(index);
              Navigator.pop(context);
            },
            child: Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Customer Manager")),

      body: Column(
        children: [
          // 🔽 INPUT FORM
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: "Name"),
                ),
                TextField(
                  controller: ageController,
                  decoration: InputDecoration(labelText: "Age"),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: phoneController,
                  decoration: InputDecoration(labelText: "Phone"),
                  keyboardType: TextInputType.phone,
                ),

                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: saveCustomer,
                  child: Text(
                    editingIndex == null ? "Add Customer" : "Update Customer",
                  ),
                ),
              ],
            ),
          ),

          // 🔽 CUSTOMER LIST
          Expanded(
            child: ListView.builder(
              itemCount: customers.length,
              itemBuilder: (context, index) {
                final c = customers[index];

                return Card(
                  child: ListTile(
                    title: Text(c.name),
                    subtitle: Text("Age: ${c.age}, Phone: ${c.phone}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () => editCustomer(index),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () => confirmDelete(index),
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
