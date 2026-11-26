import 'package:flutter/material.dart';
import 'order_summry_screen.dart';
class CartScreen extends StatelessWidget {
  final String itemName;
  final String itemPrice;

  const CartScreen({
    super.key,
    required this.itemName,
    required this.itemPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        backgroundColor: Colors.orange,
      ),
      body: ListView(
        children:  [
          ListTile(
            title: Text(itemName),
            trailing: Text(itemPrice),
          ),
         
          Divider(),
          ListTile(
            title: Text(
              "Total",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Text(
                itemPrice,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>  OrderSummaryScreen(
                    itemName: itemName,
                    itemPrice: itemPrice,
                  ),
                ),
              );
            },
            child: const Text("ChecKout"),
          ),

        ],
      ),
    );
  }
}