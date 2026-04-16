import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// 🔹 PRODUCT MODEL
class Product {
  final String name;
  final String description;
  final double price;

  Product(this.name, this.description, this.price);
}

// 🔹 SAMPLE DATA
Map<String, List<Product>> categories = {
  "Electronics": [
    Product("Laptop", "High performance laptop", 800),
    Product("Phone", "Latest smartphone", 600),
  ],
  "Clothing": [
    Product("T-Shirt", "Comfortable cotton t-shirt", 20),
    Product("Jeans", "Stylish denim jeans", 40),
  ],
  "Home Decor": [
    Product("Lamp", "Modern table lamp", 35),
    Product("Wall Art", "Beautiful wall painting", 50),
  ],
  "Beauty": [
    Product("Lipstick", "Long-lasting color", 15),
    Product("Perfume", "Luxury fragrance", 70),
  ],
  "Books": [
    Product("Novel", "Fiction bestseller", 10),
    Product("Cookbook", "Delicious recipes", 25),
  ],
};

// 🔹 HOME PAGE
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("E-Commerce")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: categories.keys.map((category) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CategoryPage(category: category),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  category,
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// 🔹 CATEGORY PAGE
class CategoryPage extends StatelessWidget {
  final String category;

  const CategoryPage({required this.category});

  @override
  Widget build(BuildContext context) {
    final products = categories[category]!;

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(product.name,
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("₹${product.price}"),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductPage(product: product),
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

// 🔹 PRODUCT PAGE
class ProductPage extends StatelessWidget {
  final Product product;

  const ProductPage({required this.product});

  void showBuyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Success"),
        content: Text("${product.name} bought successfully!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    style: TextStyle(
                        fontSize: 26, fontWeight: FontWeight.bold)),

                SizedBox(height: 10),

                Text(product.description,
                    style: TextStyle(fontSize: 18)),

                SizedBox(height: 20),

                Text("₹${product.price}",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green)),

                SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => showBuyDialog(context),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text("Buy Now"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}