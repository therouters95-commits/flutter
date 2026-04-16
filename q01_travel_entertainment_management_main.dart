import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const TravelEntertainmentApp());

class TravelEntertainmentApp extends StatelessWidget {
  const TravelEntertainmentApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const TravelEntertainmentPage());
  }
}

class TravelEntertainmentPage extends StatefulWidget {
  const TravelEntertainmentPage({super.key});
  @override
  State<TravelEntertainmentPage> createState() => _TravelEntertainmentPageState();
}

class _TravelEntertainmentPageState extends State<TravelEntertainmentPage> {
  final List<Map<String, dynamic>> movies = [
    {'title': 'Inception', 'rating': 4.5},
    {'title': 'Interstellar', 'rating': 4.8},
    {'title': 'Avatar', 'rating': 4.0},
  ];
  final List<String> destinations = ['Ooty', 'Goa', 'Mysore', 'Pondicherry'];
  int destinationIndex = 0;
  double distanceKm = 120;
  double travellers = 2;
  double hotelCost = 3000;
  double foodCost = 1200;
  double miscCost = 500;

  double get totalCost => distanceKm * 6 + hotelCost + foodCost + miscCost + travellers * 250;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel & Entertainment Management')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Movie Rating', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ...movies.map((movie) => Card(
                child: ListTile(
                  title: Text(movie['title'] as String),
                  subtitle: Row(
                    children: List.generate(5, (index) {
                      final rating = movie['rating'] as double;
                      return Icon(index < rating.round() ? Icons.star : Icons.star_border, color: Colors.amber);
                    }),
                  ),
                  trailing: Text((movie['rating'] as double).toStringAsFixed(1)),
                ),
              )),
          const SizedBox(height: 16),
          const Text('Travel Cost Calculator', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('Distance: ${distanceKm.toStringAsFixed(0)} km'),
          Slider(value: distanceKm, min: 10, max: 1000, onChanged: (v) => setState(() => distanceKm = v)),
          Text('Travellers: ${travellers.toStringAsFixed(0)}'),
          Slider(value: travellers, min: 1, max: 10, divisions: 9, onChanged: (v) => setState(() => travellers = v)),
          Text('Hotel Cost: ₹${hotelCost.toStringAsFixed(0)}'),
          Slider(value: hotelCost, min: 1000, max: 10000, onChanged: (v) => setState(() => hotelCost = v)),
          Text('Food Cost: ₹${foodCost.toStringAsFixed(0)}'),
          Slider(value: foodCost, min: 500, max: 5000, onChanged: (v) => setState(() => foodCost = v)),
          Text('Misc Cost: ₹${miscCost.toStringAsFixed(0)}'),
          Slider(value: miscCost, min: 100, max: 3000, onChanged: (v) => setState(() => miscCost = v)),
          Card(child: ListTile(title: const Text('Estimated Total Cost'), subtitle: Text('₹${totalCost.toStringAsFixed(2)}'))),
          const SizedBox(height: 16),
          const Text('Swipe Widget', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          GestureDetector(
            onHorizontalDragEnd: (details) {
              setState(() {
                if ((details.primaryVelocity ?? 0) < 0) {
                  destinationIndex = (destinationIndex + 1) % destinations.length;
                } else {
                  destinationIndex = (destinationIndex - 1 + destinations.length) % destinations.length;
                }
              });
            },
            child: Container(
              height: 160,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.blue.shade100, borderRadius: BorderRadius.circular(20)),
              child: Text(destinations[destinationIndex], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
