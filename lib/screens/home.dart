import 'package:flutter/material.dart';
import 'package:adtflutter/models/book.dart';
import 'package:adtflutter/screens/book_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Book> books = [
      Book(
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        category: 'Fiction',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780743273565-M.jpg',
      ),
      Book(
        title: 'Harry Potter',
        author: 'J.K. Rowling',
        category: 'Fantasy',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780439708180-M.jpg',
      ),
      Book(
        title: 'The Hobbit',
        author: 'J.R.R. Tolkien',
        category: 'Fantasy',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780547928227-M.jpg',
      ),
      Book(
        title: 'Pride and Prejudice',
        author: 'Jane Austen',
        category: 'Romance',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780141439518-M.jpg',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BookTok',
          style: TextStyle(
            color: Color(0xFF23ECE8),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Explore Books',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: books.length,
              separatorBuilder: (context, index) =>
                  const Divider(color: Colors.white12),
              itemBuilder: (context, index) {
                final book = books[index];

                return ListTile(
                  leading: Image.network(
                    book.coverUrl,
                    width: 45,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.book,
                        color: Color(0xFF23ECE8),
                        size: 40,
                      );
                    },
                  ),
                  title: Text(
                    book.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    book.author,
                    style: const TextStyle(color: Colors.white60),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(0xFF23ECE8),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetailsScreen(book: book),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
