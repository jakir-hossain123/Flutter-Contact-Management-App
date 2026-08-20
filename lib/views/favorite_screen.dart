import 'package:flutter/material.dart';
import '../controllers/contact_controller.dart';
import '../widgets/contact_tile.dart';
import 'contact_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final ContactController _controller = ContactController();

  @override
  void initState() {
    super.initState();
    _controller.loadFavoriteContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          if (_controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (_controller.contacts.isEmpty) {
            return const Center(child: Text('No favorite contacts yet.'));
          }

          return ListView.builder(
            itemCount: _controller.contacts.length,
            itemBuilder: (context, index) {
              final contact = _controller.contacts[index];
              return ContactTile(
                contact: contact,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ContactDetailScreen(
                        contact: contact,
                        controller: _controller,
                      ),
                    ),
                  ).then((_) => _controller.loadFavoriteContacts());
                },
                onFavoriteToggle: () async {
                  await _controller.toggleFavorite(contact);
                  _controller.loadFavoriteContacts();
                },
              );
            },
          );
        },
      ),
    );
  }
}