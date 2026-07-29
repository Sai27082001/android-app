import 'package:book_slot_v1/models/book.dart';

abstract class BookRepository {
  Future<List<Book>> fetchBooks();
}
