# Quiz Q1 + Q2 · ส่วนปฏิบัติ · บันทึกการอ่าน

ชื่อ-สกุล พิรพัฒน์ เลาหะสราญ  
รหัสนักศึกษา 67124651  
ค่าของฉัน minTitle = 4 · maxPages = 300

จาก `lib/config.dart:2-10` หลักสุดท้ายคือ 1 จึงได้ 3 + (1 % 3) = 4 ส่วนหลักสิบคือ 5 จึงได้ 300 + 100 × (5 % 5) = 300

## A1 · validation (Q1)


`lib/validators.dart:3-10`

```dart
String? validateTitle(String? value) {
  final title = value?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
```

- ใน `screenshots/s2_error.png` กรอก `"abc"` ยาว 3 ตัวอักษร ขาดไป 1 ตัว จึงขึ้น “ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร” ส่วน 450 หน้าเกิน 300 จึงขึ้น “จำนวนหน้าต้องอยู่ระหว่าง 1–300”
- กรอก `"  Dart  "` แล้วผ่านพอดี เพราะ `trim()` ตัดช่องว่างหัวท้ายก่อนนับ เหลือ `Dart` ยาว 4 ตัวอักษร ถ้าพิมพ์แต่ช่องว่างก็จะเหลือค่าว่างและไม่ผ่าน
- ตอนบันทึกตัดช่องว่างอีกครั้งใน `lib/screens/add_screen.dart:27-31` จึงเห็นชื่อ Dart ใน `screenshots/s3_list.png`

## A2 · setState (Q1)

เมื่อกด “อ่านจบแล้ว” หน้า Home เรียก `lib/screens/home_screen.dart:33` เพื่อเปลี่ยนสถานะเล่มที่เลือก

ทดลองกับสำเนาแอปโดยเปลี่ยนบรรทัด 33 เป็น `book.finished = true;` แล้วกดอ่านจบที่ Flutter in Action เมื่อกลับหน้า Home ยังเห็น “อ่านจบ 0/3 เล่ม” ชื่อยังไม่ถูกขีดฆ่าและไอคอนยังเป็นรูปหนังสือ เพราะการกำหนดค่าโดยตรงเปลี่ยนข้อมูลใน Book แต่ไม่ได้แจ้ง Flutter ให้สร้างหน้า Home ใหม่ จอจึงยังแสดงค่าเดิมจนกว่าจะมีเหตุให้สร้างหน้านี้ใหม่

เมื่อนำ `setState` กลับมา หน้า Home สร้าง UI ใหม่ คำนวณจำนวนเล่มที่อ่านจบอีกครั้งที่ `lib/screens/home_screen.dart:65` จึงเห็น “อ่านจบ 1/3 เล่ม” พร้อมเครื่องหมายถูกและชื่อ Flutter in Action ที่ขีดฆ่าใน `screenshots/s4_done.png`

## A3 · รับผลลัพธ์จาก Add (Q2)

`lib/screens/home_screen.dart:18-25`

```dart
  Future<void> _addBook() async {
    final added = await Navigator.push<Book>(
      context,
      MaterialPageRoute<Book>(builder: (_) => const AddScreen()),
    );
    if (!mounted || added == null) return;
    setState(() => _books.add(added));
  }
```

กด Back โดยไม่บันทึกจะได้ `null` จาก `await Navigator.push<Book>` เงื่อนไขที่ `lib/screens/home_screen.dart:23` จึงออกจากฟังก์ชันก่อนเพิ่มหนังสือ ระหว่างรอผล หน้า Home อาจถูกนำออกจาก widget tree ไปแล้ว จึงตรวจ `mounted` ก่อนเรียก `setState` เพื่อไม่ให้เกิดข้อผิดพลาดหลัง dispose

## A4 · ข้อมูลระหว่างหน้า (Q2)

- เมื่อแตะแถวที่ `lib/screens/home_screen.dart:38` Home ส่งออบเจ็กต์ Book ของแถวนั้นไปทาง constructor `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:30` โดย Detail รับไว้ที่ `lib/screens/detail_screen.dart:6-8`
- ปุ่ม “อ่านจบแล้ว” ส่ง `true` กลับด้วย `Navigator.pop` ที่ `lib/screens/detail_screen.dart:23` ถ้ากด Back จะได้ `null` หน้า Home ตรวจผลที่ `lib/screens/home_screen.dart:32` จึงไม่เปลี่ยนสถานะเมื่อยกเลิก และไม่นับเล่มเดิมซ้ำ
- รายการ `_books` อยู่ใน State ของ Home ที่ `lib/screens/home_screen.dart:16` เพราะหน้า Home ต้องแสดงรายการเดิมทุกครั้งที่กลับมา ส่วน Add สร้างใหม่ทุกครั้งที่กด + และถูกปิดหลังบันทึก จึงเก็บเฉพาะข้อมูลที่กำลังกรอกแล้วส่งกลับทีละเล่ม
- ทั้ง `_title` และ `_pages` ถูก dispose ใน `lib/screens/add_screen.dart:19-23` ก่อนเรียก `super.dispose()`

## การใช้ AI และแหล่งข้อมูล
ใช้บางส่วยช้ถามสิ่งที่ทำไม่เป็น