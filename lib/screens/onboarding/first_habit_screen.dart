import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class FirstHabitScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final Function(String name, String icon) onHabitSelected;

  const FirstHabitScreen({
    super.key,
    required this.onNext,
    required this.onSkip,
    required this.onHabitSelected,
  });

  @override
  State<FirstHabitScreen> createState() => _FirstHabitScreenState();
}

class _FirstHabitScreenState extends State<FirstHabitScreen> {
  String? _selectedHabit;

  final List<Map<String, dynamic>> _habits = [
    {
      'id': 'water',
      'name': 'Drink Water',
      'icon': 'droplet',
      'iconData': Icons.water_drop,
    },
    {
      'id': 'exercise',
      'name': 'Exercise',
      'icon': 'flame',
      'iconData': Icons.local_fire_department,
    },
    {
      'id': 'meditation',
      'name': 'Meditation',
      'icon': 'heart',
      'iconData': Icons.favorite,
    },
    {
      'id': 'reading',
      'name': 'Read',
      'icon': 'book',
      'iconData': Icons.menu_book,
    },
    {
      'id': 'gratitude',
      'name': 'Gratitude',
      'icon': 'handheart',
      'iconData': Icons.volunteer_activism,
    },
    {
      'id': 'sleep',
      'name': 'Sleep Early',
      'icon': 'target',
      'iconData': Icons.bedtime,
    },
  ];

  void _handleContinue() {
    if (_selectedHabit != null) {
      final habit = _habits.firstWhere((h) => h['id'] == _selectedHabit);
      widget.onHabitSelected(habit['name'], habit['icon']);
      widget.onNext();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkCharcoal,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.darkCharcoal.withBlue(60),
              AppColors.darkCharcoal,
              AppColors.darkCharcoal.withBlue(50),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with back and skip
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    TextButton(
                      onPressed: widget.onSkip,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 48),

                // Title
                const Text(
                  'Choose your first habit',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Pick one to get started.\nYou can add more later.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.7),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 48),

                // Habit Grid
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: _habits.length,
                    itemBuilder: (context, index) {
                      final habit = _habits[index];
                      final isSelected = _selectedHabit == habit['id'];

                      return _buildHabitCard(
                        name: habit['name'],
                        icon: habit['iconData'],
                        isSelected: isSelected,
                        onTap: () {
                          setState(() {
                            _selectedHabit = habit['id'];
                          });
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // Continue Button
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: _selectedHabit != null
                        ? AppColors.electricBlueGradient
                        : null,
                    color: _selectedHabit == null
                        ? Colors.white.withOpacity(0.1)
                        : null,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: _selectedHabit != null
                        ? [
                            BoxShadow(
                              color: AppColors.electricBlueStart.withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ]
                        : null,
                  ),
                  child: ElevatedButton(
                    onPressed: _selectedHabit != null ? _handleContinue : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      disabledBackgroundColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Progress indicator
                _buildProgressIndicator(2, 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHabitCard({
    required String name,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.electricBlueGradient : null,
          color: isSelected ? null : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppColors.electricBlueStart
                : Colors.white.withOpacity(0.1),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.electricBlueStart.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.2)
                    : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            if (isSelected) ...[
              const SizedBox(height: 8),
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: AppColors.electricBlueStart,
                  size: 16,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(int current, int total) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final isActive = index < current;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 32 : 8,
          height: 8,
          decoration: BoxDecoration(
            gradient: isActive ? AppColors.electricBlueGradient : null,
            color: isActive ? null : Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}