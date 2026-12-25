// Lab L3 · registration form.
//
// Event flow you will build (Steps 3–5):
//   onPressed → _register() → validate() → every validator
//     invalid: red messages under the fields
//     valid:   setState(_count++), SnackBar 'Registered: <name> (<id>)', clear
import 'package:flutter/material.dart';

// TODO(Step 4): import 'validators.dart';

void main() => runApp(const RegisterApp());

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Lab L3', home: RegisterPage());
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // TODO(Step 3): add the fields
  //   final _formKey = GlobalKey<FormState>();
  //   four TextEditingControllers: _name, _id, _email, _year
  //   int _count = 0;
  // and a dispose() that disposes the four controllers, then super.dispose().

  // TODO(Step 5): write _register():
  //   1. if (!_formKey.currentState!.validate()) return;
  //   2. read name and id with .text.trim()
  //   3. setState(() => _count++);
  //   4. show SnackBar(content: Text('Registered: $name ($id)'))
  //   5. clear the four controllers
  // Then delete the `skip:` in test/register_page_test.dart.

  @override
  Widget build(BuildContext context) {
    // TODO(Step 3): Change the title to 'Lab L3 · ' + your student ID.
    // TODO(Step 4): body: Form(key: _formKey) > ListView(padding 16):
    //   four TextFormField (controller, InputDecoration(labelText: …),
    //   validator: validate…) with the labels Name, Student ID, Email, Year,
    //   SizedBox(16), FilledButton 'Register' (onPressed: () {} for now),
    //   SizedBox(16), Text('Registered: $_count')
    // (add the import of validators.dart at the top first.)
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L3 · [ID]')),
      body: const Center(child: Text('TODO: Steps 3–5')),
    );
  }
}
