import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ResumeGeneratorScreen extends StatefulWidget {
  const ResumeGeneratorScreen({super.key});

  @override
  State<ResumeGeneratorScreen> createState() =>
      _ResumeGeneratorScreenState();
}

class _ResumeGeneratorScreenState extends State<ResumeGeneratorScreen> {

  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final location = TextEditingController();

  final role = TextEditingController();
  final summary = TextEditingController();

  final skills = TextEditingController();
  final tools = TextEditingController();

  final experience = TextEditingController();
  final projects = TextEditingController();

  final education = TextEditingController();
  final certifications = TextEditingController();

  bool isLoading = false;
  String resumeText = "";

  final String apiKey = "AIzaSyAWiIVwrBS9tHQTW_O7xlv9r0X7FtPDrDQ";

  // ================= GENERATE =================
  Future<void> generateResume() async {

    if (name.text.isEmpty ||
        email.text.isEmpty ||
        role.text.isEmpty ||
        skills.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fill required fields")),
      );
      return;
    }

    setState(() {
      isLoading = true;
      resumeText = "";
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
Create a professional ATS-friendly resume.

PERSONAL:
Name: ${name.text}
Email: ${email.text}
Phone: ${phone.text}
Location: ${location.text}

ROLE:
${role.text}

SUMMARY:
${summary.text}

SKILLS:
${skills.text}

TOOLS:
${tools.text}

EXPERIENCE:
${experience.text}

PROJECTS:
${projects.text}

EDUCATION:
${education.text}

CERTIFICATIONS:
${certifications.text}

RULES:
- Use strong action verbs
- Use bullet points
- Keep it ATS friendly
- No long paragraphs
"""
                }
              ]
            }
          ]
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data["candidates"] != null &&
          data["candidates"].isNotEmpty) {
        resumeText =
        data["candidates"][0]["content"]["parts"][0]["text"];
      } else {
        resumeText = fallbackResume();
      }

    } catch (e) {
      resumeText = fallbackResume();
    }

    setState(() => isLoading = false);
  }

  // ================= FALLBACK =================
  String fallbackResume() {
    return """
SUMMARY
Aspiring ${role.text} with skills in ${skills.text}.

SKILLS
- ${skills.text}

TOOLS
- ${tools.text}

EXPERIENCE
- ${experience.text.isEmpty ? "Fresher" : experience.text}

PROJECTS
- ${projects.text}

EDUCATION
- ${education.text}

CERTIFICATIONS
- ${certifications.text}
""";
  }

  // ================= PDF =================
  Future<void> downloadPDF() async {
    final pdf = pw.Document();
    List<String> lines = resumeText.split("\n");

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(24),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [

                pw.Text(
                  name.text,
                  style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold),
                ),

                pw.Text("${email.text} | ${phone.text}"),
                pw.Divider(),

                ...lines.map((line) {
                  if (line.trim().isEmpty) {
                    return pw.SizedBox(height: 6);
                  }

                  if (line == line.toUpperCase()) {
                    return pw.Padding(
                      padding: const pw.EdgeInsets.only(top: 10),
                      child: pw.Text(
                        line,
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    );
                  }

                  if (line.startsWith("-")) {
                    return pw.Row(
                      children: [
                        pw.Text("• "),
                        pw.Expanded(child: pw.Text(line.substring(1))),
                      ],
                    );
                  }

                  return pw.Text(line);
                }),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade50,

      appBar: AppBar(
        title: const Text("Resume Builder"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔥 HEADER
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blueAccent, Colors.blue],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(Icons.description,
                      color: Colors.white, size: 28),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      "Build Your Professional Resume",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            _section("Personal Info"),
            _field(name, "Full Name"),
            _field(email, "Email"),
            _field(phone, "Phone"),
            _field(location, "Location"),

            _section("Career"),
            _field(role, "Target Role"),
            _field(summary, "Professional Summary"),

            _section("Skills"),
            _field(skills, "Skills"),
            _field(tools, "Tools"),

            _section("Experience"),
            _field(experience, "Your achievements"),

            _section("Projects"),
            _field(projects, "Projects"),

            _section("Education"),
            _field(education, "Education"),

            _section("Certifications"),
            _field(certifications, "Certificates"),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: generateResume,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Generate Resume",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const Center(child: CircularProgressIndicator()),

            if (resumeText.isNotEmpty)
              Column(
                children: [

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Text(resumeText),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: downloadPDF,
                    icon: const Icon(Icons.download),
                    label: const Text("Download PDF"),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            color: Colors.blueAccent,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
                fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController controller, String hint) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),

      child: TextField(
        controller: controller,
        maxLines: hint.contains("Summary") || hint.contains("achievements")
            ? 3
            : 1,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          prefixIcon: Icon(_getIcon(hint), color: Colors.blueAccent),
        ),
      ),
    );
  }

  IconData _getIcon(String hint) {
    if (hint.contains("Name")) return Icons.person;
    if (hint.contains("Email")) return Icons.email;
    if (hint.contains("Phone")) return Icons.phone;
    if (hint.contains("Location")) return Icons.location_on;
    if (hint.contains("Role")) return Icons.work;
    if (hint.contains("Summary")) return Icons.description;
    if (hint.contains("Skills")) return Icons.star;
    if (hint.contains("Tools")) return Icons.build;
    if (hint.contains("Experience")) return Icons.timeline;
    if (hint.contains("Projects")) return Icons.code;
    if (hint.contains("Education")) return Icons.school;
    return Icons.verified;
  }
}