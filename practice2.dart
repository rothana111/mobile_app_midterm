import 'package:flutter/material.dart';

void main() {
  runApp(const FoodMenuApp());
}

class FoodMenuApp extends StatelessWidget {
  const FoodMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Menu List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF1F8F0),
        fontFamily: 'Roboto',
      ),
      home: const FoodMenuScreen(),
    );
  }
}

class FoodItem {
  final String name;
  final double price;
  final IconData icon;
  bool isFavorite;

  FoodItem({
    required this.name,
    required this.price,
    required this.icon,
    this.isFavorite = false,
  });
}

class FoodMenuScreen extends StatefulWidget {
  const FoodMenuScreen({super.key});

  @override
  State<FoodMenuScreen> createState() => _FoodMenuScreenState();
}

class _FoodMenuScreenState extends State<FoodMenuScreen> {
  final List<FoodItem> foodItems = [
    FoodItem(name: 'Burger', price: 4.50, icon: Icons.lunch_dining),
    FoodItem(name: 'Pizza', price: 8.00, icon: Icons.local_pizza),
    FoodItem(name: 'Sushi', price: 9.50, icon: Icons.set_meal),
    FoodItem(name: 'Salad', price: 5.25, icon: Icons.eco),
    FoodItem(name: 'Fries', price: 3.00, icon: Icons.fastfood),
    FoodItem(name: 'Pasta', price: 7.75, icon: Icons.ramen_dining),
    FoodItem(name: 'Ice Cream', price: 3.50, icon: Icons.icecream),
    FoodItem(name: 'Tacos', price: 6.00, icon: Icons.local_dining),
    FoodItem(name: 'Donut', price: 2.50, icon: Icons.bakery_dining),
    FoodItem(name: 'Coffee', price: 4.00, icon: Icons.coffee),
  ];

  void _toggleFavorite(int index) {
    setState(() {
      foodItems[index].isFavorite = !foodItems[index].isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Food Menu List',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF2E7D32),
        elevation: 4,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        itemCount: foodItems.length,
        itemBuilder: (context, index) {
          final item = foodItems[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.icon,
                  color: const Color(0xFF2E7D32),
                  size: 28,
                ),
              ),
              title: Text(
                item.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  'Price: \$${item.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ),
              trailing: IconButton(
                icon: Icon(
                  item.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: item.isFavorite ? Colors.red : Colors.grey,
                  size: 26,
                ),
                onPressed: () => _toggleFavorite(index),
              ),
            ),
          );
        },
      ),
    );
  }
}