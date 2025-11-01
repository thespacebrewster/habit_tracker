import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit.dart';

class HabitProvider extends ChangeNotifier {
  List<Habit> _habits = [];
  String _currentView = 'dashboard';
  bool _isFirstVisit = true;

  List<Habit> get habits => _habits;
  String get currentView => _currentView;
  bool get isFirstVisit => _isFirstVisit;

  int get totalHabits => _habits.length;
  int get completedToday => _habits.where((h) => h.completed).length;
  int get bestStreak => _habits.isEmpty ? 0 : _habits.map((h) => h.streak).reduce((a, b) => a > b ? a : b);

  HabitProvider() {
    _loadHabits();
    _loadFirstVisitStatus();
  }

  // Load habits from storage
  Future<void> _loadHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final habitsJson = prefs.getString('habits');
    
    if (habitsJson != null) {
      final List<dynamic> decoded = json.decode(habitsJson);
      _habits = decoded.map((json) => Habit.fromJson(json)).toList();
    } else {
      // Initialize with sample habits
      _habits = [
        Habit(
          id: '1',
          name: 'Morning Meditation',
          icon: 'heart',
          streak: 7,
        ),
        Habit(
          id: '2',
          name: 'Drink 8 Glasses of Water',
          icon: 'droplet',
          streak: 12,
          completed: true,
        ),
        Habit(
          id: '3',
          name: 'Exercise 30 Minutes',
          icon: 'flame',
          streak: 5,
        ),
        Habit(
          id: '4',
          name: 'Read for 20 Minutes',
          icon: 'book',
          streak: 3,
          completed: true,
        ),
        Habit(
          id: '5',
          name: 'Practice Gratitude',
          icon: 'handheart',
          streak: 15,
        ),
        Habit(
          id: '6',
          name: 'No Social Media',
          icon: 'phoneoff',
          streak: 2,
        ),
      ];
      await _saveHabits();
    }
    
    notifyListeners();
  }

  // Save habits to storage
  Future<void> _saveHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final habitsJson = json.encode(_habits.map((h) => h.toJson()).toList());
    await prefs.setString('habits', habitsJson);
  }

  // Load first visit status
  Future<void> _loadFirstVisitStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isFirstVisit = prefs.getBool('isFirstVisit') ?? true;
    notifyListeners();
  }

  // Complete onboarding
  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstVisit', false);
    _isFirstVisit = false;
    notifyListeners();
  }

  // Toggle habit completion
  void toggleHabit(String id) {
    final index = _habits.indexWhere((h) => h.id == id);
    if (index != -1) {
      _habits[index] = _habits[index].copyWith(
        completed: !_habits[index].completed,
      );
      _saveHabits();
      notifyListeners();
    }
  }

  // Add new habit
  void addHabit(String name, String icon) {
  final newHabit = Habit(
    id: DateTime.now().toString(),
    name: name,
    icon: icon,
    completed: false,
    streak: 0,
  );
  _habits.add(newHabit);
  _saveHabits();
  notifyListeners();
}

  // Update habit
  void updateHabit(String id, String name, String icon) {
    final index = _habits.indexWhere((h) => h.id == id);
    if (index != -1) {
      _habits[index] = _habits[index].copyWith(
        name: name,
        icon: icon,
      );
      _saveHabits();
      notifyListeners();
    }
  }

  // Delete habit
  void deleteHabit(String id) {
    _habits.removeWhere((h) => h.id == id);
    _saveHabits();
    notifyListeners();
  }

  // Change view
  void setCurrentView(String view) {
    _currentView = view;
    notifyListeners();
  }
}