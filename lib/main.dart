import 'package:flutter/material.dart';

// =========================
// MAIN ENTRY POINT
// =========================
void main() {
  // =========================
  // Part 2 – Dart Fundamentals
  // =========================

  // Variables
  int age = 21; // int variable
  double gpa = 1.75; // double variable
  String name = "Karl Fritz"; // string variable
  bool isStudent = true; // boolean variable

  print("Name: $name, Age: $age, GPA: $gpa, Student: $isStudent");

  // List Example
  List<String> fruits = ["Apple", "Banana", "Mango"];
  print("Fruits: $fruits");

  // Map Example
  Map<String, String> capitals = {
    "Philippines": "Manila",
    "Japan": "Tokyo",
  };
  print("Capitals: $capitals");

  // For loop
  for (int i = 1; i <= 5; i++) {
    print("For loop: $i");
  }

  // While loop
  int j = 1;
  while (j <= 5) {
    print("While loop: $j");
    j++;
  }

  // Constants
  final String university = "Your University"; // final = value can’t change after set
  const String course = "CC 302"; // const = compile-time constant

  print("Final: $university, Const: $course");

  // =========================
  // Run Flutter App
  // =========================
  runApp(MyApp());
}

// =========================
// Part 3 – Flutter UI Implementation
// =========================
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prelim App',
      home: PrelimApp(),
    );
  }
}

class PrelimApp extends StatefulWidget {
  @override
  _PrelimAppState createState() => _PrelimAppState();
}

class _PrelimAppState extends State<PrelimApp> {
  int _currentIndex = 0;

  // Pages for BottomNavigationBar
  final List<Widget> _pages = [
    // Page 1: Steps on setting up Flutter/Dart
    Center(
      child: Text(
        "Steps to Setup Flutter/Dart:\n\n"
        "1. Install Flutter SDK\n"
        "2. Setup Editor (VS Code / Android Studio)\n"
        "3. Run 'flutter create project'\n"
        "4. Run 'flutter run' to test the app",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
    ),
    // Page 2: Difference between Flutter and Dart
    Center(
      child: Text(
        "Flutter vs Dart:\n\n"
        "Flutter → Framework for building cross-platform apps\n"
        "Dart → Programming language used by Flutter",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(
        title: Text("Prelim App"),
        backgroundColor: Colors.blueAccent, // AppBar background color
      ),

      // Body
      body: _pages[_currentIndex],

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: Colors.grey[300], // BottomNav background color
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}