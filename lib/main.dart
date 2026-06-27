import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';

void main() {
  runApp(const CGPAApp());
}

class CGPAApp extends StatelessWidget {
  const CGPAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,

      title: 'CGPA Calculator',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed:
            Colors.indigo,
      ),

      home:
          const DashboardScreen(),
    );
  }
}