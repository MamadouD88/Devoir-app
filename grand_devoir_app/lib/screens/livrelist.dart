import 'package:flutter/material.dart';
import '../models/book.dart';
import 'livredetail_.dart';
import 'loginpage_screens.dart';

class BookListScreen extends StatelessWidget {
  BookListScreen({super.key});

  final List<Book> books = [
    Book(
      id: '1',
      title: 'MD record',
      author: 'MRtogola',
      description: 'histoire de plannig musicale',
      imageUrl: 'https://example.com/image1.jpg',
    ),
    Book(
      id: '2',
      title: 'JAMANEY',
      author: 'Mjamaney',
      description: 'EN route pour le monde jamaney',
      imageUrl: 'https://example.com/image2.jpg',
    ),
    Book(
      id: '3',
      title: 'ARGENT ET LIBERTE',
      author: 'BERNARD DADY',
      description: 'SAVOIR VIVRE SANS SE RUINER',
      imageUrl: 'https://example.com/image3.jpg',
    ),
  ];

  void _logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Livres'),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: books.isEmpty
          ? const Center(
              child: Text(
                'Aucun livre disponible',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: const Icon(
                      Icons.book,
                      size: 50,
                      color: Colors.blue,
                    ),
                    title: Text(
                      book.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'Auteur: ${book.author}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookDetailScreen(book: book),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
