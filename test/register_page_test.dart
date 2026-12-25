import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab03_register/main.dart';

// Widget tests: the acceptance criteria AC1–AC6, as the user sees them.
// The group is skipped until Step 5: delete the `skip:` part, then run
// `flutter test`.
Finder field(String label) => find.widgetWithText(TextFormField, label);

Future<void> submit(WidgetTester tester,
    {String name = '', String id = '', String email = '', String year = ''}) async {
  await tester.pumpWidget(const RegisterApp());
  await tester.enterText(field('Name'), name);
  await tester.enterText(field('Student ID'), id);
  await tester.enterText(field('Email'), email);
  await tester.enterText(field('Year'), year);
  await tester.tap(find.text('Register'));
  await tester.pumpAndSettle(); // rebuild + let the SnackBar slide in
}

void main() {
  group('acceptance criteria (Step 5)', () {
    testWidgets('starts with four fields, Register and a count of 0',
        (tester) async {
      await tester.pumpWidget(const RegisterApp());
      expect(find.textContaining('Lab L3'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(4));
      expect(find.text('Registered: 0'), findsOneWidget);
    });

    testWidgets('AC1: empty form shows Required four times, no SnackBar',
        (tester) async {
      await submit(tester);
      expect(find.text('Required'), findsNWidgets(4));
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text('Registered: 0'), findsOneWidget);
    });

    testWidgets('AC2 + AC6: valid form trims the name, shows a SnackBar, '
        'clears the fields and counts 1', (tester) async {
      await submit(tester,
          name: '  Nok  ', id: '6612345', email: 'nok@wu.ac.th', year: '3');
      expect(find.text('Registered: Nok (6612345)'), findsOneWidget);
      expect(find.text('Registered: 1'), findsOneWidget);
      final name = tester.widget<TextFormField>(field('Name'));
      expect(name.controller!.text, isEmpty);
    });

    testWidgets('AC3: student ID errors', (tester) async {
      await submit(tester,
          name: 'Nok', id: '66a2345', email: 'nok@wu.ac.th', year: '3');
      expect(find.text('Digits only'), findsOneWidget);
      await submit(tester,
          name: 'Nok', id: '661234', email: 'nok@wu.ac.th', year: '3');
      expect(find.text('Must be 7–10 digits'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('AC4: invalid e-mail', (tester) async {
      await submit(tester,
          name: 'Nok', id: '6612345', email: 'nok@mail', year: '3');
      expect(find.text('Invalid email'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('AC5: year 9 is rejected, year 8 is accepted', (tester) async {
      await submit(tester,
          name: 'Nok', id: '6612345', email: 'nok@wu.ac.th', year: '9');
      expect(find.text('Must be 1–8'), findsOneWidget);
      await submit(tester,
          name: 'Nok', id: '6612345', email: 'nok@wu.ac.th', year: '8');
      expect(find.text('Must be 1–8'), findsNothing);
      expect(find.text('Registered: Nok (6612345)'), findsOneWidget);
    });
  }, skip: 'TODO(Step 5): remove this skip when _register() is written');
}
