import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Contact {
  String id;
  String name;
  String phone;
  String email;

  Contact({required this.id, required this.name, required this.phone, required this.email});
}

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  final db = FirebaseFirestore.instance;
  List<Contact> contacts = [];

  Future<void> readContacts() async {
    contacts = [];
    QuerySnapshot<Map<String, dynamic>> event = await db.collection("contacts").get();
    contacts = event.docs
        .map((doc) =>
            Contact(id: doc.id, name: doc.data()['name'], phone: doc.data()['phone'], email: doc.data()['email']))
        .toList();
    /*
      for (var doc in event.docs) {
        Map<String, dynamic> data = doc.data();
        final contact = Contact(id: doc.id, name: data['name'], phone: data['phone'], email: data['email']);
        contacts.add(contact);
      }
     */

    setState(() {
      contacts;
    });
  }

  void createContact(String name, String phone, String email) {
    // Create a new contact
    final contact = <String, dynamic>{"name": name, "phone": phone, "email": email};
    // Add a new document with a generated ID
    db.collection("contacts").add(contact).then((DocumentReference doc) {
      if (kDebugMode) {
        print('DocumentSnapshot added with ID: ${doc.id}');
      }
    });

    //For Screen Update with latest data: REFRESH
    readContacts();
  }

  void updateContact(String id, String name, String phone, String email) async {
    // Update Contact
    final contact = <String, dynamic>{"name": name, "phone": phone, "email": email};
    await db.collection("contacts").doc(id).update(contact);

    //For Screen Update with latest data: REFRESH
    readContacts();
  }

  void deleteContact(String id) async {
    await db.collection("contacts").doc(id).delete();

    //For Screen Update with latest data: REFRESH
    readContacts();
  }

  void _showContactDialog({Contact? contact}) {
    final nameController = TextEditingController(text: contact?.name ?? '');
    final phoneController = TextEditingController(text: contact?.phone ?? '');
    final emailController = TextEditingController(text: contact?.email ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(contact == null ? 'Add Contact' : 'Edit Contact'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (contact == null) {
                createContact(nameController.text, phoneController.text, emailController.text);
              } else {
                updateContact(contact.id, nameController.text, phoneController.text, emailController.text);
              }
              Navigator.pop(context);
            },
            child: Text(contact == null ? 'Add' : 'Update'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Contact'),
        content: const Text('Are you sure you want to delete this contact?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              deleteContact(id);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(Contact contact) {
    return ListTile(
      leading: CircleAvatar(child: Text(contact.name[0].toUpperCase())),
      title: Text(contact.name),
      subtitle: Text('${contact.phone}\n${contact.email}'),
      isThreeLine: true,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.orange),
            onPressed: () => _showContactDialog(contact: contact),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _confirmDelete(contact.id),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact List CRUD'),
      ),
      body: contacts.isEmpty
          ? const Center(child: Text('No contacts yet. Tap + to add.'))
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) => _buildContactItem(contacts[index]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showContactDialog();
          // addData();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
