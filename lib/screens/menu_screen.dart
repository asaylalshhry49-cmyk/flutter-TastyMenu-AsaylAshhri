import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/product_details_screen.dart';
import 'cart_screen.dart'; 
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Burger Menu"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(
                    itemName: "Classic Burger",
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
            title: Text("Classic Burger"),
            subtitle: Text("25 SAR"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Class Burger",
                    productPrice: "25 SAR",
                 ),
                ), 
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Chicken Burger"),
            subtitle: Text("22 SAR"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Chicken Burger",
                    productPrice: "22 SAR",
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text("Double Burger"),
            subtitle: Text("30 SAR"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductDetailsScreen(
                    productName: "Doyble Burger",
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