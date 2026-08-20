import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/contact_model.dart';

class ContactController extends ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<Contact> _contacts = [];
  bool _isLoading = false;

  List<Contact> get contacts => _contacts;
  bool get isLoading => _isLoading;

  // Fetch all contacts
  Future<void> loadContacts() async {
    _isLoading = true;
    notifyListeners();

    _contacts = await _dbHelper.getAllContacts();

    _isLoading = false;
    notifyListeners();
  }

  // Add Contact
  Future<void> addContact(Contact contact) async {
    await _dbHelper.insertContact(contact);
    await loadContacts();
  }

  // Update Contact
  Future<void> updateContact(Contact contact) async {
    await _dbHelper.updateContact(contact);
    await loadContacts();
  }

  // Delete Contact
  Future<void> deleteContact(int id) async {
    await _dbHelper.deleteContact(id);
    await loadContacts();
  }

  // Search Contacts
  Future<void> searchContacts(String query) async {
    if (query.trim().isEmpty) {
      await loadContacts();
      return;
    }
    _contacts = await _dbHelper.searchContacts(query);
    notifyListeners();
  }

  // Toggle Favorite
  Future<void> toggleFavorite(Contact contact) async {
    final updatedContact = Contact(
      id: contact.id,
      name: contact.name,
      phone: contact.phone,
      email: contact.email,
      address: contact.address,
      isFavorite: !contact.isFavorite,
    );
    await _dbHelper.updateContact(updatedContact);
    await loadContacts();
  }

  // Get Favorite Contacts
  Future<void> loadFavoriteContacts() async {
    _isLoading = true;
    notifyListeners();

    _contacts = await _dbHelper.getFavoriteContacts();

    _isLoading = false;
    notifyListeners();
  }
}