enum CounselingQuestionType { singleChoice, multiChoice }

class CounselingOption {
  final String id;
  final String text;
  final List<String> tags;

  const CounselingOption({
    required this.id,
    required this.text,
    this.tags = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'tags': tags,
    };
  }
}

class CounselingQuestion {
  final String id;
  final String question;
  final CounselingQuestionType type;
  final List<CounselingOption> options;
  final int minSelection;
  final int maxSelection;

  const CounselingQuestion({
    required this.id,
    required this.question,
    required this.type,
    required this.options,
    this.minSelection = 1,
    this.maxSelection = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'type': type.name,
      'minSelection': minSelection,
      'maxSelection': maxSelection,
      'options': options.map((option) => option.toJson()).toList(),
    };
  }
}

class CounselingPhase {
  final int index;
  final String id;
  final String title;
  final String description;
  final List<CounselingQuestion> questions;

  const CounselingPhase({
    required this.index,
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });

  Map<String, dynamic> toJson() {
    return {
      'index': index,
      'id': id,
      'title': title,
      'description': description,
      'questions': questions.map((question) => question.toJson()).toList(),
    };
  }
}

class CareerGuidanceResult {
  final List<String> suggestedCareerPaths;
  final List<String> skillsToLearn;
  final List<String> recommendedCourses;
  final List<String> futureOpportunities;
  final String summary;

  const CareerGuidanceResult({
    required this.suggestedCareerPaths,
    required this.skillsToLearn,
    required this.recommendedCourses,
    required this.futureOpportunities,
    required this.summary,
  });

  Map<String, dynamic> toJson() {
    return {
      'suggestedCareerPaths': suggestedCareerPaths,
      'skillsToLearn': skillsToLearn,
      'recommendedCourses': recommendedCourses,
      'futureOpportunities': futureOpportunities,
      'summary': summary,
    };
  }
}
