import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'roadmap_detail.dart';

class RoadmapScreen extends StatefulWidget {
  const RoadmapScreen({super.key});

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen> {

  final TextEditingController careerController = TextEditingController();

  bool isLoading = false;
  List<Map<String, dynamic>> roadmapSteps = [];

  final String apiKey = "AIzaSyAWiIVwrBS9tHQTW_O7xlv9r0X7FtPDrDQ";

  // ================= VALIDATION =================
  bool isValidCareer(String input) {
    if (input.length < 3) return false;
    if (RegExp(r'[0-9!@#\$%^&*(),.?":{}|<>]').hasMatch(input)) {
      return false;
    }
    return true;
  }

  // ================= GEMINI API =================
  Future<String> getRoadmap(String career) async {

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
Create a career roadmap for $career.

Give exactly 3 lines:
Beginner: short description
Intermediate: short description
Advanced: short description
"""
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        if (data["candidates"] != null &&
            data["candidates"].isNotEmpty &&
            data["candidates"][0]["content"] != null &&
            data["candidates"][0]["content"]["parts"] != null &&
            data["candidates"][0]["content"]["parts"].isNotEmpty) {

          return data["candidates"][0]["content"]["parts"][0]["text"];
        }
      }

      return "ERROR";

    } catch (e) {
      return "ERROR";
    }
  }

  // ================= PARSE =================
  List<Map<String, dynamic>> parseRoadmap(String text) {

    List<Map<String, dynamic>> steps = [];
    List<String> lines = text.split("\n");

    for (var line in lines) {

      line = line.replaceAll(RegExp(r'^\d+\.\s*'), '');

      if (line.contains(":")) {

        List<String> parts = line.split(":");

        if (parts.length < 2) continue;

        String title = parts[0].trim();
        String desc = parts.sublist(1).join(":").trim();

        Color color;
        IconData icon;

        if (title.toLowerCase().contains("beginner")) {
          color = Colors.blue;
          icon = Icons.school;
        } else if (title.toLowerCase().contains("intermediate")) {
          color = Colors.orange;
          icon = Icons.code;
        } else if (title.toLowerCase().contains("advanced")) {
          color = Colors.green;
          icon = Icons.rocket_launch;
        } else {
          continue;
        }

        steps.add({
          "title": title,
          "desc": desc,
          "color": color,
          "icon": icon,
        });
      }
    }

    return steps;
  }

  // ================= GENERATE =================
  void generateRoadmap() async {

    String career = careerController.text.trim();

    if (!isValidCareer(career)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter valid career")),
      );
      return;
    }

    setState(() {
      isLoading = true;
      roadmapSteps = [];
    });

    String response = await getRoadmap(career);

    List<Map<String, dynamic>> parsedSteps = [];

    if (response != "ERROR") {
      parsedSteps = parseRoadmap(response);
    }

    if (parsedSteps.isEmpty) {
      parsedSteps = [
        {
          "title": "Beginner",
          "desc": "Learn basics of $career",
          "color": Colors.blue,
          "icon": Icons.school,
        },
        {
          "title": "Intermediate",
          "desc": "Build projects and improve skills",
          "color": Colors.orange,
          "icon": Icons.code,
        },
        {
          "title": "Advanced",
          "desc": "Master concepts and build portfolio",
          "color": Colors.green,
          "icon": Icons.rocket_launch,
        },
      ];
    }

    setState(() {
      roadmapSteps = parsedSteps;
      isLoading = false;
    });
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
          "Career Roadmap",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 20),

            // 🔹 TITLE
            const Text(
              "Build your career 🚀",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 SEARCH BOX
            Container(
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
                controller: careerController,
                decoration: const InputDecoration(
                  hintText: "Enter career (e.g. Flutter Developer)",
                  prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: generateRoadmap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "Generate Roadmap",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const Center(child: CircularProgressIndicator()),

            const SizedBox(height: 10),

            // 🔹 LIST
            Expanded(
              child: ListView.builder(
                itemCount: roadmapSteps.length,
                itemBuilder: (context, index) {

                  final data = roadmapSteps[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RoadmapDetailScreen(
                            title: data['title'],
                            career: careerController.text,
                          ),
                        ),
                      );
                    },

                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [

                          // 🔹 ICON
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: (data['color'] as Color).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              data['icon'],
                              color: data['color'],
                            ),
                          ),

                          const SizedBox(width: 15),

                          // 🔹 TEXT
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  data['title'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  data['desc'],
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 13,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  "Tap for details →",
                                  style: TextStyle(
                                    color: data['color'],
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        ],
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