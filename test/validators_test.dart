import 'package:flutter_test/flutter_test.dart';
import 'package:lab03_register/validators.dart';

// Unit tests for lib/validators.dart: one test per acceptance-criteria rule.
// Each group is skipped until you finish its step: delete the `skip:` part of
// a group when the TODO it names is done, then run `flutter test`.
void main() {
  group('validateName and validateStudentId (Step 1)', () {
    test('AC1: empty or spaces only is Required', () {
      expect(validateName(''), 'Required');
      expect(validateName('   '), 'Required');
      expect(validateName(null), 'Required');
      expect(validateStudentId(''), 'Required');
    });

    test('name: 50 characters is OK, 51 is too long', () {
      expect(validateName('a' * 50), isNull);
      expect(validateName('a' * 51), 'Max 50 characters');
      expect(validateName('  Nok  '), isNull);
    });

    test('AC3: student ID with a letter is Digits only', () {
      expect(validateStudentId('66a2345'), 'Digits only');
      expect(validateStudentId('-661234'), 'Digits only');
    });

    test('AC3: 6 and 11 digits are rejected, 7 and 10 are OK', () {
      expect(validateStudentId('661234'), 'Must be 7–10 digits');
      expect(validateStudentId('66123456789'), 'Must be 7–10 digits');
      expect(validateStudentId('6612345'), isNull);
      expect(validateStudentId('6612345678'), isNull);
    });
  }, skip: 'TODO(Step 1): remove this skip when validateName and validateStudentId are written');

  group('validateEmail and validateYear (Step 2)', () {
    test('AC4: e-mail needs text@text.text', () {
      expect(validateEmail(''), 'Required');
      expect(validateEmail('nok@mail'), 'Invalid email');
      expect(validateEmail('nok.mail.com'), 'Invalid email');
      expect(validateEmail('nok @wu.ac.th'), 'Invalid email');
      expect(validateEmail('nok@wu.ac.th'), isNull);
    });

    test('AC5: year must be a whole number', () {
      expect(validateYear(''), 'Required');
      expect(validateYear('two'), 'Numbers only');
      expect(validateYear('2.5'), 'Numbers only');
    });

    test('AC5: 0 and 9 are rejected, 1 and 8 are OK', () {
      expect(validateYear('0'), 'Must be 1–8');
      expect(validateYear('9'), 'Must be 1–8');
      expect(validateYear('1'), isNull);
      expect(validateYear(' 8 '), isNull);
    });
  }, skip: 'TODO(Step 2): remove this skip when validateEmail and validateYear are written');
}
