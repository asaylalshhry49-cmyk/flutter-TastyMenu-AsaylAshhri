import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<String> products = [
    "Classic Burger",
    "Chicken Burger",
    "Double Burger",
    "Margherita Pizza",
    "Chicken Pizza",
    "Pepsi",
    "Cola",
    "Ice Cream",
    "Cake",
  ];

  String searchText = "";

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((product) {
      return product.toLowerCase().contains(
        searchText.toLowerCase(),
      );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Products"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: "Search",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(filteredProducts[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}