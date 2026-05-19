bool isValidDateTime(String? value) {
  if (value == null || value.trim().isEmpty) return false;
  try {
    DateTime.parse(value);
    return true;
  } catch (e) {
    return false;
  }
}