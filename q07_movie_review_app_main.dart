
import 'package:flutter/material.dart';

void main() => runApp(const MovieReviewApp());

class MovieReviewApp extends StatelessWidget {
  const MovieReviewApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const MovieReviewPage());
  }
}

class MovieReviewPage extends StatefulWidget {
  const MovieReviewPage({super.key});
  @override
  State<MovieReviewPage> createState() => _MovieReviewPageState();
}

class _MovieReviewPageState extends State<MovieReviewPage> {
  int rating = 3;

  Color get backgroundColor {
    if (rating >= 4) return Colors.green.shade200;
    if (rating == 3) return Colors.orange.shade200;
    return Colors.red.shade200;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(title: const Text('Movie Review App')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 180,
                  width: 130,
                  decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.movie, size: 72),
                ),
                const SizedBox(height: 12),
                const Text('Interstellar', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const Text('Genre: Sci-Fi'),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      icon: Icon(index < rating ? Icons.star : Icons.star_border, color: Colors.amber),
                      onPressed: () => setState(() => rating = index + 1),
                    );
                  }),
                ),
                Text('Your Rating: $rating')
              ],
            ),
          ),
        ),
      ),
    );
  }
}
