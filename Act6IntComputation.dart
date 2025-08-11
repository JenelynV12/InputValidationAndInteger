import 'dart:io';

void main() {
  double a, b;
  a = getInput("Enter first number: ");
  b = getInput("Enter second number: ");

  print("Add: ${a + b}");
  print("Subtract: ${a - b}");
  print("Multiply: ${a * b}");
  print("Divide: ${a / b}");
}

double getInput(String prompt) {
  stdout.write(prompt);
  return double.parse(stdin.readLineSync()!);
}
