import 'package:flutter/material.dart';

class CounselingProvider with ChangeNotifier {
  // Profile Data
  String name = '';
  String email = '';
  String age = '';
  String education = '';
  String marks = '';
  String state = '';
  String board = '';
  bool appearedExam = false;
  String? exam;
  String? examMarks;

  // Counseling Data
  String? currentStream;
  List<String> interests = [];
  String? workStyle;
  String? budget;

  // AI Analysis State
  String aiGreeting = '';
  List<String> aiSuggestions = [];
  bool isAnalyzing = false;

  void updateProfile({
    required String name,
    required String email,
    required String age,
    required String education,
    required String marks,
    required String state,
    required String board,
    required bool appearedExam,
    String? exam,
    String? examMarks,
  }) {
    this.name = name;
    this.email = email;
    this.age = age;
    this.education = education;
    this.marks = marks;
    this.state = state;
    this.board = board;
    this.appearedExam = appearedExam;
    this.exam = exam;
    this.examMarks = examMarks;

    // Generate AI Greeting based on profile
    aiGreeting = "Hi $name! I see you've completed your ${education} with $marks marks in $state. Let's find the best path for you.";
    notifyListeners();
  }

  void updateCounselingData({
    String? stream,
    List<String>? interests,
    String? workStyle,
    String? budget,
  }) {
    if (stream != null) currentStream = stream;
    if (interests != null) this.interests = interests;
    if (workStyle != null) this.workStyle = workStyle;
    if (budget != null) this.budget = budget;
    notifyListeners();
  }

  Future<void> performAIAnalysis() async {
    isAnalyzing = true;
    notifyListeners();

    // Simulating AI Analysis Delay
    await Future.delayed(const Duration(seconds: 2));

    // Logic based on profile and counseling data
    aiSuggestions.clear();

    if (currentStream == "Science") {
      if (interests.contains("Technology")) {
        aiSuggestions.add("Software Engineering");
        aiSuggestions.add("Data Science");
      } else if (interests.contains("Research")) {
        aiSuggestions.add("Biotechnology");
        aiSuggestions.add("Physics Research");
      }
    } else if (currentStream == "Commerce") {
      aiSuggestions.add("Chartered Accountancy");
      aiSuggestions.add("Investment Banking");
    }

    isAnalyzing = false;
    notifyListeners();
  }
}
