// ======================================================================//
// 1 Add Dependencies in pubspec.yaml:
//
// dependencies:
//   flutter:
//     sdk: flutter
//   google_maps_flutter: ^2.5.0
//   geolocator: ^10.1.0
//
// Then run:
// flutter pub get
//
// ----------------------------------------------------------------------
//
// 2️⃣ Android Setup (IMPORTANT)
//
// Go to:
// android/app/src/main/AndroidManifest.xml
//
// Add these OUTSIDE <application>:
//
// <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
// <uses-permission android:name="android.permission.INTERNET"/>
//
// Add this INSIDE <application>:
//
// <meta-data
//     android:name="com.google.android.geo.API_KEY"
//     android:value="YOUR_API_KEY"/>
//
//  Replace YOUR_API_KEY with your Google Maps API key
//
//
// Enable APIs (Google Cloud)
//
// Go to:
// https://console.cloud.google.com/
//
// Enable:
// ✔ Maps SDK for Android
//
// ⚠️ Places API NOT required here (we are using dummy data)
// This app uses DUMMY hotel data (no billing required)
// Google Places API is NOT used here



import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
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

  GoogleMapController? mapController;

  // 🔹 Default location (fallback)
  LatLng currentPosition = LatLng(13.0827, 80.2707);

  Set<Marker> markers = {};

  TextEditingController dateController = TextEditingController();
  String preference = "Budget";

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  // ✅ GET CURRENT LOCATION
  Future<void> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    currentPosition = LatLng(position.latitude, position.longitude);

    setState(() {
      markers.add(
        Marker(
          markerId: MarkerId("me"),
          position: currentPosition,
          infoWindow: InfoWindow(title: "You are here"),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );
    });

    mapController?.animateCamera(
      CameraUpdate.newLatLng(currentPosition),
    );
  }

  // ✅ DUMMY HOTEL SEARCH
  void searchHotels() {

    List<Map<String, dynamic>> fakeHotels = [
      {
        "name": "Hotel Paradise",
        "lat": currentPosition.latitude + 0.01,
        "lng": currentPosition.longitude + 0.01
      },
      {
        "name": "Grand Stay",
        "lat": currentPosition.latitude - 0.01,
        "lng": currentPosition.longitude - 0.01
      },
      {
        "name": "Budget Inn",
        "lat": currentPosition.latitude + 0.015,
        "lng": currentPosition.longitude - 0.01
      },
      {
        "name": "Luxury Suites",
        "lat": currentPosition.latitude - 0.015,
        "lng": currentPosition.longitude + 0.01
      },
    ];

    Set<Marker> hotelMarkers = {};

    for (var hotel in fakeHotels) {
      hotelMarkers.add(
        Marker(
          markerId: MarkerId(hotel["name"]),
          position: LatLng(hotel["lat"], hotel["lng"]),
          infoWindow: InfoWindow(title: hotel["name"]),
        ),
      );
    }

    setState(() {
      markers.removeWhere((m) => m.markerId.value != "me");
      markers.addAll(hotelMarkers);
    });
  }

  // ✅ DATE PICKER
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
      appBar: AppBar(title: Text("Hotel Finder")),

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

          // 🔽 MAP
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: currentPosition,
                zoom: 14,
              ),
              markers: markers,
              myLocationEnabled: true,
              onMapCreated: (controller) {
                mapController = controller;

                controller.animateCamera(
                  CameraUpdate.newLatLng(currentPosition),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}