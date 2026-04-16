
import 'package:flutter/material.dart';

void main() => runApp(const FoodDeliveryApp());

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const FoodDeliveryPage());
  }
}

class FoodDeliveryPage extends StatefulWidget {
  const FoodDeliveryPage({super.key});
  @override
  State<FoodDeliveryPage> createState() => _FoodDeliveryPageState();
}

class _FoodDeliveryPageState extends State<FoodDeliveryPage> {
  final List<String> statusList = ['Order Placed', 'Preparing', 'Out for Delivery', 'Delivered'];
  int statusIndex = 0;
  double mapZoom = 1.0;
  String lastOrder = 'Veg Burger Combo';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Food Delivery System with Gestures')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onDoubleTap: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Reordered: $lastOrder')));
              },
              onLongPress: () => setState(() => mapZoom = mapZoom == 1.0 ? 1.7 : 1.0),
              onHorizontalDragEnd: (_) => setState(() => statusIndex = (statusIndex + 1) % statusList.length),
              child: AnimatedScale(
                scale: mapZoom,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.delivery_dining, size: 64),
                      Text(lastOrder, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('Order Status: ${statusList[statusIndex]}'),
                      const SizedBox(height: 8),
                      const Text('Double tap to reorder | Hold to zoom map | Swipe for status')
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
