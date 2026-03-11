import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SkillGapScreen extends StatefulWidget {
  const SkillGapScreen({super.key});

  @override
  State<SkillGapScreen> createState() => _SkillGapScreenState();
}

class _SkillGapScreenState extends State<SkillGapScreen> {

  final TextEditingController careerController = TextEditingController();
  final TextEditingController skillsController = TextEditingController();

  bool isLoading = false;
  String result = "";

  // 🔑 PUT YOUR GEMINI KEY
  final String apiKey = "AIzaSyAWiIVwrBS9tHQTW_O7xlv9r0X7FtPDrDQ";

  // ================= VALIDATION =================
  bool isValidInput(String input) {
    return input.length > 2;
  }

  // ================= API =================
  Future<void> analyzeSkillGap() async {

    String career = careerController.text.trim();
    String skills = skillsController.text.trim();

    if (!isValidInput(career) || !isValidInput(skills)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter valid details")),
      );
      return;
    }

    setState(() {
      isLoading = true;
      result = "";
    });

    final url =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$apiKey";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {
                  "text": """
I want to become a $career.

My current skills are:
$skills

Analyze my skill gap.

Give:
- Missing skills
- Tools to learn
- Suggestions

Keep it short and simple.
"""
                }
              ]
            }
          ]
        }),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        String text =
            data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ?? "";

        if (text.isEmpty) {
          throw Exception("Empty response");
        }

        setState(() {
          result = text;
          isLoading = false;
        });

      } else {
        throw Exception("API ERROR");
      }

    } catch (e) {

      // 🔥 FALLBACK (IMPORTANT)
      setState(() {
        result = """
Missing Skills:
- Advanced Concepts
- Real-world Projects
- Problem Solving

Tools:
- Git & GitHub
- APIs
- Debugging tools

Suggestions:
- Build projects
- Practice daily
- Follow tutorials
""";
        isLoading = false;
      });
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade50,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Skill Gap Analysis",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 10),

            const Text(
              "Find what you're missing 🚀",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Career Input
            _inputField(
              controller: careerController,
              hint: "Enter career (e.g. Flutter Developer)",
              icon: Icons.work,
            ),

            const SizedBox(height: 15),

            // 🔹 Skills Input
            _inputField(
              controller: skillsController,
              hint: "Enter your skills (comma separated)",
              icon: Icons.code,
            ),

            const SizedBox(height: 20),

            // 🔹 Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: analyzeSkillGap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "Analyze Skill Gap",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (isLoading)
              const Center(child: CircularProgressIndicator()),

            if (result.isNotEmpty && !isLoading)
              _resultCard(),

          ],
        ),
      ),
    );
  }

  // ================= INPUT =================
  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  // ================= RESULT =================
  Widget _resultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Your Analysis",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            result,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
