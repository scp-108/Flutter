import 'package:flutter/material.dart';
import 'package:adtflutter/models/book.dart';
import 'package:adtflutter/screens/book_details.dart';
import 'package:adtflutter/services/book_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final BookRepository bookRepository = BookRepository();
  final TextEditingController searchController = TextEditingController();

  late Future<List<Book>> booksFuture;

  @override
  void initState() {
    super.initState();
    booksFuture = bookRepository.searchBooks('fiction');
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void searchBooks() {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      return;
    }

    setState(() {
      booksFuture = bookRepository.searchBooks(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ReadMedia',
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

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: searchController,
              onSubmitted: (value) {
                searchBooks();
              },
              decoration: InputDecoration(
                hintText: 'Search books...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: searchBooks,
                  icon: const Icon(Icons.arrow_forward),
                ),
                filled: true,
                fillColor: const Color(0xFF151515),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          Expanded(
            child: FutureBuilder<List<Book>>(
              future: booksFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF23ECE8)),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Failed to load books.'),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              final query = searchController.text.trim();

                              booksFuture = bookRepository.searchBooks(
                                query.isEmpty ? 'fiction' : query,
                              );
                            });
                          },
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  );
                }

                final books = snapshot.data ?? [];

                if (books.isEmpty) {
                  return const Center(child: Text('No books found.'));
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Displays an indicator when cached books are being used.
                    if (bookRepository.lastSearchUsedCache)
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.wifi_off,
                              color: Color(0xFFF62B54),
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Offline - Showing saved results',
                              style: TextStyle(
                                color: Color(0xFFF62B54),
                                fontSize: 13,
                              ),
                            ),
                          ],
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
                                        size: 40,
                                      );
                                    },
                                  )
                                : const Icon(
                                    Icons.book,
                                    color: Color(0xFF23ECE8),
                                    size: 40,
                                  ),
                            title: Text(
                              book.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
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
                                  builder: (context) =>
                                      BookDetailsScreen(book: book),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
