// in pubspec.yaml
// dependencies:
  // flutter:
    // sdk: flutter
  // flutter_map: ^6.1.0
  // latlong2: ^0.9.0
  // geolocator: ^10.1.0
  //
//in terminal
// flutter pub get



import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  LatLng currentPosition = LatLng(13.0827, 80.2707); // Chennai default
  List<Marker> markers = [];

  TextEditingController dateController = TextEditingController();
  String preference = "Budget";

  final MapController mapController = MapController();

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  // 🔹 GET LOCATION
  Future<void> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();

    Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    currentPosition = LatLng(pos.latitude, pos.longitude);

    setState(() {
      markers.add(
        Marker(
          point: currentPosition,
          width: 40,
          height: 40,
          child: Icon(Icons.location_on, color: Colors.blue, size: 40),
        ),
      );
    });

    mapController.move(currentPosition, 14);
  }

  // 🔹 DUMMY HOTEL MARKERS
  void searchHotels() {

    List<Map<String, dynamic>> fakeHotels = [
      {"name": "Hotel Paradise", "lat": currentPosition.latitude + 0.01, "lng": currentPosition.longitude + 0.01},
      {"name": "Grand Stay", "lat": currentPosition.latitude - 0.01, "lng": currentPosition.longitude - 0.01},
      {"name": "Budget Inn", "lat": currentPosition.latitude + 0.015, "lng": currentPosition.longitude - 0.01},
      {"name": "Luxury Suites", "lat": currentPosition.latitude - 0.015, "lng": currentPosition.longitude + 0.01},
    ];

    List<Marker> hotelMarkers = fakeHotels.map((hotel) {
      return Marker(
        point: LatLng(hotel["lat"], hotel["lng"]),
        width: 40,
        height: 40,
        child: Tooltip(
          message: hotel["name"],
          child: Icon(Icons.location_on, color: Colors.red, size: 40),
        ),
      );
    }).toList();

    setState(() {
      markers = [
        Marker(
          point: currentPosition,
          width: 40,
          height: 40,
          child: Icon(Icons.my_location, color: Colors.blue, size: 40),
        ),
        ...hotelMarkers
      ];
    });
  }

  // 🔹 DATE PICKER
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      dateController.text =
      "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hotel Finder (No API)")),

      body: Column(
        children: [

          // 🔽 SEARCH UI
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [

                TextField(
                  controller: dateController,
                  readOnly: true,
                  onTap: pickDate,
                  decoration: InputDecoration(
                    labelText: "Select Date",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  value: preference,
                  items: ["Budget", "Luxury", "Family"]
                      .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      preference = val!;
                    });
                  },
                  decoration: InputDecoration(
                    labelText: "Preference",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: searchHotels,
                  child: Text("Search Hotels"),
                ),
              ],
            ),
          ),

          // 🔽 MAP (OpenStreetMap)
          Expanded(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: currentPosition,
                initialZoom: 14,
              ),
              children: [

                // 🌍 MAP TILES (FREE)
                TileLayer(
                  urlTemplate:
                  "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                  userAgentPackageName: 'com.example.app',
                ),

                // 📍 MARKERS
                MarkerLayer(markers: markers),
              ],
            ),
          ),
        ],
      ),
    );
  }
}