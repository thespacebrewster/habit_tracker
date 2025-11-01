import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/habit_provider.dart';
import '../dashboard_screen.dart';
import 'welcome_screen.dart';
import 'goal_selection_screen.dart';
import 'first_habit_screen.dart';
import 'completion_screen.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  
  String? _firstHabitName;
  String? _firstHabitIcon;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 3) {
      setState(() {
        _currentPage++;
      });
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipToEnd() {
    setState(() {
      _currentPage = 3;
    });
    _pageController.animateToPage(
      3,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _completeOnboarding() {
    final provider = Provider.of<HabitProvider>(context, listen: false);
    
    // Add the first habit if one was selected
    if (_firstHabitName != null && _firstHabitIcon != null) {
      provider.addHabit(_firstHabitName!, _firstHabitIcon!);
    }
    
    // Mark onboarding as complete
    provider.completeOnboarding();
    
    // Navigate to dashboard
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const DashboardScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(), // Disable swipe
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        children: [
          // Screen 1: Welcome
          WelcomeScreen(
            onNext: _nextPage,
          ),

          // Screen 2: Goal Selection
          GoalSelectionScreen(
            onNext: _nextPage,
            onSkip: _skipToEnd,
          ),

          // Screen 3: First Habit
          FirstHabitScreen(
            onNext: _nextPage,
            onSkip: _skipToEnd,
            onHabitSelected: (name, icon) {
              _firstHabitName = name;
              _firstHabitIcon = icon;
            },
          ),

          // Screen 4: Completion
          CompletionScreen(
            onComplete: _completeOnboarding,
          ),
        ],
      ),
    );
  }
}