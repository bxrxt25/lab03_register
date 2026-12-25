String? validateName(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (text.length > 50) return 'Max 50 characters';
  return null;
}

final _digits = RegExp(r'^\d+$');

String? validateStudentId(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (!_digits.hasMatch(text)) return 'Digits only';
  if (text.length < 7 || text.length > 10) return 'Must be 7\u201310 digits';
  return null;
}

final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

String? validateEmail(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (!_email.hasMatch(text)) return 'Invalid email';
  return null;
}

String? validateYear(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  final year = int.tryParse(text);
  if (year == null) return 'Numbers only';
  if (year < 1 || year > 8) return 'Must be 1\u20138';
  return null;
}