import 'config.dart';

String? validateTitle(String? value) {
  final title = value?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}

String? validatePages(String? value) {
  final input = value?.trim() ?? '';
  if (input.isEmpty) return 'กรุณากรอกจำนวนหน้า';
  final pages = int.tryParse(input, radix: 10);
  if (pages == null) return 'จำนวนหน้าต้องเป็นจำนวนเต็ม';
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}

String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';
