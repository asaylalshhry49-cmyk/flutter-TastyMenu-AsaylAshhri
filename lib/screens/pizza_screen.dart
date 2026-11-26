import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart'; 
class PizzaScreen extends StatelessWidget {
  const PizzaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pizza Menu"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>  CartScreen(
                    itemName: "Margherita Pizza",
                    itemPrice: "25 SAR",
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children:  [
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Margherita Pizza"),
            subtitle: Text("25 SAR"), 
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Margherita Pizza",
                    productPrice: "25 SAR",
                 ),
                ), 
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Chicken Pizza"),
            subtitle: Text("22 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Chicken Pizza",
                    productPrice: "22 SAR",
                 ),
                ), 
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Pepperoni Pizza"),
            subtitle: Text("30 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Pepperoni Pizza",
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