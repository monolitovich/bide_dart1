bool isPositiveNumber(num? value) {
  if (value == null) return false;
  return value > 0;
}

bool isNonNegativeInt(int? value) {
  if (value == null) return false;
  return value >= 0;
}