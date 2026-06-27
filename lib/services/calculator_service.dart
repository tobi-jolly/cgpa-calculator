import '../../models/course.dart';

class CalculatorService {
  static String getGrade(int score) {
    if (score >= 70) return 'A';
    if (score >= 60) return 'B';
    if (score >= 50) return 'C';
    if (score >= 45) return 'D';
    if (score >= 40) return 'E';
    return 'F';
  }

  static int getGradePoint(String grade) {
    switch (grade) {
      case 'A':
        return 5;
      case 'B':
        return 4;
      case 'C':
        return 3;
      case 'D':
        return 2;
      case 'E':
        return 1;
      default:
        return 0;
    }
  }

  static double calculateGPA(List<Course> courses) {
    if (courses.isEmpty) return 0;

    int totalUnits = 0;
    int totalWeighted = 0;

    for (final course in courses) {
      totalUnits += course.unit;
      totalWeighted += course.weightedPoint;
    }

    return totalWeighted / totalUnits;
  }

  static String getClassOfDegree(double cgpa) {
    if (cgpa >= 4.50) return "🥇 First Class";
    if (cgpa >= 3.50) return "🥈 Second Class Upper";
    if (cgpa >= 2.40) return "🥉 Second Class Lower";
    if (cgpa >= 1.50) return "Third Class";
    return "Pass";
  }
}