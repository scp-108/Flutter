class Book {
  final String title;
  final String author;
  final String category;
  final String coverUrl;

  const Book({
    required this.title,
    required this.author,
    required this.category,
    required this.coverUrl,
  });

  static List<Book> savedBooks = [];
}
