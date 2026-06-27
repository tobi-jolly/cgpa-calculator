import 'package:flutter/material.dart';

import '../../models/course.dart';
import '../services/calculator_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  final codeController =
      TextEditingController();

  final titleController =
      TextEditingController();

  final scoreController =
      TextEditingController();

  final unitController =
      TextEditingController();

  final List<Course> courses = [];

  void addCourse() {
    if (codeController.text.isEmpty ||
        titleController.text.isEmpty ||
        scoreController.text.isEmpty ||
        unitController.text.isEmpty) {
      return;
    }

    int score =
        int.parse(scoreController.text);

    String grade =
        CalculatorService.getGrade(
            score);

    int gradePoint =
        CalculatorService.getGradePoint(
            grade);

    setState(() {
      courses.add(
        Course(
          code: codeController.text,
          title: titleController.text,
          unit: int.parse(
              unitController.text),
          score: score,
          grade: grade,
          gradePoint: gradePoint,
        ),
      );
    });

    codeController.clear();
    titleController.clear();
    scoreController.clear();
    unitController.clear();
  }

  @override
  Widget build(BuildContext context) {

    double gpa =
        CalculatorService
            .calculateGPA(courses);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
            "🎓 CGPA Calculator"),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            Card(
              elevation: 8,
              child: Padding(
                padding:
                    const EdgeInsets.all(
                        20),

                child: Column(
                  children: [

                    const Text(
                      "Current GPA",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),

                    Text(
                      gpa
                          .toStringAsFixed(
                              2),
                      style:
                          const TextStyle(
                        fontSize: 40,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    Text(
                      CalculatorService
                          .getClassOfDegree(
                              gpa),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
                height: 20),

            TextField(
              controller:
                  codeController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Course Code",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
                height: 10),

            TextField(
              controller:
                  titleController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Course Title",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
                height: 10),

            TextField(
              controller:
                  unitController,
              keyboardType:
                  TextInputType
                      .number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Credit Unit",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
                height: 10),

            TextField(
              controller:
                  scoreController,
              keyboardType:
                  TextInputType
                      .number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Score",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
                height: 15),

            ElevatedButton(
              onPressed:
                  addCourse,
              child: const Text(
                  "Add Course"),
            ),

            const SizedBox(
                height: 20),

            Expanded(
              child:
                  ListView.builder(
                itemCount:
                    courses.length,

                itemBuilder:
                    (_, index) {
                  final c =
                      courses[index];

                  return Card(
                    child:
                        ListTile(
                      title: Text(
                          c.code),

                      subtitle:
                          Text(
                        "${c.title}\n${c.unit} units • ${c.score} • ${c.grade}",
                      ),

                      trailing:
                          Text(
                        "${c.weightedPoint}",
                        style:
                            const TextStyle(
                          fontSize:
                              18,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}