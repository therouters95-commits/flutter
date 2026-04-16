import 'package:flutter/material.dart';

void main() {
  runApp(NotesApp());
}

class Note {
  String title;
  String content;

  Note({required this.title, required this.content});
}

class NotesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App',
      theme: ThemeData(primarySwatch: Colors.green),
      home: NotesListScreen(),
    );
  }
}

class NotesListScreen extends StatefulWidget {
  @override
  _NotesListScreenState createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  List<Note> notes = [];

  void addOrEditNote({Note? note, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NoteFormScreen(note: note),
      ),
    );

    if (result != null && result is Note) {
      setState(() {
        if (index == null) {
          notes.add(result);
        } else {
          notes[index] = result;
        }
      });
    }
  }

  void viewNote(Note note, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NoteDetailScreen(
          note: note,
          onEdit: () => addOrEditNote(note: note, index: index),
        ),
      ),
    );
  }

  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Notes")),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(notes[index].title),
            onTap: () => viewNote(notes[index], index),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => deleteNote(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addOrEditNote(),
        child: Icon(Icons.add),
      ),
    );
  }
}

class NoteFormScreen extends StatefulWidget {
  final Note? note;

  NoteFormScreen({this.note});

  @override
  _NoteFormScreenState createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();
    titleController =
        TextEditingController(text: widget.note?.title ?? "");
    contentController =
        TextEditingController(text: widget.note?.content ?? "");
  }

  void saveNote() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        Note(
          title: titleController.text,
          content: contentController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Add Note" : "Edit Note"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(labelText: "Title"),
                validator: (value) =>
                    value!.isEmpty ? "Enter title" : null,
              ),
              TextFormField(
                controller: contentController,
                decoration: InputDecoration(labelText: "Content"),
                maxLines: 5,
                validator: (value) =>
                    value!.isEmpty ? "Enter content" : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveNote,
                child: Text("Save Note"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NoteDetailScreen extends StatelessWidget {
  final Note note;
  final VoidCallback onEdit;

  NoteDetailScreen({required this.note, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(note.title),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: onEdit,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(note.content, style: TextStyle(fontSize: 18)),
      ),
    );
  }
}