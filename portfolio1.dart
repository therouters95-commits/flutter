import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

// 🎨 COLORS
const primaryColor = Color(0xFF4F46E5); // Indigo
const backgroundColor = Color(0xFFF9FAFB);
const cardColor = Colors.white;

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: backgroundColor,
      ),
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

  // 🔹 NAV BUTTON
  Widget navButton(String text, GlobalKey key) {
    return TextButton(
      onPressed: () => scrollToSection(key),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // 🔹 SECTION CARD UI
  Widget buildSection({
    required String title,
    required String content,
    required GlobalKey key,
  }) {
    return Container(
      key: key,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 60),

      child: Center(
        child: Container(
          width: 900,
          padding: EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                color: Colors.black12,
              ),
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),

              SizedBox(height: 20),

              Text(
                content,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 🔹 NAVBAR
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 2,
        title: Text(
          "My Portfolio",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          navButton("About", aboutKey),
          navButton("Projects", projectsKey),
          navButton("Blog", blogKey),
          navButton("Contact", contactKey),
          SizedBox(width: 20),
        ],
      ),

      // 🔹 BODY
      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔹 ABOUT
            buildSection(
              title: "About Me",
              content:
              "Hello! I'm a passionate software engineering student with a strong interest in building real-world applications.\n\n"
                  "Skills:\n• Flutter\n• Python\n• Web Development\n• Data Structures",
              key: aboutKey,
            ),

            SizedBox(height: 20),

            // 🔹 PROJECTS
            buildSection(
              title: "Projects",
              content:
              "1. Project 1\n- Description\n\n"
                  "2. Nammastay\n- PG finder with maps integration\n\n"
                  "3. BusConnect\n- GPS-based tracking system",
              key: projectsKey,
            ),

            SizedBox(height: 20),

            // 🔹 BLOG
            buildSection(
              title: "Blog",
              content:
              "• How I Built My First Flutter App\n"
                  "• Understanding Data Structures\n"
                  "• Coding Interview Tips",
              key: blogKey,
            ),

            SizedBox(height: 20),

            // 🔹 CONTACT
            buildSection(
              title: "Contact",
              content:
              "Email: yourname@email.com\n"
                  "GitHub: github.com/yourprofile\n"
                  "LinkedIn: linkedin.com/in/yourprofile",
              key: contactKey,
            ),

          ],
        ),
      ),
    );
  }
}