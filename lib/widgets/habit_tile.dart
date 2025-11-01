import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../utils/colors.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  final VoidCallback onTap;

  const HabitTile({
    super.key,
    required this.habit,
    required this.onTap,
  });

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'heart':
        return Icons.favorite;
      case 'droplet':
        return Icons.water_drop;
      case 'flame':
        return Icons.local_fire_department;
      case 'book':
        return Icons.menu_book;
      case 'handheart':
        return Icons.volunteer_activism;
      case 'phoneoff':
        return Icons.phone_disabled;
      case 'target':
        return Icons.track_changes;
      case 'zap':
        return Icons.bolt;
      default:
        return Icons.check_circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: habit.completed
              ? AppColors.cyanGradient
              : AppColors.electricBlueGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: habit.completed
                  ? AppColors.cyanStart.withOpacity(0.4)
                  : AppColors.electricBlueStart.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon and Streak
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getIcon(habit.icon),
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        habit.streak.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.local_fire_department,
                        color: Colors.orange,
                        size: 20,
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),

              // Habit Name
              Text(
                habit.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Streak Text and Checkbox
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${habit.streak} day streak',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                    ),
                  ),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: habit.completed
                          ? Colors.white
                          : Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: habit.completed
                          ? null
                          : Border.all(
                              color: Colors.white.withOpacity(0.4),
                              width: 2,
                            ),
                    ),
                    child: habit.completed
                        ? const Icon(
                            Icons.check,
                            color: AppColors.electricBlueEnd,
                            size: 20,
                          )
                        : null,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}