import 'package:flutter/material.dart';
import 'package:adtflutter/models/book.dart';
import 'package:adtflutter/services/book_repository.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BookDetailsScreen extends StatefulWidget {
  final Book book;

  const BookDetailsScreen({super.key, required this.book});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  bool isSaved = false;

  bool isDescriptionExpanded = false;

  final BookRepository bookRepository = BookRepository();

  late Future<String?> descriptionFuture;

  @override
  void initState() {
    super.initState();

    // Checks if the book is already saved in Hive.
    isSaved = Hive.box<Book>('savedBooks').containsKey(
      widget.book.workKey ?? '${widget.book.title}_${widget.book.author}',
    );

    descriptionFuture = bookRepository.getBookDescription(widget.book.workKey);
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            book.coverUrl.isNotEmpty
                ? Image.network(
                    book.coverUrl,
                    width: 160,
                    height: 230,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.book,
                        size: 100,
                        color: Color(0xFF23ECE8),
                      );
                    },
                  )
                : const Icon(Icons.book, size: 100, color: Color(0xFF23ECE8)),

            const SizedBox(height: 24),

            Text(
              book.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              book.author,
              style: const TextStyle(fontSize: 16, color: Colors.white60),
            ),

            const SizedBox(height: 16),

            // Save Bookmark Button
            IconButton(
              onPressed: () async {
                final box = Hive.box<Book>('savedBooks');

                final bookKey = book.workKey ?? '${book.title}_${book.author}';

                if (isSaved) {
                  // Removes the book from Hive.
                  await box.delete(bookKey);
                } else {
                  // Saves the book to Hive.
                  await box.put(bookKey, book);
                }

                setState(() {
                  isSaved = !isSaved;
                });
              },
              icon: Icon(
                isSaved ? Icons.bookmark : Icons.bookmark_border,
                color: isSaved ? const Color(0xFFF62B54) : null,
                size: 32,
              ),
              tooltip: isSaved ? 'Remove from Library' : 'Save to Library',
            ),

            Text(
              isSaved ? 'Saved to My Library' : 'Save to My Library',
              style: const TextStyle(color: Colors.white60),
            ),

            const SizedBox(height: 24),

            // Book Description
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'About this Book',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            FutureBuilder<String?>(
              future: descriptionFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Align(
                    alignment: Alignment.centerLeft,
                    child: CircularProgressIndicator(color: Color(0xFF23ECE8)),
                  );
                }

                final description = snapshot.data;

                if (description == null || description.trim().isEmpty) {
                  return const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'No description available for this book.',
                      style: TextStyle(color: Colors.white60),
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          isDescriptionExpanded = !isDescriptionExpanded;
                        });
                      },
                      child: Text(
                        description,
                        maxLines: isDescriptionExpanded ? null : 5,
                        overflow: isDescriptionExpanded
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isDescriptionExpanded = !isDescriptionExpanded;
                        });
                      },
                      child: Text(
                        isDescriptionExpanded ? 'Show less' : 'Read more',
                        style: const TextStyle(color: Color(0xFF23ECE8)),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),

            const Divider(color: Colors.white12),

            // Publication Date
            if (book.firstPublishedYear != null)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.calendar_today,
                  color: Color(0xFF23ECE8),
                ),
                title: const Text('First Published'),
                subtitle: Text(book.firstPublishedYear!),
              ),

            // Alternative Title
            // Alternative Titles
            if (book.workKey != null)
              FutureBuilder<List<String>>(
                future: bookRepository.getAlternativeTitles(
                  book.workKey!,
                  book.title,
                ),
                builder: (context, snapshot) {
                  final titles = snapshot.data ?? [];

                  if (titles.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.translate,
                          color: Color(0xFF23ECE8),
                        ),
                        title: Text('Other Available Titles'),
                      ),
                      ...titles.map(
                        (title) => Padding(
                          padding: const EdgeInsets.only(left: 56, bottom: 12),
                          child: Text(title),
                        ),
                      ),
                    ],
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
