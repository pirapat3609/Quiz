import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _pages = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _pages.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final book = Book(
      _title.text.trim(),
      int.parse(_pages.text.trim(), radix: 10),
    );
    Navigator.pop(context, book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _title,
                  decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
                  textInputAction: TextInputAction.next,
                  validator: validateTitle,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _pages,
                  decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
                  keyboardType: TextInputType.number,
                  validator: validatePages,
                  onFieldSubmitted: (_) => _save(),
                ),
                const SizedBox(height: 24),
                FilledButton(onPressed: _save, child: const Text('บันทึก')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
