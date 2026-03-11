import 'package:flutter/material.dart';
import 'exam_details.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Exams extends StatefulWidget {
  const Exams({super.key});

  @override
  State<Exams> createState() => _ExamsState();
}

class _ExamsState extends State<Exams> {

  String? userStream;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUserStream();
  }

  Future<void> fetchUserStream() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();

    setState(() {
      userStream = doc.data()?['stream'];
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Competitive Exams",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('exams')
            .where('stream', isEqualTo: userStream)
            .snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final exams = snapshot.data!.docs;

          if (exams.isEmpty) {
            return const Center(
              child: Text("No exams available for your stream"),
            );
          }

          // Group exams by category
          Map<String, List<Map<String, dynamic>>> groupedExams = {};

          for (var doc in exams) {
            final data = doc.data() as Map<String, dynamic>;
            String category = data['category'] ?? "Other";

            if (!groupedExams.containsKey(category)) {
              groupedExams[category] = [];
            }

            groupedExams[category]!.add(data);
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Latest entrance exams for your stream",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.blueGrey,
                      fontWeight: FontWeight.w500),
                ),

                const SizedBox(height: 25),

                ...groupedExams.entries.map((entry) {
                  return Column(
                    children: [
                      _buildExamCategory(context, entry.key, entry.value),
                      const SizedBox(height: 30),
                    ],
                  );
                }).toList(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildExamCategory(BuildContext context, String title,
      List<Map<String, dynamic>> examsData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(10))),
            const SizedBox(width: 10),
            Text(title,
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87)),
          ],
        ),
        const SizedBox(height: 15),
        ...examsData.map((data) => _examCard(context, data)).toList(),
      ],
    );
  }

  Widget _examCard(BuildContext context, Map<String, dynamic> data) {

    Color examColor = _getColorFromString(data['color']);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(data['name'],
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: examColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10)),
                child: Text(
                  data['date'],
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: examColor),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(data['desc'],
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          ExamDetails(examData: data)),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent.withOpacity(0.05),
                foregroundColor: Colors.blueAccent,
                elevation: 0,
                shadowColor: Colors.transparent,
                splashFactory: NoSplash.splashFactory,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("View Full Details",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColorFromString(String? colorName) {
    switch (colorName) {
      case "blue":
        return Colors.blue;
      case "red":
        return Colors.redAccent;
      case "orange":
        return Colors.orange;
      case "indigo":
        return Colors.indigo;
      default:
        return Colors.blueAccent;
    }
  }
}