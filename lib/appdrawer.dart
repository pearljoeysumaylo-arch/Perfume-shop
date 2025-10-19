import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
      
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.purple,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.store, color: Colors.purple, size: 30),
                ),
                SizedBox(height: 10),
                Text(
                  'Perfume House',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Find your scent',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

       
          ListTile(
            leading: const Icon(Icons.store, color: Colors.purple),
            title: const Text('Shop'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/shop'),
          ),
          ListTile(
            leading: const Icon(Icons.article, color: Colors.purple),
            title: const Text('Newsstand'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/news'),
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.purple),
            title: const Text('Profile'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/profile'),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart, color: Colors.purple),
            title: const Text('Cart'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/cart'),
          ),
        ],
      ),
    );
  }
}

