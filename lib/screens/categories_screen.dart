import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/pizza_screen.dart';
import'menu_screen.dart';
import'drink_screen.dart';
import'desserts_screen.dart';
import 'search_screen.dart';
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        backgroundColor: Colors.orange,
      ),
      body: ListView(
        children: [
           ListTile(
  leading: const Icon(Icons.search),
  title: const Text("Search"),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SearchScreen(),
      ),
    );
  },
),         
          ListTile(
            leading: const Icon( Icons.lunch_dining),
            title: const Text("Burger"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MenuScreen(),
              
                ),
              );
            },
          ),
        
          ListTile(
            leading: Icon(Icons.local_pizza),
            title: Text("Pizza"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                builder: (context) => const
                PizzaScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.local_drink),
            title: Text("Drinks"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const
                  DrinkScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.cake),
            title: Text("Desserts"),
            onTap:() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:(context) => DessertsScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}