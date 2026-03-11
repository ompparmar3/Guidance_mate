import 'package:flutter/material.dart';
import '../models/counseling_flow_models.dart';
import '../services/counseling_flow_service.dart';


class CounselingPhase1 extends StatefulWidget {
  const CounselingPhase1({super.key});

  @override
  State<CounselingPhase1> createState() => _CounselingPhase1State();
}

class _CounselingPhase1State extends State<CounselingPhase1> {
  final CounselingFlowService _flowService = const CounselingFlowService();

  List<CounselingPhase> _phases = [];
  final Map<String, List<String>> _answersByQuestionId = {};

  int _phaseIndex = 0;
  int _questionIndex = 0;
  bool _isGenerating = false;
  CareerGuidanceResult? _guidanceResult;

  @override
  void initState() {
    super.initState();
    _phases = _flowService.getPhases();
  }

  List<CounselingPhase> get _resolvedPhases {
    if (_phases.isEmpty) {
      _phases = _flowService.getPhases();
    }
    return _phases;
  }

  CounselingPhase get _currentPhase => _resolvedPhases[_phaseIndex];

  CounselingQuestion get _currentQuestion => _currentPhase.questions[_questionIndex];

  int get _totalQuestions => _resolvedPhases.fold(0, (sum, phase) => sum + phase.questions.length);

  int get _answeredQuestionPosition {
    int previous = 0;
    for (int index = 0; index < _phaseIndex; index++) {
      previous += _resolvedPhases[index].questions.length;
    }
    return previous + _questionIndex + 1;
  }

  bool get _canContinue {
    final selected = _answersByQuestionId[_currentQuestion.id] ?? [];
    return selected.length >= _currentQuestion.minSelection;
  }

  void _toggleOption(String optionId) {
    final selected = [...(_answersByQuestionId[_currentQuestion.id] ?? <String>[])];

    if (_currentQuestion.type == CounselingQuestionType.singleChoice) {
      _answersByQuestionId[_currentQuestion.id] = [optionId];
    } else {
      if (selected.contains(optionId)) {
        selected.remove(optionId);
      } else {
        if (selected.length >= _currentQuestion.maxSelection) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('You can select up to ${_currentQuestion.maxSelection} options.'),
            ),
          );
          return;
        }
        selected.add(optionId);
      }
      _answersByQuestionId[_currentQuestion.id] = selected;
    }

    setState(() {});
  }

  Future<void> _goNext() async {
    if (!_canContinue || _isGenerating) return;

    final bool isLastQuestionInPhase = _questionIndex == _currentPhase.questions.length - 1;
    final bool isLastPhase = _phaseIndex == _resolvedPhases.length - 1;

    if (isLastPhase && isLastQuestionInPhase) {
      setState(() {
        _isGenerating = true;
      });

      await Future<void>.delayed(const Duration(milliseconds: 800));

      final result = _flowService.generateCareerGuidanceSummary(_answersByQuestionId);

      if (!mounted) return;

      setState(() {
        _guidanceResult = result;
        _isGenerating = false;
      });
      return;
    }

    setState(() {
      if (isLastQuestionInPhase) {
        _phaseIndex += 1;
        _questionIndex = 0;
      } else {
        _questionIndex += 1;
      }
    });
  }

  void _goBack() {
    if (_guidanceResult != null) {
      setState(() {
        _guidanceResult = null;
      });
      return;
    }

    if (_questionIndex > 0) {
      setState(() {
        _questionIndex -= 1;
      });
      return;
    }

    if (_phaseIndex > 0) {
      setState(() {
        _phaseIndex -= 1;
        _questionIndex = _resolvedPhases[_phaseIndex].questions.length - 1;
      });
      return;
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black87),
          onPressed: _goBack,
        ),
        title: const Text(
          'Career Counseling',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w700),
        ),
      ),
      body: _guidanceResult == null ? _buildQuestionFlow() : _buildGuidanceResult(),
    );
  }

  Widget _buildQuestionFlow() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: _answeredQuestionPosition / _totalQuestions,
                minHeight: 8,
                backgroundColor: Colors.blue.shade50,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.blueAccent),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Phase ${_currentPhase.index} of ${_resolvedPhases.length}: ${_currentPhase.title}',
              style: TextStyle(
                color: Colors.blueGrey.shade700,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _currentPhase.description,
              style: TextStyle(color: Colors.blueGrey.shade500, fontSize: 13),
            ),
            const SizedBox(height: 18),
            Text(
              _currentQuestion.question,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                height: 1.2,
              ),
            ),
            if (_currentQuestion.type == CounselingQuestionType.multiChoice)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Select ${_currentQuestion.minSelection} to ${_currentQuestion.maxSelection} options',
                  style: TextStyle(color: Colors.blueGrey.shade500, fontSize: 13),
                ),
              ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: _currentQuestion.options.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final option = _currentQuestion.options[index];
                  final selected = _answersByQuestionId[_currentQuestion.id]?.contains(option.id) ?? false;
                  return _buildOptionTile(
                    text: option.text,
                    selected: selected,
                    onTap: () => _toggleOption(option.id),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _canContinue && !_isGenerating ? _goNext : null,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.blue.shade100,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: _isGenerating
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : const Text(
                  'Continue',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? Colors.blueAccent.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? Colors.blueAccent : Colors.blue.shade50,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 15,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            Icon(
              selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: selected ? Colors.blueAccent : Colors.blueGrey.shade300,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuidanceResult() {
    final result = _guidanceResult!;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Colors.blueAccent, Color(0xFF287BFF)],
                ),
              ),
              child: const Text(
                'Your Career Guidance Summary',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 12),
            _buildResultCard('Suggested Career Paths', result.suggestedCareerPaths),
            _buildResultCard('Skills to Learn', result.skillsToLearn),
            _buildResultCard('Recommended Courses', result.recommendedCourses),
            _buildResultCard('Future Opportunities', result.futureOpportunities),
            const SizedBox(height: 12),
            const Text(
              'Counselor Note',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.blue.shade50),
              ),
              child: Text(
                result.summary,
                style: TextStyle(color: Colors.blueGrey.shade700, height: 1.4),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: const Text('Finish Counseling', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, List<String> items) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blue.shade50),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          ...items.map(
                (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(Icons.circle, size: 6, color: Colors.blueAccent),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: TextStyle(color: Colors.blueGrey.shade700),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}