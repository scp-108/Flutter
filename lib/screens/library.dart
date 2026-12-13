import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adtflutter/models/book.dart';
import 'package:adtflutter/screens/book_details.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  @override
  Widget build(BuildContext context) {
    // Retrieves saved books from Hive storage.
    final box = Hive.box<Book>('savedBooks');
    final books = box.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Library',
          style: TextStyle(
            color: Color(0xFFF62B54),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: books.isEmpty
          ? const Center(
              child: Text(
                'No saved books yet.',
                style: TextStyle(color: Colors.white60),
              ),
            )
          : ListView.separated(
              itemCount: books.length,
              separatorBuilder: (context, index) =>
                  const Divider(color: Colors.white12),
              itemBuilder: (context, index) {
                final book = books[index];

                return ListTile(
                  leading: book.coverUrl.isNotEmpty
                      ? Image.network(
                          book.coverUrl,
                          width: 45,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.book,
                              color: Color(0xFF23ECE8),
                            );
                          },
                        )
                      : const Icon(Icons.book, color: Color(0xFF23ECE8)),
                  title: Text(book.title),
                  subtitle: Text(
                    book.author,
                    style: const TextStyle(color: Colors.white60),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetailsScreen(book: book),
                      ),
                    ).then((value) {
                      setState(() {});
                    });
                  },
                );
              },
            ),
    );
  }
}
