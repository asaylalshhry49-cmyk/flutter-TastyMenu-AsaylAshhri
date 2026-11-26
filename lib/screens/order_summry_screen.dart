import 'package:flutter/material.dart';

class OrderSummaryScreen extends StatelessWidget {
  final String itemName;
  final String itemPrice;

  const OrderSummaryScreen({
    super.key,
    required this.itemName,
    required this.itemPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Summary"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Your Order",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ListTile(
              title: Text(itemName),
              trailing: Text(itemPrice),
            ),

            const Divider(),

            ListTile(
              title: const Text(
                "Total",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Text(
                itemPrice,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Your order has been confirmed ✅",
                    ),
                  ),
                );
              },
              child: const Text("Confirm Order"),
            ),
          ],
        ),
      ),
    );
  }
}