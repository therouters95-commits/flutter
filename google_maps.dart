//Add this in pubspec.yaml file to include the url_launcher package:
// dependencies:
//   flutter:
//     sdk: flutter
//   url_launcher: ^6.2.5

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapPage(),
    );
  }
}

class MapPage extends StatefulWidget {
  @override
  _MapPageState createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  TextEditingController pickupController = TextEditingController();
  TextEditingController destinationController = TextEditingController();

  // Function to open Google Maps
  void openMap() async {
    String pickup = pickupController.text;
    String destination = destinationController.text;

    if (pickup.isEmpty || destination.isEmpty) return;

    // Google Maps URL
    String url =
        "https://www.google.com/maps/dir/?api=1&origin=$pickup&destination=$destination";

    Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      print("Could not launch map");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Google Maps Direction"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Pickup Field
            TextField(
              controller: pickupController,
              decoration: InputDecoration(
                labelText: "Enter Pickup Location",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // Destination Field
            TextField(
              controller: destinationController,
              decoration: InputDecoration(
                labelText: "Enter Destination",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Button
            ElevatedButton(
              onPressed: openMap,
              child: Text("Get Directions"),
            ),
          ],
        ),
      ),
    );
  }
}