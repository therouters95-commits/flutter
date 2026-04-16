import 'package:flutter/material.dart';

void main() => runApp(const BookstoreApp());

class BookstoreApp extends StatelessWidget {
  const BookstoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BookstorePage(),
    );
  }
}

class BookstorePage extends StatefulWidget {
  const BookstorePage({super.key});

  @override
  State<BookstorePage> createState() => _BookstorePageState();
}

class _BookstorePageState extends State<BookstorePage> {
  final List<Map<String, dynamic>> books = [
    {'title': 'Flutter Basics', 'category': 'Tech', 'price': 400},
    {'title': 'Clean Code', 'category': 'Tech', 'price': 550},
    {'title': 'The Alchemist', 'category': 'Fiction', 'price': 300},
    {'title': 'Atomic Habits', 'category': 'Self Help', 'price': 450},
  ];

  final Map<String, int> cart = {};
  final List<String> purchaseHistory = [];

  String searchQuery = '';
  String selectedCategory = 'All';

  double get subtotal {
    double sum = 0;
    for (final entry in cart.entries) {
      final book = books.firstWhere((b) => b['title'] == entry.key);
      sum += (book['price'] as int) * entry.value;
    }
    return sum;
  }

  double get gst => subtotal * 0.18;
  double get total => subtotal + gst;

  void showReceiptDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Digital Receipt'),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Bookstore Shopping Receipt',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...cart.entries.map((entry) {
                    final book = books.firstWhere(
                      (b) => b['title'] == entry.key,
                    );
                    final int price = book['price'] as int;
                    final int qty = entry.value;
                    final int itemTotal = price * qty;

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(entry.key),
                      subtitle: Text('Qty: $qty x ₹$price'),
                      trailing: Text('₹$itemTotal'),
                    );
                  }),
                  const Divider(),
                  Text('Subtotal: ₹${subtotal.toStringAsFixed(2)}'),
                  Text('GST (18%): ₹${gst.toStringAsFixed(2)}'),
                  Text(
                    'Final Total: ₹${total.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void generateReceipt() {
    if (cart.isEmpty) return;

    showReceiptDialog();

    setState(() {
      purchaseHistory.add('Receipt generated for ₹${total.toStringAsFixed(2)}');
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredBooks = books.where((book) {
      final titleMatch = (book['title'] as String).toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
      final categoryMatch =
          selectedCategory == 'All' || book['category'] == selectedCategory;
      return titleMatch && categoryMatch;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Bookstore Shopping Application')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: const InputDecoration(
              labelText: 'Search Book',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => setState(() => searchQuery = value),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Filter Category',
              border: OutlineInputBorder(),
            ),
            items: ['All', 'Tech', 'Fiction', 'Self Help']
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: (value) =>
                setState(() => selectedCategory = value ?? 'All'),
          ),
          const SizedBox(height: 12),
          ...filteredBooks.map(
            (book) => Card(
              child: ListTile(
                title: Text(book['title'] as String),
                subtitle: Text('${book['category']} - ₹${book['price']}'),
                trailing: IconButton(
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: () {
                    setState(() {
                      cart.update(
                        book['title'] as String,
                        (value) => value + 1,
                        ifAbsent: () => 1,
                      );
                    });
                  },
                ),
              ),
            ),
          ),
          const Divider(),
          const Text(
            'Cart',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          ...cart.entries.map(
            (entry) => ListTile(
              title: Text(entry.key),
              subtitle: Text('Quantity: ${entry.value}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () {
                      setState(() {
                        if (entry.value > 1) {
                          cart[entry.key] = entry.value - 1;
                        } else {
                          cart.remove(entry.key);
                        }
                      });
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () =>
                        setState(() => cart[entry.key] = entry.value + 1),
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('GST: ₹${gst.toStringAsFixed(2)}'),
              subtitle: Text(
                'Final Total Amount: ₹${total.toStringAsFixed(2)}',
              ),
            ),
          ),
          ElevatedButton(
            onPressed: cart.isEmpty ? null : generateReceipt,
            child: const Text('Generate Digital Receipt'),
          ),
          const SizedBox(height: 12),
          const Text(
            'Purchase History',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          ...purchaseHistory.map(
            (item) => ListTile(
              leading: const Icon(Icons.receipt_long),
              title: Text(item),
            ),
          ),
        ],
      ),
    );
  }
}
