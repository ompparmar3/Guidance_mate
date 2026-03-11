import 'package:flutter/material.dart';

class ExamDetails extends StatelessWidget {
  final Map<String, dynamic> examData;

  const ExamDetails({super.key, required this.examData});

  @override
  Widget build(BuildContext context) {

    List toppers = examData['toppers'] ?? [];
    List coachingList = examData['coachingList'] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          examData['name'] ?? "Exam Details",
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.blueAccent],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.school_rounded,
                      color: Colors.white, size: 30),
                  const SizedBox(height: 10),
                  Text(
                    "${examData['name']} Full Overview",
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Details
            _buildSectionTitle("Exam Details"),
            const SizedBox(height: 10),
            Text(
              examData['fullDesc'] ??
                  "No detailed description available.",
              style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                  height: 1.6),
            ),

            const SizedBox(height: 25),

            // Video
            if (examData['ytLink'] != null) ...[
              _buildSectionTitle("Video Guide"),
              const SizedBox(height: 12),
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Center(
                  child: Icon(Icons.play_circle_fill_rounded,
                      color: Colors.white, size: 60),
                ),
              ),
              const SizedBox(height: 25),
            ],

            // Links
            _buildSectionTitle("Reading & Reference Links"),
            const SizedBox(height: 12),

            if (examData['officialLink'] != null)
              _buildLinkItem(Icons.language, "Official Website",
                  examData['officialLink']),

            if (examData['booksLink'] != null)
              _buildLinkItem(Icons.menu_book,
                  "Best Preparation Books", examData['booksLink']),

            if (examData['papersLink'] != null)
              _buildLinkItem(Icons.article,
                  "Previous Year Papers", examData['papersLink']),

            const SizedBox(height: 25),

            // Toppers
            if (toppers.isNotEmpty) ...[
              _buildSectionTitle("Last Year Top Rankers"),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: toppers.map((topper) {
                    return _buildTopperCard(
                      topper['name'],
                      topper['rank'],
                      topper['score'],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 25),
            ],

            // Coaching
            if (coachingList.isNotEmpty) ...[
              _buildSectionTitle("Best Coaching Recommendation"),
              const SizedBox(height: 12),
              ...coachingList.map((coach) {
                return _buildCoachingCard(
                  coach['name'],
                  coach['desc'],
                  _getColorFromString(coach['color']),
                );
              }).toList(),
            ],

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title,
        style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87));
  }

  Widget _buildLinkItem(IconData icon, String title, String link) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(link,
          style:
          const TextStyle(fontSize: 12, color: Colors.blue)),
      trailing: const Icon(Icons.open_in_new,
          size: 18, color: Colors.grey),
      onTap: () {},
    );
  }

  Widget _buildTopperCard(String name, String rank, String score) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          const CircleAvatar(radius: 25),
          const SizedBox(height: 8),
          Text(name ?? "",
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 13)),
          Text(rank ?? "",
              style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 12)),
          Text(score ?? "",
              style: const TextStyle(
                  color: Colors.black54, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildCoachingCard(
      String name, String desc, Color brandColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: brandColor.withOpacity(0.1),
            child: Icon(Icons.star_rounded, color: brandColor),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name ?? "",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                Text(desc ?? "",
                    style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54)),
              ],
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
        return Colors.red;
      case "orange":
        return Colors.orange;
      case "indigo":
        return Colors.indigo;
      default:
        return Colors.blueAccent;
    }
  }
}