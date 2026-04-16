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
  await Hive.openBox('books');

  runApp(MyApp());
}

class Book {
  String title, author, category;

  Book(this.title, this.author, this.category);

  Map<String, dynamic> toMap() => {
    'title': title,
    'author': author,
    'category': category,
  };

  factory Book.fromMap(Map map) =>
      Book(map['title'], map['author'], map['category']);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LibraryScreen(),
    );
  }
}

class LibraryScreen extends StatefulWidget {
  @override
  _LibraryScreenState createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final box = Hive.box('books');

  List<Book> books = [];

  final t = TextEditingController();
  final a = TextEditingController();
  final c = TextEditingController();

  int? editIndex;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() {
    books = box.values
        .map((e) => Book.fromMap(Map<String, dynamic>.from(e)))
        .toList();
    setState(() {});
  }

  void save() {
    if (t.text.isEmpty || a.text.isEmpty || c.text.isEmpty) return;

    Book b = Book(t.text, a.text, c.text);

    if (editIndex == null) {
      box.add(b.toMap());
    } else {
      box.putAt(editIndex!, b.toMap());
      editIndex = null;
    }

    t.clear();
    a.clear();
    c.clear();

    load();
  }

  void edit(int i) {
    editIndex = i;
    t.text = books[i].title;
    a.text = books[i].author;
    c.text = books[i].category;
  }

  // 🔴 DELETE FUNCTION
  void delete(int i) {
    box.deleteAt(i);
    load();
  }

  // 🔹 CONFIRM DELETE (optional but better)
  void confirmDelete(int i) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Delete Book"),
        content: Text("Are you sure?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              delete(i);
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
      appBar: AppBar(title: Text("Library Manager (Hive)")),

      body: Column(
        children: [

          // INPUT
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(controller: t, decoration: InputDecoration(labelText: "Title")),
                TextField(controller: a, decoration: InputDecoration(labelText: "Author")),
                TextField(controller: c, decoration: InputDecoration(labelText: "Category")),

                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: save,
                  child: Text(editIndex == null ? "Add" : "Update"),
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: ListView.builder(
              itemCount: books.length,
              itemBuilder: (_, i) {
                return Card(
                  child: ListTile(
                    title: Text(books[i].title),
                    subtitle:
                    Text("${books[i].author} | ${books[i].category}"),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () => edit(i),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => confirmDelete(i), // 👈 here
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