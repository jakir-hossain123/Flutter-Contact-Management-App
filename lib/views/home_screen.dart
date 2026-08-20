import 'package:flutter/material.dart';
import '../controllers/contact_controller.dart';
import '../widgets/contact_tile.dart';
import '../widgets/custom_drawer.dart';
import 'contact_details_screen.dart';
import 'contact_screeen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ContactController _controller = ContactController();
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.loadContacts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: _isSearching
            ? TextField(
          controller: _searchController,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Search contacts...',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          onChanged: (query) => _controller.searchContacts(query),
        )
            : const Text('My Contacts'),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                  _controller.loadContacts();
                }
              });
            },
          ),
        ],
      ),
      drawer: const CustomDrawer(),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          if (_controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (_controller.contacts.isEmpty) {
            return Center(
              child: SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset('assets/contacts.png', width: 170, height: 160),
                    const SizedBox(height: 44),
                    const Text('No contacts yet', style: TextStyle(fontSize: 20, color: Colors.black87,fontWeight: FontWeight.w700)),
                    const Text('Add your first contact by tapping \n            the + button below.',
                        style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            itemCount: _controller.contacts.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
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
                  ).then((_) => _controller.loadContacts());
                },
                onFavoriteToggle: () => _controller.toggleFavorite(contact),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEditContactScreen(controller: _controller),
            ),
          ).then((_) => _controller.loadContacts());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}