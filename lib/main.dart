import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/habit_provider.dart';
import 'screens/dashboard_screen.dart';
import 'screens/onboarding/onboarding_flow.dart';
import 'utils/colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HabitProvider(),
      child: MaterialApp(
        title: 'Habit Tracker',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: AppColors.darkCharcoal,
          fontFamily: 'Inter',
        ),
        home: Consumer<HabitProvider>(
          builder: (context, provider, child) {
            // Show onboarding for first-time users
            if (provider.isFirstVisit) {
              return const OnboardingFlow();
            }
            // Otherwise go straight to dashboard
            return const DashboardScreen();
          },
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}