import '../models/counseling_flow_models.dart';

class CounselingFlowService {
  const CounselingFlowService();

  List<Map<String, dynamic>> getPhasesAsJson() {
    return getPhases().map((phase) => phase.toJson()).toList();
  }

  List<CounselingPhase> getPhases() {
    return const [
      CounselingPhase(
        index: 1,
        id: 'phase_1',
        title: 'Basic Student Information',
        description: 'Let us understand your current academic background.',
        questions: [
          CounselingQuestion(
            id: 'p1_q1_stage',
            question: 'What is your current class/stage?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: '10th', text: '10th'),
              CounselingOption(id: '12th', text: '12th'),
              CounselingOption(id: 'diploma', text: 'Diploma'),
              CounselingOption(id: 'college', text: 'College'),
            ],
          ),
          CounselingQuestion(
            id: 'p1_q2_stream',
            question: 'What is your current stream?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'science', text: 'Science', tags: ['tech', 'health', 'research']),
              CounselingOption(id: 'commerce', text: 'Commerce', tags: ['business', 'finance']),
              CounselingOption(id: 'arts', text: 'Arts/Humanities', tags: ['creative', 'civil']),
              CounselingOption(id: 'undecided', text: 'Not decided yet'),
            ],
          ),
          CounselingQuestion(
            id: 'p1_q3_subjects',
            question: 'Which subjects do you enjoy most? (Select up to 3)',
            type: CounselingQuestionType.multiChoice,
            minSelection: 1,
            maxSelection: 3,
            options: [
              CounselingOption(id: 'math', text: 'Math', tags: ['tech', 'finance']),
              CounselingOption(id: 'physics', text: 'Physics', tags: ['tech', 'research']),
              CounselingOption(id: 'biology', text: 'Biology', tags: ['health', 'research']),
              CounselingOption(id: 'cs', text: 'Computer Science', tags: ['tech', 'data']),
              CounselingOption(id: 'economics', text: 'Economics', tags: ['business', 'finance']),
              CounselingOption(id: 'accounts', text: 'Accounts', tags: ['finance']),
              CounselingOption(id: 'history', text: 'History/Political Science', tags: ['civil']),
              CounselingOption(id: 'english', text: 'English/Languages', tags: ['creative', 'communication']),
            ],
          ),
          CounselingQuestion(
            id: 'p1_q4_subject_style',
            question: 'What type of subjects do you prefer?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'numerical', text: 'Numbers and logic', tags: ['tech', 'finance']),
              CounselingOption(id: 'conceptual', text: 'Concepts and theories', tags: ['research', 'civil']),
              CounselingOption(id: 'practical', text: 'Practical and lab-based', tags: ['health', 'tech']),
              CounselingOption(id: 'creative', text: 'Creative and expressive', tags: ['creative']),
            ],
          ),
        ],
      ),
      CounselingPhase(
        index: 2,
        id: 'phase_2',
        title: 'Interest Discovery',
        description: 'Tell us what you genuinely enjoy doing.',
        questions: [
          CounselingQuestion(
            id: 'p2_q1_activities',
            question: 'Which activities do you enjoy most? (Select up to 2)',
            type: CounselingQuestionType.multiChoice,
            minSelection: 1,
            maxSelection: 2,
            options: [
              CounselingOption(id: 'coding', text: 'Building apps/websites', tags: ['tech', 'data']),
              CounselingOption(id: 'helping', text: 'Helping people solve problems', tags: ['health', 'civil']),
              CounselingOption(id: 'content', text: 'Designing/creating content', tags: ['creative']),
              CounselingOption(id: 'business_cases', text: 'Business ideas and case studies', tags: ['business', 'finance']),
              CounselingOption(id: 'experiments', text: 'Research and experiments', tags: ['research']),
              CounselingOption(id: 'leadership', text: 'Leading teams/events', tags: ['business', 'communication']),
            ],
          ),
          CounselingQuestion(
            id: 'p2_q2_problems',
            question: 'What type of problems do you like solving?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'logic', text: 'Logical and analytical', tags: ['tech', 'data']),
              CounselingOption(id: 'people', text: 'People and social impact', tags: ['health', 'civil']),
              CounselingOption(id: 'creative', text: 'Creative and open-ended', tags: ['creative']),
              CounselingOption(id: 'commercial', text: 'Business and money-related', tags: ['business', 'finance']),
            ],
          ),
          CounselingQuestion(
            id: 'p2_q3_motivation',
            question: 'You feel most motivated when:',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'challenge', text: 'I solve tough challenges', tags: ['tech', 'research']),
              CounselingOption(id: 'impact', text: 'I create positive impact', tags: ['health', 'civil']),
              CounselingOption(id: 'recognition', text: 'I achieve recognition', tags: ['business', 'creative']),
              CounselingOption(id: 'freedom', text: 'I get creative freedom', tags: ['creative', 'entrepreneur']),
            ],
          ),
          CounselingQuestion(
            id: 'p2_q4_explore',
            question: 'What do you usually explore online?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'tech_news', text: 'Technology and AI', tags: ['tech', 'data']),
              CounselingOption(id: 'career_tips', text: 'Career and exam guidance', tags: ['civil', 'research']),
              CounselingOption(id: 'market_news', text: 'Business and market trends', tags: ['business', 'finance']),
              CounselingOption(id: 'design_media', text: 'Design/media content', tags: ['creative']),
            ],
          ),
        ],
      ),
      CounselingPhase(
        index: 3,
        id: 'phase_3',
        title: 'Strength and Skills Analysis',
        description: 'Let us identify your strongest skills and abilities.',
        questions: [
          CounselingQuestion(
            id: 'p3_q1_strength',
            question: 'What is your strongest skill right now?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'analysis', text: 'Analytical thinking', tags: ['tech', 'data', 'finance']),
              CounselingOption(id: 'communication', text: 'Communication', tags: ['business', 'civil', 'creative']),
              CounselingOption(id: 'creativity', text: 'Creativity', tags: ['creative']),
              CounselingOption(id: 'leadership', text: 'Leadership', tags: ['business', 'entrepreneur']),
              CounselingOption(id: 'discipline', text: 'Discipline and consistency', tags: ['research', 'health']),
            ],
          ),
          CounselingQuestion(
            id: 'p3_q2_teamwork',
            question: 'How do you usually work in teams?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'lead', text: 'I lead the team', tags: ['business', 'entrepreneur']),
              CounselingOption(id: 'contribute', text: 'I contribute actively', tags: ['tech', 'health', 'creative']),
              CounselingOption(id: 'solo', text: 'I prefer independent work', tags: ['research', 'data']),
              CounselingOption(id: 'coordinate', text: 'I coordinate and communicate', tags: ['communication', 'civil']),
            ],
          ),
          CounselingQuestion(
            id: 'p3_q3_tools',
            question: 'Which of these can you do confidently?',
            type: CounselingQuestionType.multiChoice,
            minSelection: 1,
            maxSelection: 3,
            options: [
              CounselingOption(id: 'present', text: 'Present ideas clearly', tags: ['communication', 'business']),
              CounselingOption(id: 'excel', text: 'Analyze data in tools/sheets', tags: ['data', 'finance']),
              CounselingOption(id: 'design', text: 'Create designs/content', tags: ['creative']),
              CounselingOption(id: 'coding', text: 'Code basic programs', tags: ['tech', 'data']),
              CounselingOption(id: 'research', text: 'Research deeply on topics', tags: ['research', 'health']),
            ],
          ),
          CounselingQuestion(
            id: 'p3_q4_confidence',
            question: 'How confident are you in your current direction?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'very', text: 'Very confident'),
              CounselingOption(id: 'somewhat', text: 'Somewhat confident'),
              CounselingOption(id: 'uncertain', text: 'Still uncertain, need guidance'),
            ],
          ),
        ],
      ),
      CounselingPhase(
        index: 4,
        id: 'phase_4',
        title: 'Career Curiosity',
        description: 'Explore the careers you are curious about.',
        questions: [
          CounselingQuestion(
            id: 'p4_q1_domains',
            question: 'Which career domains are you curious about? (Select up to 3)',
            type: CounselingQuestionType.multiChoice,
            minSelection: 1,
            maxSelection: 3,
            options: [
              CounselingOption(id: 'software', text: 'Software / IT', tags: ['tech', 'data']),
              CounselingOption(id: 'ai', text: 'AI / Data Science', tags: ['tech', 'data']),
              CounselingOption(id: 'medical', text: 'Medical / Healthcare', tags: ['health']),
              CounselingOption(id: 'finance', text: 'Finance / Banking', tags: ['finance', 'business']),
              CounselingOption(id: 'management', text: 'Business / Management', tags: ['business', 'entrepreneur']),
              CounselingOption(id: 'design_media', text: 'Design / Media', tags: ['creative']),
              CounselingOption(id: 'civil_services', text: 'Civil Services / Government', tags: ['civil']),
              CounselingOption(id: 'research', text: 'Research / Academia', tags: ['research']),
            ],
          ),
          CounselingQuestion(
            id: 'p4_q2_reason',
            question: 'What drives your career interest most?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'passion', text: 'Passion and enjoyment'),
              CounselingOption(id: 'salary', text: 'Salary and growth'),
              CounselingOption(id: 'security', text: 'Stability and job security'),
              CounselingOption(id: 'impact', text: 'Social impact'),
              CounselingOption(id: 'family', text: 'Family guidance'),
            ],
          ),
          CounselingQuestion(
            id: 'p4_q3_work_environment',
            question: 'Which work environment suits you best?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'corporate', text: 'Corporate/office'),
              CounselingOption(id: 'field', text: 'Field/travel-based'),
              CounselingOption(id: 'lab', text: 'Lab/technical setup', tags: ['research', 'health']),
              CounselingOption(id: 'remote', text: 'Remote/flexible'),
              CounselingOption(id: 'startup', text: 'Startup/entrepreneurial', tags: ['entrepreneur', 'business']),
            ],
          ),
          CounselingQuestion(
            id: 'p4_q4_exposure',
            question: 'How much exposure do you have to careers?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'clear', text: 'I already have clarity'),
              CounselingOption(id: 'some', text: 'I know a few options'),
              CounselingOption(id: 'low', text: 'I need structured guidance'),
            ],
          ),
        ],
      ),
      CounselingPhase(
        index: 5,
        id: 'phase_5',
        title: 'Learning and Study Preferences',
        description: 'Understand your learning style for better planning.',
        questions: [
          CounselingQuestion(
            id: 'p5_q1_learning_style',
            question: 'How do you learn best?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'visual', text: 'Videos and visuals'),
              CounselingOption(id: 'reading', text: 'Reading books/notes'),
              CounselingOption(id: 'practical', text: 'Projects and practical tasks', tags: ['tech', 'creative']),
              CounselingOption(id: 'discussion', text: 'Group discussions and mentors', tags: ['communication']),
            ],
          ),
          CounselingQuestion(
            id: 'p5_q2_study_pattern',
            question: 'Which study pattern matches you?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'daily', text: 'Daily fixed schedule'),
              CounselingOption(id: 'flexible', text: 'Flexible but regular'),
              CounselingOption(id: 'burst', text: 'Short intense study sessions'),
              CounselingOption(id: 'guided', text: 'I perform better with guidance'),
            ],
          ),
          CounselingQuestion(
            id: 'p5_q3_preparation',
            question: 'Preferred preparation mode:',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'self', text: 'Self-study'),
              CounselingOption(id: 'coaching', text: 'Coaching/tuition'),
              CounselingOption(id: 'hybrid', text: 'Hybrid (self + coaching)'),
              CounselingOption(id: 'mentor', text: 'Mentor-led learning'),
            ],
          ),
          CounselingQuestion(
            id: 'p5_q4_challenges',
            question: 'What is your biggest study challenge?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'focus', text: 'Focus and concentration'),
              CounselingOption(id: 'consistency', text: 'Consistency'),
              CounselingOption(id: 'clarity', text: 'Career clarity'),
              CounselingOption(id: 'resources', text: 'Right resources/material'),
            ],
          ),
        ],
      ),
      CounselingPhase(
        index: 6,
        id: 'phase_6',
        title: 'Future Vision',
        description: 'Shape your long-term goals and ambitions.',
        questions: [
          CounselingQuestion(
            id: 'p6_q1_5year_goal',
            question: 'After 5 years, where do you see yourself?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'job', text: 'Working in a professional role'),
              CounselingOption(id: 'higher_studies', text: 'Pursuing higher studies'),
              CounselingOption(id: 'govt', text: 'Preparing for government exams', tags: ['civil']),
              CounselingOption(id: 'startup', text: 'Building a startup/business', tags: ['entrepreneur', 'business']),
            ],
          ),
          CounselingQuestion(
            id: 'p6_q2_priority',
            question: 'What matters most in your future career?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'interest', text: 'Interest and satisfaction'),
              CounselingOption(id: 'money', text: 'Salary and growth'),
              CounselingOption(id: 'balance', text: 'Work-life balance'),
              CounselingOption(id: 'impact', text: 'Social impact'),
            ],
          ),
          CounselingQuestion(
            id: 'p6_q3_location',
            question: 'Where would you prefer to study/work?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'home_city', text: 'Home city'),
              CounselingOption(id: 'india', text: 'Anywhere in India'),
              CounselingOption(id: 'abroad', text: 'Abroad'),
              CounselingOption(id: 'flexible', text: 'Flexible / open'),
            ],
          ),
          CounselingQuestion(
            id: 'p6_q4_ambition',
            question: 'How ambitious is your current goal?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'very_high', text: 'Very high (top institutes/roles)'),
              CounselingOption(id: 'high', text: 'High and balanced'),
              CounselingOption(id: 'stable', text: 'Stable and secure path'),
              CounselingOption(id: 'exploring', text: 'Still exploring options'),
            ],
          ),
        ],
      ),
      CounselingPhase(
        index: 7,
        id: 'phase_7',
        title: 'Career Guidance Result',
        description: 'Final alignment before generating your guidance summary.',
        questions: [
          CounselingQuestion(
            id: 'p7_q1_final_priority',
            question: 'Which should get top priority in your plan?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'career_fit', text: 'Best-fit career path'),
              CounselingOption(id: 'skill_build', text: 'Skills to build immediately'),
              CounselingOption(id: 'exam_course', text: 'Courses and entrance roadmap'),
              CounselingOption(id: 'opportunities', text: 'Internships and opportunities'),
            ],
          ),
          CounselingQuestion(
            id: 'p7_q2_emerging',
            question: 'Are you open to emerging careers (AI, new-age roles)?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'yes', text: 'Yes, definitely', tags: ['tech', 'data']),
              CounselingOption(id: 'maybe', text: 'Maybe, if guided'),
              CounselingOption(id: 'prefer_traditional', text: 'Prefer traditional careers'),
            ],
          ),
          CounselingQuestion(
            id: 'p7_q3_readiness',
            question: 'How ready are you to follow a weekly action plan?',
            type: CounselingQuestionType.singleChoice,
            options: [
              CounselingOption(id: 'ready', text: 'I am ready to start now'),
              CounselingOption(id: 'need_support', text: 'I need support and structure'),
              CounselingOption(id: 'need_time', text: 'I need more time to decide'),
            ],
          ),
        ],
      ),
    ];
  }

  CareerGuidanceResult generateCareerGuidanceSummary(
      Map<String, List<String>> answersByQuestionId,
      ) {
    final score = <String, int>{
      'tech': 0,
      'data': 0,
      'health': 0,
      'business': 0,
      'finance': 0,
      'creative': 0,
      'civil': 0,
      'research': 0,
      'entrepreneur': 0,
      'communication': 0,
    };

    final phases = getPhases();

    for (final phase in phases) {
      for (final question in phase.questions) {
        final selectedOptionIds = answersByQuestionId[question.id] ?? [];
        for (final selectedId in selectedOptionIds) {
          final option = question.options.where((opt) => opt.id == selectedId).firstOrNull;
          if (option == null) continue;

          for (final tag in option.tags) {
            score[tag] = (score[tag] ?? 0) + 1;
          }
        }
      }
    }

    final topTags = score.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final topThree = topTags.where((item) => item.value > 0).take(3).map((item) => item.key).toList();

    final stage = (answersByQuestionId['p1_q1_stage']?.isNotEmpty ?? false)
        ? answersByQuestionId['p1_q1_stage']!.first
        : '12th';

    final careerPaths = _careerPathsFromTags(topThree);
    final skills = _skillsFromTags(topThree);
    final courses = _coursesFromTags(topThree, stage);
    final opportunities = _opportunitiesFromTags(topThree);

    final summary =
        'Based on your interests, strengths, and goals, Guidance Mate suggests focusing on ${careerPaths.take(3).join(', ')}. '
        'Build skills like ${skills.take(3).join(', ')} and follow structured learning with projects and mentorship for better outcomes.';

    return CareerGuidanceResult(
      suggestedCareerPaths: careerPaths,
      skillsToLearn: skills,
      recommendedCourses: courses,
      futureOpportunities: opportunities,
      summary: summary,
    );
  }

  List<String> _careerPathsFromTags(List<String> tags) {
    final map = <String, List<String>>{
      'tech': ['Software Developer', 'AI Engineer', 'Cloud Engineer'],
      'data': ['Data Scientist', 'Data Analyst', 'Machine Learning Engineer'],
      'health': ['Doctor', 'Physiotherapist', 'Clinical Research Associate'],
      'business': ['Business Analyst', 'Marketing Manager', 'Operations Manager'],
      'finance': ['Chartered Accountant', 'Investment Analyst', 'Banking Professional'],
      'creative': ['UI/UX Designer', 'Graphic Designer', 'Content Strategist'],
      'civil': ['Civil Services', 'Public Policy Analyst', 'Law Professional'],
      'research': ['Research Scientist', 'Academic Researcher', 'Lab Specialist'],
      'entrepreneur': ['Startup Founder', 'Product Builder', 'Growth Strategist'],
      'communication': ['Corporate Communications', 'Trainer', 'Consultant'],
    };

    final results = <String>[];
    for (final tag in tags) {
      results.addAll(map[tag] ?? const []);
    }

    if (results.isEmpty) {
      return ['Software Developer', 'Business Analyst', 'UI/UX Designer'];
    }

    return results.toSet().take(5).toList();
  }

  List<String> _skillsFromTags(List<String> tags) {
    final map = <String, List<String>>{
      'tech': ['Programming Fundamentals', 'Problem Solving', 'System Design'],
      'data': ['Statistics', 'Python', 'Data Visualization'],
      'health': ['Biology Foundation', 'Empathy', 'Clinical Observation'],
      'business': ['Communication', 'Strategic Thinking', 'Team Management'],
      'finance': ['Financial Literacy', 'Excel/Sheets', 'Quantitative Aptitude'],
      'creative': ['Design Thinking', 'Visual Communication', 'Portfolio Building'],
      'civil': ['General Awareness', 'Writing Skills', 'Critical Thinking'],
      'research': ['Research Methods', 'Documentation', 'Analytical Reasoning'],
      'entrepreneur': ['Opportunity Analysis', 'Product Thinking', 'Execution'],
      'communication': ['Public Speaking', 'Presentation', 'Storytelling'],
    };

    final results = <String>[];
    for (final tag in tags) {
      results.addAll(map[tag] ?? const []);
    }

    if (results.isEmpty) {
      return ['Communication', 'Problem Solving', 'Digital Literacy'];
    }

    return results.toSet().take(6).toList();
  }

  List<String> _coursesFromTags(List<String> tags, String stage) {
    final isAfter10th = stage == '10th';

    if (tags.contains('tech') || tags.contains('data')) {
      return isAfter10th
          ? ['11th-12th with PCM', 'Diploma in Computer Engineering', 'Foundation Coding Course']
          : ['B.Tech (CSE/IT)', 'BCA', 'Data Science Certification'];
    }

    if (tags.contains('health')) {
      return isAfter10th
          ? ['11th-12th with PCB', 'Paramedical Foundation Courses', 'Biology Skill Bridge Program']
          : ['MBBS/BDS/BPT', 'B.Sc Nursing', 'Allied Health Sciences'];
    }

    if (tags.contains('business') || tags.contains('finance')) {
      return isAfter10th
          ? ['11th-12th Commerce', 'Business Foundation Program', 'Financial Basics Certificate']
          : ['BBA', 'B.Com', 'CA/CMA/CS Foundation'];
    }

    if (tags.contains('creative')) {
      return isAfter10th
          ? ['Design Foundation Program', 'Visual Arts Diploma', 'Creative Skills Bootcamp']
          : ['B.Des', 'BFA', 'Mass Communication / Animation Courses'];
    }

    return isAfter10th
        ? ['Stream Exploration Program', 'Aptitude and Career Foundation Course', 'Mentored Skill Program']
        : ['Career Readiness Program', 'Industry Certification', 'Internship Preparation Course'];
  }

  List<String> _opportunitiesFromTags(List<String> tags) {
    if (tags.contains('tech') || tags.contains('data')) {
      return ['Hackathons', 'Open-source projects', 'Tech internships', 'Coding competitions'];
    }

    if (tags.contains('health')) {
      return ['Hospital shadowing', 'Healthcare workshops', 'Biology research projects'];
    }

    if (tags.contains('business') || tags.contains('finance')) {
      return ['Startup challenges', 'Business case competitions', 'Finance internships'];
    }

    if (tags.contains('creative')) {
      return ['Portfolio projects', 'Design contests', 'Media internships'];
    }

    if (tags.contains('civil')) {
      return ['Debate/public policy clubs', 'Current affairs circles', 'Civil exam mentoring'];
    }

    return ['Career mentorship sessions', 'Skill-building internships', 'Career exploration bootcamps'];
  }
}
