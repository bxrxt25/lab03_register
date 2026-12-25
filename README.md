# Lab L3 – Registration form from acceptance criteria (starter)

COE67-332, T3 (Lab L3), PI 2-1. You build a one-screen registration form (Name,
Student ID, Email, Year) whose behaviour is fixed by six Given/When/Then acceptance
criteria (AC1–AC6). The validators live in `lib/validators.dart`; the screen, the
event handler and `setState` live in `lib/main.dart`.
Use made-up data only (a made-up e-mail is fine).

## Acceptance criteria

| ID | Given | When | Then |
|---|---|---|---|
| AC1 | every field is empty | I tap Register | each field shows “Required”; no SnackBar; count stays 0 |
| AC2 | Name is “  Nok  ” and the rest is valid | I tap Register | SnackBar “Registered: Nok (6612345)” (name trimmed) |
| AC3 | Student ID is “66a2345” / “661234” | I tap Register | “Digits only” / “Must be 7–10 digits” |
| AC4 | Email is “nok@mail” | I tap Register | “Invalid email” |
| AC5 | Year is 0 or 9 / 1 or 8 | I tap Register | “Must be 1–8” / accepted |
| AC6 | every field is valid | I tap Register | SnackBar, all fields cleared, “Registered: 1” |

## How to run

```
flutter create . --project-name lab03_register --platforms=android,web --empty
flutter pub get
flutter run        # pick the Android emulator, or -d chrome
flutter test
```

`flutter create .` only adds the missing platform folders (android/, web/) and the
other generated files. It keeps your `lib/` and `test/` as they are.
Run the commands one per line (PowerShell 5 on the lab PCs does not accept `&&`).

On the starter, `flutter run` shows "TODO: Steps 3–5" and `flutter test` passes with
every test **skipped**.

## Files

| File | What it is |
|---|---|
| `lib/validators.dart` | Four placeholder validators (Steps 1–2) |
| `lib/main.dart` | `RegisterApp`, `RegisterPage` and an empty `_RegisterPageState` (Steps 3–5) |
| `test/validators_test.dart` | Unit tests per rule (skipped until Steps 1–2) |
| `test/register_page_test.dart` | Widget tests AC1–AC6 (skipped until Step 5) |
| `answers_template.md` | Start your `answers.md` from this (TH and EN) |

## Steps and TODOs

| Step | Where | What you do |
|---|---|---|
| Setup | terminal | `flutter create .` as above, `git init`, first commit "L3: starter", create the empty repo `lab03_register`, push |
| 1 | `validators.dart` | `validateName`, `validateStudentId` (AC1, AC3). Un-skip their group. Commit |
| 2 | `validators.dart` | `validateEmail`, `validateYear` (AC4, AC5). Un-skip. Commit |
| 3 | `main.dart` | Title `'Lab L3 · <your ID>'`; State fields `_formKey`, 4 controllers, `_count`; `dispose()` |
| 4 | `main.dart` | Import validators; `Form > ListView`: 4 `TextFormField`, Register button, `Text('Registered: $_count')`. Tap Register with bad input, screenshot **S1** (error messages). Commit |
| 5 | `main.dart` | `_register()`: validate → `setState(_count++)` → SnackBar → clear. Un-skip the widget tests. Valid input, screenshot **S2** (SnackBar). Commit and push |
| 6 | `answers.md` | Run AC1–AC6 by hand, write real results, answer Q1–Q3, commit "Add L3 answers", push |

## What to hand in (Google Classroom, by Thursday 23:59 before the T4 class)

Attach each file separately. Every file name starts with your student ID.
Do not zip, and do not hand in the whole project (no `build/`, `.dart_tool/`, `android/`, `ios/`, `pubspec.lock`).

| File | Content |
|---|---|
| `ID_L3_main.dart` | your `lib/main.dart` |
| `ID_L3_validators.dart` | your `lib/validators.dart` |
| `ID_L3_S1.png` | the form with error messages under the fields, your ID in the AppBar |
| `ID_L3_S2.png` | the success SnackBar “Registered: …” and the count |
| `ID_L3_answers.md` | Q1–Q3, AC test table, AI use |
| link | your Git repo (Add → Link), pushed (any number of commits) |

Late work is always accepted: up to 7 days late −0.2, more than 7 days −0.5, more than 2 weeks −0.9 (from the 2-mark total).
