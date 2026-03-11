import 'package:flutter/material.dart';
import '../widgets/onboarding_slide_card.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  late final PageController _pageController;
  int _currentPage = 0;

  final List<_OnboardingSlideData> _slides = const [
    _OnboardingSlideData(
      title: 'Welcome to Guidance Mate',
      subtitle: 'Your smart companion for planning courses, careers, and college goals.',
      icon: Icons.explore_rounded,
      illustrationPath: 'assets/images/img14.jpg',
    ),
    _OnboardingSlideData(
      title: 'Get AI Career Guidance',
      subtitle: 'Chat with AI to discover career options based on your interests and strengths.',
      icon: Icons.smart_toy_rounded,
      illustrationPath: 'assets/images/img10.jpg',
    ),
    _OnboardingSlideData(
      title: 'Explore Opportunities',
      subtitle: 'Find courses, exams, internships, scholarships, and top colleges in one place.',
      icon: Icons.school_rounded,
      illustrationPath: 'assets/images/img12.jpg',
    ),
    _OnboardingSlideData(
      title: 'Start Your Journey',
      subtitle: 'Set up your profile and begin your personalized guidance experience.',
      icon: Icons.rocket_launch_rounded,
      illustrationPath: 'assets/images/img9.jpg',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _goToNext() {
    if (_currentPage == _slides.length - 1) {
      _goToLogin();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _slides.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Guidance Mate',
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: _goToLogin,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (value) {
                    setState(() {
                      _currentPage = value;
                    });
                  },
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return OnboardingSlideCard(
                      title: slide.title,
                      subtitle: slide.subtitle,
                      icon: slide.icon,
                      illustrationPath: slide.illustrationPath,
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                      (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: _currentPage == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.blueAccent : Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _goToNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLastPage ? 'Get Started' : 'Next',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlideData {
  final String title;
  final String subtitle;
  final IconData icon;
  final String illustrationPath;

  const _OnboardingSlideData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.illustrationPath,
  });
}
