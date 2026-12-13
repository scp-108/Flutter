import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adtflutter/models/book.dart';

class BookRepository {
  bool lastSearchUsedCache = false;

  Future<List<Book>> searchBooks(String query) async {
    final normalizedQuery = query.trim().toLowerCase();

    lastSearchUsedCache = false;

    try {
      final url = Uri.https('openlibrary.org', '/search.json', {
        'q': query,
        'limit': '10',
      });

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception('Failed to load books');
      }

      final data = jsonDecode(response.body);
      final List results = data['docs'] ?? [];

      final books = results.map<Book>((item) {
        final authors = item['author_name'] as List?;
        final coverId = item['cover_i'];

        return Book(
          title: item['title'] ?? 'Unknown Title',
          author: authors != null && authors.isNotEmpty
              ? authors.first.toString()
              : 'Unknown Author',
          coverUrl: coverId != null
              ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg'
              : '',
          firstPublishedYear: item['first_publish_year']?.toString(),
          workKey: item['key']?.toString(),
        );
      }).toList();

      // Saves the search results in Hive.
      final cacheBox = Hive.box<Book>('bookCache');

      final oldKeys = cacheBox.keys
          .where((key) => key.toString().startsWith('$normalizedQuery|'))
          .toList();

      await cacheBox.deleteAll(oldKeys);

      for (int i = 0; i < books.length; i++) {
        await cacheBox.put('$normalizedQuery|$i', books[i]);
      }

      return books;
    } catch (e) {
      // Retrieves saved search results when the request fails.
      final cacheBox = Hive.box<Book>('bookCache');

      final cachedKeys = cacheBox.keys
          .where((key) => key.toString().startsWith('$normalizedQuery|'))
          .toList();

      cachedKeys.sort((a, b) {
        final indexA = int.parse(a.toString().split('|').last);
        final indexB = int.parse(b.toString().split('|').last);
        return indexA.compareTo(indexB);
      });

      final cachedBooks = cachedKeys
          .map((key) => cacheBox.get(key))
          .whereType<Book>()
          .toList();

      if (cachedBooks.isNotEmpty) {
        lastSearchUsedCache = true;
        return cachedBooks;
      }

      rethrow;
    }
  }

  Future<String?> getBookDescription(String? workKey) async {
    if (workKey == null || workKey.isEmpty) {
      return null;
    }

    final url = Uri.https('openlibrary.org', '$workKey.json');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final description = data['description'];

      if (description is String) {
        return description;
      }

      if (description is Map) {
        return description['value']?.toString();
      }
    }

    return null;
  }

  Future<List<String>> getAlternativeTitles(
    String? workKey,
    String mainTitle,
  ) async {
    if (workKey == null || workKey.isEmpty) {
      return [];
    }

    final List<String> titles = [];

    // Get other titles from the main book record.
    final workUrl = Uri.https('openlibrary.org', '$workKey.json');
    final workResponse = await http.get(workUrl);

    if (workResponse.statusCode == 200) {
      final workData = jsonDecode(workResponse.body);
      final otherTitles = workData['other_titles'] as List? ?? [];

      for (final title in otherTitles) {
        final value = title.toString().trim();

        if (value.isNotEmpty &&
            value.toLowerCase() != mainTitle.toLowerCase() &&
            !titles.contains(value)) {
          titles.add(value);
        }
      }
    }

    // Get titles from different editions.
    final editionsUrl = Uri.https('openlibrary.org', '$workKey/editions.json', {
      'limit': '5',
    });

    final editionsResponse = await http.get(editionsUrl);

    if (editionsResponse.statusCode == 200) {
      final data = jsonDecode(editionsResponse.body);
      final editions = data['entries'] as List? ?? [];

      for (final edition in editions) {
        final title = edition['title']?.toString().trim();

        if (title != null &&
            title.isNotEmpty &&
            title.toLowerCase() != mainTitle.toLowerCase() &&
            !titles.contains(title)) {
          titles.add(title);
        }
      }
    }

    return titles;
  }
}
