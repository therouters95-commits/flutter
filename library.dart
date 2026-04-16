// dependencies:
// sqflite: ^2.3.0
// path: ^1.9.0
// flutter:
// sdk: flutter

import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() => runApp(MyApp());

class Book {
  int? id;
  String title, author, category;

  Book({this.id, required this.title, required this.author, required this.category});

  Map<String, dynamic> toMap() =>
      {'id': id, 'title': title, 'author': author, 'category': category};

  factory Book.fromMap(Map<String, dynamic> map) =>
      Book(id: map['id'], title: map['title'], author: map['author'], category: map['category']);
}

// ================= DATABASE =================
class DBHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await openDatabase(
      join(await getDatabasesPath(), 'library.db'),
      version: 1,
      onCreate: (db, v) async {
        await db.execute('''
          CREATE TABLE books(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            author TEXT,
            category TEXT)
        ''');
      },
    );
    return _db!;
  }

  Future<void> insert(Book b) async {
    final database = await db;
    await database.insert('books', b.toMap());
  }

  Future<List<Book>> getAll() async {
    final database = await db;
    final data = await database.query('books');
    return data.map((e) => Book.fromMap(e)).toList();
  }

  Future<void> update(Book b) async {
    final database = await db;
    await database.update('books', b.toMap(), where: 'id=?', whereArgs: [b.id]);
  }

  Future<void> delete(int id) async {
    final database = await db;
    await database.delete('books', where: 'id=?', whereArgs: [id]);
  }
}

// ================= UI =================
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LibraryScreen(), debugShowCheckedModeBanner: false);
  }
}

class LibraryScreen extends StatefulWidget {
  @override
  _LibraryScreenState createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final db = DBHelper();
  List<Book> books = [];

  final t = TextEditingController();
  final a = TextEditingController();
  final c = TextEditingController();

  Book? editing;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    books = await db.getAll();
    setState(() {});
  }

  void save() async {
    if (editing == null) {
      await db.insert(Book(title: t.text, author: a.text, category: c.text));
    } else {
      await db.update(Book(id: editing!.id, title: t.text, author: a.text, category: c.text));
      editing = null;
    }
    t.clear(); a.clear(); c.clear();
    load();
  }

  void edit(Book b) {
    editing = b;
    t.text = b.title;
    a.text = b.author;
    c.text = b.category;
  }

  void delete(int id) async {
    await db.delete(id);
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Library Manager")),

      body: Column(
        children: [

          // 🔽 INPUT
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(controller: t, decoration: InputDecoration(labelText: "Title")),
                TextField(controller: a, decoration: InputDecoration(labelText: "Author")),
                TextField(controller: c, decoration: InputDecoration(labelText: "Category")),

                ElevatedButton(onPressed: save, child: Text(editing==null?"Add":"Update")),
              ],
            ),
          ),

          // 🔽 LIST
          Expanded(
            child: ListView.builder(
              itemCount: books.length,
              itemBuilder: (_, i) {
                final b = books[i];
                return Card(
                  child: ListTile(
                    title: Text(b.title),
                    subtitle: Text("${b.author} | ${b.category}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: Icon(Icons.edit), onPressed: ()=>edit(b)),
                        IconButton(icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: ()=>delete(b.id!)),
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







// without db
//
// import 'package:flutter/material.dart';
//
// void main() => runApp(MyApp());
//
// class Book {
//   String title, author, category;
//   Book(this.title, this.author, this.category);
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: LibraryScreen(), debugShowCheckedModeBanner: false);
//   }
// }
//
// class LibraryScreen extends StatefulWidget {
//   @override
//   _LibraryScreenState createState() => _LibraryScreenState();
// }
//
// class _LibraryScreenState extends State<LibraryScreen> {
//   List<Book> books = [];
//
//   final t = TextEditingController();
//   final a = TextEditingController();
//   final c = TextEditingController();
//
//   int? editIndex;
//
//   void save() {
//     if (editIndex == null) {
//       books.add(Book(t.text, a.text, c.text));
//     } else {
//       books[editIndex!] = Book(t.text, a.text, c.text);
//       editIndex = null;
//     }
//     t.clear(); a.clear(); c.clear();
//     setState(() {});
//   }
//
//   void edit(int i) {
//     editIndex = i;
//     t.text = books[i].title;
//     a.text = books[i].author;
//     c.text = books[i].category;
//   }
//
//   void delete(int i) {
//     books.removeAt(i);
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Library Manager")),
//
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(10),
//             child: Column(
//               children: [
//                 TextField(controller: t, decoration: InputDecoration(labelText: "Title")),
//                 TextField(controller: a, decoration: InputDecoration(labelText: "Author")),
//                 TextField(controller: c, decoration: InputDecoration(labelText: "Category")),
//                 ElevatedButton(onPressed: save, child: Text(editIndex==null?"Add":"Update")),
//               ],
//             ),
//           ),
//
//           Expanded(
//             child: ListView.builder(
//               itemCount: books.length,
//               itemBuilder: (_, i) {
//                 return ListTile(
//                   title: Text(books[i].title),
//                   subtitle: Text(books[i].author),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       IconButton(icon: Icon(Icons.edit), onPressed: ()=>edit(i)),
//                       IconButton(icon: Icon(Icons.delete), onPressed: ()=>delete(i)),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }