// Lab L3 · validators. Pure Dart: each function returns an error message,
// or null when the value is valid (null is the Form's signal for "OK").
// Check in order: empty → type → range. Start every function with
//   final text = value?.trim() ?? '';
//
// The bodies below are placeholders (they accept everything) so that the
// project and the tests compile. Replace them as the lab slides say.

// TODO(Step 1) · AC1: empty → 'Required' · longer than 50 → 'Max 50 characters'
String? validateName(String? value) {
  return null; // placeholder
}

// TODO(Step 1) · AC3: empty → 'Required' · not only digits → 'Digits only'
// (use RegExp(r'^\d+$').hasMatch(text)) · length not 7–10 → 'Must be 7–10 digits'
String? validateStudentId(String? value) {
  return null; // placeholder
}

// TODO(Step 2) · AC4: empty → 'Required' · does not match
// RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$') → 'Invalid email'
String? validateEmail(String? value) {
  return null; // placeholder
}

// TODO(Step 2) · AC5: empty → 'Required' · int.tryParse(text) is null →
// 'Numbers only' · outside 1–8 → 'Must be 1–8'
String? validateYear(String? value) {
  return null; // placeholder
}
