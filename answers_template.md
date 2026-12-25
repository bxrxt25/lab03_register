# Lab L3 · answers.md (TH)

ชื่อ-สกุล: 
รหัสนักศึกษา: 
ลิงก์ repo: 

## Q1 · Requirement → โค้ด
เลือก AC หนึ่งข้อจาก AC3–AC5 ชี้บรรทัดใน `validators.dart` ที่ทำให้ผ่าน และบอกว่า test ใด (ชื่อ test หรือแถวในตาราง) ตรวจ AC นั้น ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ต้องแก้ตรงไหน?


## Q2 · Event flow
ไล่ตั้งแต่กด Register จนเห็น SnackBar มีอะไรทำงานตามลำดับ? ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง?


## Q3 · ลำดับการตรวจและค่าขอบ
ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้? เลือกค่าขอบ 2 ค่าของ Year และ 2 ค่าของ Student ID ที่คุณทดสอบ แล้วบอกว่าทำไมเลือกค่านั้น


## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar |  |
| AC2 | Name “  Nok  ” ช่องอื่นถูก | SnackBar “Registered: Nok (6612345)” |  |
| AC3 | Student ID “66a2345” | “Digits only” |  |
| AC3 | Student ID “661234” (6 หลัก) | “Must be 7–10 digits” |  |
| AC4 | Email “nok@mail” | “Invalid email” |  |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า |  |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error |  |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” |  |

## การใช้ AI
(ใช้ AI ไหม ตัวไหน ใช้ทำอะไร · ไม่ใช้ เขียนว่า “ไม่ใช้”)

---

# Lab L3 · answers.md (EN)

Name: 
Student ID: 
Repo link: 

## Q1 · Requirement → code
Pick one of AC3–AC5. Point at the line in `validators.dart` that satisfies it, and say which test (test name or table row) checks it. If the requirement became “exactly 8 digits”, what would you change?


## Q2 · Event flow
Trace what runs, in order, from tapping Register to seeing the SnackBar. Why must `_count++` be inside `setState`, while showing the SnackBar does not need it?


## Q3 · Order of checks and boundaries
Why does `validateStudentId` check empty → digits → length in this order? Name 2 boundary values for Year and 2 for Student ID that you tested, and say why you chose them.


## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| AC1 | all fields empty, tap Register | “Required” ×4, no SnackBar |  |
| AC2 | Name “  Nok  ”, the rest valid | SnackBar “Registered: Nok (6612345)” |  |
| AC3 | Student ID “66a2345” | “Digits only” |  |
| AC3 | Student ID “661234” (6 digits) | “Must be 7–10 digits” |  |
| AC4 | Email “nok@mail” | “Invalid email” |  |
| AC5 | Year 0, then 9 | “Must be 1–8” for both |  |
| AC5 | Year 1, then 8 | accepted, no error |  |
| AC6 | all fields valid, tap Register | SnackBar, fields empty, “Registered: 1” |  |

## AI use
(Did you use AI? Which tool, and for what? If not, write “none”.)
