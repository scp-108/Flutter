import 'package:flutter/material.dart';
import 'package:adtflutter/models/book.dart';

class BookDetailsScreen extends StatefulWidget {
  final Book book;

  const BookDetailsScreen({super.key, required this.book});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  bool isSaved = false;

  @override
  void initState() {
    super.initState();
    isSaved = Book.savedBooks.contains(widget.book);
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                book.coverUrl,
                width: 150,
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.book,
                    size: 80,
                    color: Color(0xFF23ECE8),
                  );
                },
              ),

              const SizedBox(height: 20),

              Text(
                book.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(book.author, style: const TextStyle(color: Colors.white60)),

              const SizedBox(height: 8),

              Text(
                book.category,
                style: const TextStyle(color: Color(0xFF23ECE8)),
              ),

              const SizedBox(height: 24),

              IconButton(
                onPressed: () {
                  setState(() {
                    if (isSaved) {
                      Book.savedBooks.remove(book);
                      isSaved = false;
                    } else {
                      Book.savedBooks.add(book);
                      isSaved = true;
                    }
                  });
                },
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? const Color(0xFFF62B54) : null,
                  size: 28,
                ),
                tooltip: 'Save to Library',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final books = Book.savedBooks;

    return Scaffold(
      appBar: AppBar(title: const Text('Library')),
      body: books.isEmpty
          ? const Center(child: Text('No saved books yet'))
          : ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return ListTile(
                  leading: Image.network(
                    book.coverUrl,
                    width: 48,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.book),
                  ),
                  title: Text(book.title),
                  subtitle: Text(book.author),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => BookDetailsScreen(book: book),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
