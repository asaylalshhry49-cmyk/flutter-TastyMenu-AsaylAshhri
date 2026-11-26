import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart'; 
class DrinkScreen extends StatelessWidget {
  const DrinkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Drink menu"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(
                    itemName: "Pepsi",
                    itemPrice: "15 ASR",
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
            title: Text("Pepsi"),
            subtitle: Text("15 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Pepsi",
                    productPrice: "15 SAR",
                 ),
                ), 
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("7-Up"),
            subtitle: Text("15 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "7-Up",
                    productPrice: "15 SAR",
                 ),
                ), 
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Water"),
            subtitle: Text("5 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Water",
                    productPrice: "5 SAR",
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