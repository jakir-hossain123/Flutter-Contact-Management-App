import 'package:flutter/material.dart';

import '../views/favorite_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('My Contacts', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            accountEmail: Text('Manage your friends easily'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.people, size: 40, color: Colors.indigo),
            ),
            decoration: BoxDecoration(color: Colors.indigo),
          ),
          ListTile(
            leading: const Icon(Icons.contacts),
            title: const Text('My Contacts'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.star, color: Colors.amber),
            title: const Text('Favorites'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}