bool isValidText(String? value) {
  if (value == null) return false;
  return value.trim().isNotEmpty;
}