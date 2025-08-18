import 'dart:io';

void main() {
  // Constants for grading
  const double passingGradeThreshold = 60.0;
  const double assignmentWeight = 0.3;
  const double midtermWeight = 0.3;
  const double finalExamWeight = 0.4;

  // Get user name
  stdout.write("Enter your name: ");
  String name = stdin.readLineSync()!;

  // Get assignment score
  stdout.write("Enter assignment score (0-100): ");
  double assignmentScore = double.parse(stdin.readLineSync()!);

  // Get midterm score
  stdout.write("Enter midterm score (0-100): ");
  double midtermScore = double.parse(stdin.readLineSync()!);

  // Get final exam score
  stdout.write("Enter final exam score (0-100): ");
  double finalExamScore = double.parse(stdin.readLineSync()!);

  // Calculate weighted average
  double finalGrade = (assignmentScore * assignmentWeight) +
                      (midtermScore * midtermWeight) +
                      (finalExamScore * finalExamWeight);

  // Output results
  print("\n=== Results for $name ===");
  print("Assignment: ${assignmentScore.toStringAsFixed(1)}%");
  print("Midterm: ${midtermScore.toStringAsFixed(1)}%");
  print("Final Exam: ${finalExamScore.toStringAsFixed(1)}%");
  print("Final Grade: ${finalGrade.toStringAsFixed(1)}%");

  // Determine pass/fail
  String result = finalGrade >= passingGradeThreshold ? 'Passed' : 'Failed';
  print("Result: $result");
}