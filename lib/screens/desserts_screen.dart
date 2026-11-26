import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart'; 
class DessertsScreen extends StatelessWidget {
  const DessertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dessert Menu"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(
                    itemName: "Ice Cream",
                    itemPrice: "25 SAR",
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Ice cream"),
            subtitle: Text("25 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Ice Cream",
                    productPrice: "25 SAR",
                 ),
                ), 
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Tiramisu"),
            subtitle: Text("22 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Tiramisu",
                    productPrice: "22 SAR",
                 ),
                ), 
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Chocolate cake"),
            subtitle: Text("30 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Chocolate cake",
                    productPrice: "30 SAR",
                 ),
                ), 
              );
            },
          ),
        ],
      ),
    );
  }
}