import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _books = <Book>[];

  Future<void> _addBook() async {
    final added = await Navigator.push<Book>(
      context,
      MaterialPageRoute<Book>(builder: (_) => const AddScreen()),
    );
    if (!mounted || added == null) return;
    setState(() => _books.add(added));
  }

  Future<void> _openBook(Book book) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || done != true || book.finished) return;
    setState(() => book.finished = true);
  }

  Widget _bookRow(Book book) {
    return InkWell(
      onTap: () => _openBook(book),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${book.pages}')),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                book.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  decoration: book.finished ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(book.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final finished = _books.where((book) => book.finished).length;
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: SafeArea(
        child: Column(
          children: [
            Text('อ่านจบ $finished/${_books.length} เล่ม'),
            const SizedBox(height: 8),
            Expanded(
              child: _books.isEmpty
                  ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: _books.length,
                      itemBuilder: (_, index) => _bookRow(_books[index]),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        child: const Icon(Icons.add),
      ),
    );
  }
}
