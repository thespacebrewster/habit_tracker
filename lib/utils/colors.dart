import 'package:flutter/material.dart';

class AppColors {
  // Background colors
  static const darkCharcoal = Color(0xFF1A1A1A);
  static const darkSlate = Color(0xFF0F172A);
  
  // Electric blue gradient colors
  static const electricBlueStart = Color(0xFF0EA5E9);
  static const electricBlueEnd = Color(0xFF1E3A8A);
  static const deepBlue = Color(0xFF1E40AF);
  
  // Cyan gradient
  static const cyanStart = Color(0xFF06B6D4);
  static const cyanEnd = Color(0xFF0891B2);
  
  // Purple gradient
  static const purpleStart = Color(0xFF8B5CF6);
  static const purpleEnd = Color(0xFF6366F1);
  
  // Green gradient (for success)
  static const greenStart = Color(0xFF10B981);
  static const greenEnd = Color(0xFF059669);
  
  // Orange gradient
  static const orangeStart = Color(0xFFF59E0B);
  static const orangeEnd = Color(0xFFD97706);
  
  // Pink gradient
  static const pinkStart = Color(0xFFEC4899);
  static const pinkEnd = Color(0xFFDB2777);
  
  // Text colors
  static const white = Colors.white;
  static const gray400 = Color(0xFF9CA3AF);
  static const blueText = Color(0xFFBFDBFE);
  
  // Washout color for corners
  static const washout = Color(0x66505050);
  
  // Gradients
  static const electricBlueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [electricBlueStart, electricBlueEnd],
  );
  
  static const cyanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cyanStart, cyanEnd],
  );
  
  static const purpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purpleStart, purpleEnd],
  );
  
  static const greenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [greenStart, greenEnd],
  );
}