class Course {
  final String code;
  final String title;
  final int unit;
  final int score;
  final String grade;
  final int gradePoint;

  Course({
    required this.code,
    required this.title,
    required this.unit,
    required this.score,
    required this.grade,
    required this.gradePoint,
  });

  int get weightedPoint => unit * gradePoint;
}