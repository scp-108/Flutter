import 'package:hive/hive.dart';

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

// BookAdapter tells Hive how to save and retrieve a Book
class BookAdapter extends TypeAdapter<Book> {
  @override
  final int typeId = 0;

  @override
  Book read(BinaryReader reader) {
    final numberOfFields = reader.readByte();
    final fields = <int, dynamic>{};

    for (int i = 0; i < numberOfFields; i++) {
      final key = reader.readByte();
      fields[key] = reader.read();
    }

    return Book(
      title: fields[0] as String,
      author: fields[1] as String,
      coverUrl: fields[2] as String,
      firstPublishedYear: fields[3] as String?,
      workKey: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Book obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.author)
      ..writeByte(2)
      ..write(obj.coverUrl)
      ..writeByte(3)
      ..write(obj.firstPublishedYear)
      ..writeByte(4)
      ..write(obj.workKey);
  }
}
