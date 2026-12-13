class Book {
  final String title;
  final String author;
  final String coverUrl;
  final String? firstPublishedYear;
  final String? workKey;

  const Book({
    required this.title,
    required this.author,
    required this.coverUrl,
    this.firstPublishedYear,
    this.workKey,
  });

  static List<Book> savedBooks = [];
}
