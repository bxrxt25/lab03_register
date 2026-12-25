# Lab L3 · answers.md (TH)

ชื่อ-สกุล: บุรัสกร แซ่ลิ้ม (Buratsakorn Saelim)
รหัสนักศึกษา: 67117655
ลิงก์ repo: https://github.com/bxrxt25/lab03_register

## Q1 · Requirement → โค้ด
- **เลือก AC3 (รหัสนักศึกษาต้องเป็นตัวเลขล้วน 7–10 หลัก):**
  - **บรรทัดใน `lib/validators.dart`:** ฟังก์ชัน `validateStudentId` บรรทัด `if (!_digits.hasMatch(text)) return 'Digits only';` และ `if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';`
  - **Test ที่ตรวจสอบ:** กลุ่มทดสอบ `validateStudentId` ในไฟล์ `test/validators_test.dart` และแถวที่ 3–4 (`AC3`) ในตารางทดสอบด้านล่าง (รวมถึง `test/register_page_test.dart`)
  - **ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี”:** แก้เงื่อนไขความยาวในฟังก์ชัน `validateStudentId` จาก `if (text.length < 7 || text.length > 10)` เป็น `if (text.length != 8)` และปรับข้อความ error เป็น `'Must be 8 digits'` พร้อมแก้ค่าคาดหวังใน unit test ให้ตรงกัน

## Q2 · Event flow
- **ลำดับการทำงานตั้งแต่กด Register จนเห็น SnackBar:**
  1. ผู้ใช้กดปุ่ม `FilledButton('Register')` ซึ่งเรียกเมธอด `_register()`
  2. `_register()` เรียก `_formKey.currentState!.validate()` เพื่อสั่งรันฟังก์ชัน `validator` (`validateName`, `validateStudentId`, `validateEmail`, `validateYear`) ของทุกช่องพร้อมกัน
  3. หากมีช่องใดคืนข้อความ error `validate()` จะคืนค่า `false` แสดงข้อความสีแดงใต้ช่องที่ผิด และหยุดทำงานทันที (`return;`)
  4. หากผ่านทุกช่อง (`validate()` เป็น `true`) ระบบอ่านค่า `_name.text.trim()` และ `_id.text.trim()`
  5. เรียก `setState(() => _count++)` เพื่ออัปเดตตัวแปร `_count` และสั่งให้ Widget tree `build()` ใหม่ ตัวเลข `Registered: $_count` บนหน้าจอจึงเพิ่มขึ้น
  6. เรียก `ScaffoldMessenger.of(context).showSnackBar(...)` เพื่อแสดงแถบข้อความ `Registered: <name> (<id>)` ด้านล่างหน้าจอ
  7. วนลูปสั่ง `c.clear()` บน `TextEditingController` ทั้ง 4 ตัวเพื่อล้างช่องกรอกทั้งหมด
- **ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง `SnackBar` ไม่ต้อง:**
  - `_count` เป็นตัวแปรสถานะของ `_RegisterPageState` ที่ใช้วาด `Text('Registered: $_count')` ใน `build()` จึงต้องเรียก `setState()` เพื่อแจ้ง Flutter ให้ rebuild หน้าจอใหม่
  - ส่วน `ScaffoldMessenger.of(context).showSnackBar(...)` เป็นการสั่งงานผ่าน `ScaffoldMessengerState` ซึ่งจัดการ Overlay และแอนิเมชันของตัวเองแยกต่างหาก จึงไม่ต้อง rebuild `_RegisterPageState`

## Q3 · ลำดับการตรวจและค่าขอบ
- **ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้:**
  1. **ตรวจว่าง (`text.isEmpty`) ก่อน:** เพื่อให้ผู้ใช้ที่ยังไม่กรอกข้อมูลเห็นคำว่า `'Required'` ทันที แทนที่จะขึ้น error เรื่องตัวเลขหรือจำนวนหลักทั้งที่ช่องยังว่าง
  2. **ตรวจตัวเลข (`!_digits.hasMatch(text)`) ถัดมา:** เพื่อคัดกรองอักขระที่ไม่ใช่ตัวเลขออกก่อน หากตรวจความยาวก่อน Input อย่าง `'66ab'` (4 ตัว) หรือ `'66a2345'` (7 ตัว) จะได้ข้อความผิดประเภท
  3. **ตรวจความยาว (`text.length < 7 || text.length > 10`) สุดท้าย:** เมื่อมั่นใจว่าไม่ว่างและเป็นตัวเลขล้วนแล้ว จึงตรวจสอบช่วงจำนวนหลักได้อย่างแม่นยำ
- **ค่าขอบที่ทดสอบและเหตุผล:**
  - **Year (ช่วง 1–8):** เลือกทดสอบ **`0`** (นอกขอบล่าง 1 ค่า → ขึ้น `'Must be 1–8'`) และ **`9`** (นอกขอบบน 1 ค่า → ขึ้น `'Must be 1–8'`) คู่กับ `1` และ `8` เพื่อยืนยันว่าเงื่อนไข `year < 1 || year > 8` ทำงานถูกต้องทั้งสองฝั่งของขอบโดยไม่เกิด off-by-one error
  - **Student ID (ช่วง 7–10 หลัก):** เลือกทดสอบ **`661234` (6 หลัก)** ซึ่งสั้นกว่าขอบล่าง 1 หลักเพื่อยืนยันว่าขึ้น `'Must be 7–10 digits'` และ **`67117655` (8 หลัก)** ซึ่งเป็นรหัสจริงที่อยู่ในช่วง 7–10 หลักเพื่อยืนยันว่าผ่านการตรวจสอบ

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar | แสดง “Required” ครบทั้ง 4 ช่อง ไม่มี SnackBar และ Registered: 0 |
| AC2 | Name “  Nok  ” ช่องอื่นถูก | SnackBar “Registered: Nok (6612345)” | แสดง SnackBar “Registered: Nok (6612345)” (ตัดช่องว่างหน้า-หลังออก) |
| AC3 | Student ID “66a2345” | “Digits only” | แสดงข้อความ error “Digits only” ใต้ช่อง Student ID |
| AC3 | Student ID “661234” (6 หลัก) | “Must be 7–10 digits” | แสดงข้อความ error “Must be 7–10 digits” ใต้ช่อง Student ID |
| AC4 | Email “nok@mail” | “Invalid email” | แสดงข้อความ error “Invalid email” ใต้ช่อง Email |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า | แสดงข้อความ error “Must be 1–8” ทั้งค่า 0 และค่า 9 |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error | ผ่านทั้งค่า 1 และค่า 8 ไม่มีข้อความ error |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” | แสดง SnackBar ล้างข้อมูลทั้ง 4 ช่องว่างหมด และอัปเดตเป็น “Registered: 1” |

## การใช้ AI
ใช้ Gemini ช่วยตรวจสอบโครงสร้างโค้ด Dart/Flutter (`validators.dart`, `Form`, `_register`) และช่วยเรียบเรียงคำอธิบายใน `answers.md` โดยได้รันทดสอบ `flutter test` และทดสอบตามเกณฑ์ AC1–AC6 ด้วยตนเองครบถ้วนแล้ว