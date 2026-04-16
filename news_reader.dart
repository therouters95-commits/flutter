import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsListPage(),
    );
  }
}

// Sample News Data
List<Map<String, String>> newsList = [
  {
    "title": "Flutter 4.0 Released",
    "description": "Flutter 4.0 comes with improved performance and new widgets."
  },
  {
    "title": "AI is Transforming Tech",
    "description": "Artificial Intelligence is rapidly changing industries worldwide."
  },
  {
    "title": "SpaceX Launch Success",
    "description": "SpaceX successfully launched another rocket into orbit."
  },
  {
    "title": "New Smartphone Launched",
    "description": "A new smartphone with advanced features has been introduced."
  },
];


// 📄 News List Page
class NewsListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Headlines"),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(newsList[index]["title"]!),
              trailing: Icon(Icons.arrow_forward),
              
              // Navigate to detail page
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NewsDetailPage(
                      title: newsList[index]["title"]!,
                      description: newsList[index]["description"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}


// 📖 News Detail Page
class NewsDetailPage extends StatelessWidget {
  final String title;
  final String description;

  NewsDetailPage({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Detail"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Text(
              description,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}