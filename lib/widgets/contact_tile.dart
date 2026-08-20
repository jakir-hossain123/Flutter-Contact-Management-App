import 'package:flutter/material.dart';
import '../models/contact_model.dart';

class ContactTile extends StatelessWidget {
  final Contact contact;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const ContactTile({
    super.key,
    required this.contact,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {

    final initials = contact.name.isNotEmpty
        ? contact.name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
        : '?';

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: Text(initials, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      title: Text(contact.name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(contact.email, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
          Text(contact.phone, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
        ],
      ),
      trailing: IconButton(
        icon: Icon(
          contact.isFavorite ? Icons.star : Icons.star_border,
          color: contact.isFavorite ? Colors.amber : Colors.grey,
        ),
        onPressed: onFavoriteToggle,
      ),
    );
  }
}