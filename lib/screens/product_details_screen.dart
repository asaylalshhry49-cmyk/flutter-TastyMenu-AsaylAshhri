import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/cart_screen.dart';
class ProductDetailsScreen extends StatelessWidget {
  final String productName;
  final String productPrice;

  const ProductDetailsScreen({
    super.key,
    required this.productName,
    required this.productPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              productName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              productPrice,
              style: const TextStyle(
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  CartScreen(
                      itemName: productName,
                      itemPrice: productPrice,
                    ),
                  ),
                );
              },
              child: const Text("Add To Cart"),
            ),
          ],
        ),
      ),
    );
  }
}