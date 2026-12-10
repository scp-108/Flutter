import 'package:flutter/material.dart';

import '../models/book.dart';
import '../widgets/book_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Book> books = [
      Book(
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        category: 'Fiction',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg',
      ),
      Book(
        title: 'Harry Potter',
        author: 'J.K. Rowling',
        category: 'Fantasy',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780439708180-L.jpg',
      ),
      Book(
        title: 'The Hobbit',
        author: 'J.R.R. Tolkien',
        category: 'Fantasy',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780547928227-L.jpg',
      ),
      Book(
        title: 'Pride and Prejudice',
        author: 'Jane Austen',
        category: 'Romance',
        coverUrl: 'https://covers.openlibrary.org/b/isbn/9780141439518-L.jpg',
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Discover Books',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              'Find your next favorite read.',
              style: TextStyle(color: Colors.white60),
            ),

            const SizedBox(height: 20),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search books...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF23ECE8)),
                filled: true,
                fillColor: const Color(0xFF1A1A1A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // Category Buttons
            Wrap(
              spacing: 8,
              children: ['Fiction', 'Fantasy', 'Romance', 'Mystery'].map((
                category,
              ) {
                return Chip(
                  label: Text(category),
                  backgroundColor: const Color(0xFF202020),
                  labelStyle: const TextStyle(color: Colors.white),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            const Text(
              'Popular Books',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // Book List
            SizedBox(
              height: 245,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: books.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: BookCard(book: books[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
