import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  @override
  _PortfolioHomeState createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {

  final aboutKey = GlobalKey();
  final projectsKey = GlobalKey();
  final blogKey = GlobalKey();
  final contactKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  // 🔹 SECTION UI WITH CONTENT
  Widget buildSection({
    required String title,
    required String content,
    required GlobalKey key,
    required Color color,
  }) {
    return Container(
      key: key,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text(
            content,
            style: TextStyle(fontSize: 18, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget navButton(String text, GlobalKey key) {
    return TextButton(
      onPressed: () => scrollToSection(key),
      child: Text(text, style: TextStyle(color: Colors.black)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 🔹 NAVBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text("My Portfolio", style: TextStyle(color: Colors.black)),
        actions: [
          navButton("About", aboutKey),
          navButton("Projects", projectsKey),
          navButton("Blog", blogKey),
          navButton("Contact", contactKey),
        ],
      ),

      // 🔹 BODY
      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔹 ABOUT SECTION
            buildSection(
              title: "About Me",
              content:
              "Hello! I'm a passionate software engineering student with a strong interest in building real-world applications. "
                  "I enjoy working with Flutter, Python, and web technologies. "
                  "My goal is to develop scalable and impactful software solutions.\n\n"
                  "Skills:\n• Flutter\n• Python\n• Web Development\n• Data Structures",
              key: aboutKey,
              color: Colors.grey.shade200,
            ),

            // 🔹 PROJECTS SECTION
            buildSection(
              title: "Projects",
              content:
              "1. proj1 \n"
                  "- desc1\n\n"
                  "2. proj2\n"
                  "- Helps students find accommodations\n"
                  "- maps integration\n\n"
                  "3. proj 3\n"
                  "- tracking system\n"
                  "- GPS tracking",
              key: projectsKey,
              color: Colors.white,
            ),

            // 🔹 BLOG SECTION
            buildSection(
              title: "Blog",
              content:
              "• How I Built My First Flutter App\n"
                  "• Understanding Data Structures Easily\n"
                  "• Tips for Cracking Coding Interviews\n\n"
                  "I write about programming, problem-solving, and project building.",
              key: blogKey,
              color: Colors.grey.shade200,
            ),

            // 🔹 CONTACT SECTION
            buildSection(
              title: "Contact",
              content:
              "Email: yourname@email.com\n"
                  "GitHub: github.com/yourprofile\n"
                  "LinkedIn: linkedin.com/in/yourprofile\n\n"
                  "Feel free to reach out for collaboration or opportunities!",
              key: contactKey,
              color: Colors.white,
            ),

          ],
        ),
      ),
    );
  }
}