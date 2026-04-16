// ADD DEPENDENCIES
// dependencies:
  // sqflite: ^2.3.0
  // path: ^1.9.0
//
// Run:
//
// flutter pub get


import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() {
  runApp(MyApp());
}

// ================== MODEL ==================
class Customer {
  int? id;
  String name;
  int age;
  String phone;

  Customer({this.id, required this.name, required this.age, required this.phone});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'phone': phone,
    };
  }

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      phone: map['phone'],
    );
  }
}

// ================== DATABASE ==================
class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'customer.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE customers(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            age INTEGER,
            phone TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertCustomer(Customer c) async {
    final db = await database;
    await db.insert('customers', c.toMap());
  }

  Future<List<Customer>> getCustomers() async {
    final db = await database;
    final maps = await db.query('customers');
    return maps.map((e) => Customer.fromMap(e)).toList();
  }

  Future<void> updateCustomer(Customer c) async {
    final db = await database;
    await db.update('customers', c.toMap(),
        where: 'id=?', whereArgs: [c.id]);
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
  final DBHelper dbHelper = DBHelper();

  List<Customer> customers = [];

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final phoneController = TextEditingController();

  Customer? editingCustomer;

  @override
  void initState() {
    super.initState();
    loadCustomers();
  }

  Future<void> loadCustomers() async {
    customers = await dbHelper.getCustomers();
    setState(() {});
  }

  void saveCustomer() async {
    String name = nameController.text;
    int age = int.parse(ageController.text);
    String phone = phoneController.text;

    if (editingCustomer == null) {
      await dbHelper.insertCustomer(
        Customer(name: name, age: age, phone: phone),
      );
    } else {
      await dbHelper.updateCustomer(
        Customer(id: editingCustomer!.id, name: name, age: age, phone: phone),
      );
      editingCustomer = null;
    }

    nameController.clear();
    ageController.clear();
    phoneController.clear();

    loadCustomers();
  }

  void editCustomer(Customer c) {
    editingCustomer = c;
    nameController.text = c.name;
    ageController.text = c.age.toString();
    phoneController.text = c.phone;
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
                  child: Text(editingCustomer == null ? "Add Customer" : "Update Customer"),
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
                    trailing: IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () => editCustomer(c),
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