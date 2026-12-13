import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:adtflutter/models/book.dart';

class BookRepository {
  Future<List<Book>> searchBooks(String query) async {
    final url = Uri.https('openlibrary.org', '/search.json', {
      'q': query,
      'limit': '10',
    });

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['docs'];

      return results.map((item) {
        final authors = item['author_name'] as List?;
        final subjects = item['subject'] as List?;
        final coverId = item['cover_i'];

        return Book(
          title: item['title'] ?? 'Unknown Title',
          author: authors != null && authors.isNotEmpty
              ? authors.first.toString()
              : 'Unknown Author',
          category: subjects != null && subjects.isNotEmpty
              ? subjects.first.toString()
              : 'General',
          coverUrl: coverId != null
              ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg'
              : '',
        );
      }).toList();
    } else {
      throw Exception('Failed to load books');
    }
  }
}
