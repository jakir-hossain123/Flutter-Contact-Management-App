import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import '../controllers/contact_controller.dart';
import 'add_contact_details_screen.dart';

class ContactDetailScreen extends StatefulWidget {
  final Contact contact;
  final ContactController controller;

  const ContactDetailScreen({
    super.key,
    required this.contact,
    required this.controller,
  });

  @override
  State<ContactDetailScreen> createState() => _ContactDetailScreenState();
}

class _ContactDetailScreenState extends State<ContactDetailScreen> {
  late Contact _currentContact;

  @override
  void initState() {
    super.initState();
    _currentContact = widget.contact;
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Contact'),
        content: Text('Are you sure you want to delete ${_currentContact.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await widget.controller.deleteContact(_currentContact.id!);
              if (context.mounted) {
                Navigator.pop(ctx);
                Navigator.pop(context);
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final initials = _currentContact.name.isNotEmpty
        ? _currentContact.name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
        : '?';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Details'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final updatedContact = await Navigator.push<Contact>(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditContactScreen(
                    controller: widget.controller,
                    contact: _currentContact,
                  ),
                ),
              );

              if (updatedContact != null) {
                setState(() {
                  _currentContact = updatedContact;
                });
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.indigo,
              child: Text(
                initials,
                style: const TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _currentContact.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.indigo),
              title: Text(_currentContact.phone),
              subtitle: const Text('Mobile'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.email, color: Colors.indigo),
              title: Text(_currentContact.email),
              subtitle: const Text('Email'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.indigo),
              title: Text(_currentContact.address),
              subtitle: const Text('Address'),
            ),
          ],
        ),
      ),
    );
  }
}