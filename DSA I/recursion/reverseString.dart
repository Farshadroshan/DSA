String reverseString(String s) {
  if (s.length == 1) return s; // base case
  return s[s.length - 1] + reverseString(s.substring(0, s.length - 1));
}

void main() {
  String text = "Hello world";
  print(reverseString(text)); // Output: dlrow
}
