import 'package:flutter/material.dart';
import '../utils/colors.dart';

class AchievementsScreen extends StatelessWidget {
  final VoidCallback onMenuTap;
  
  const AchievementsScreen({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with Menu Button
        Row(
          children: [
            IconButton(
              onPressed: onMenuTap,
              icon: const Icon(Icons.menu, color: Colors.white),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.electricBlueStart,
                padding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Achievements',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Your badges and milestones',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.gray400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        
        // Achievements Grid
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.0,
            children: [
              // Unlocked Achievements
              _buildAchievementCard(
                emoji: '🏆',
                title: 'First Week',
                description: 'Completed 7 days in a row',
                isUnlocked: true,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                ),
              ),
              _buildAchievementCard(
                emoji: '⭐',
                title: 'Habit Master',
                description: 'Added 5 different habits',
                isUnlocked: true,
                gradient: AppColors.greenGradient,
              ),
              _buildAchievementCard(
                emoji: '🔥',
                title: 'On Fire',
                description: '15 day streak achieved',
                isUnlocked: true,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFEC4899), Color(0xFFDB2777)],
                ),
              ),
              _buildAchievementCard(
                emoji: '💎',
                title: 'Diamond',
                description: '30 day streak unlocked',
                isUnlocked: true,
                gradient: AppColors.purpleGradient,
              ),
              
              // Locked Achievements
              _buildAchievementCard(
                emoji: '🔒',
                title: 'Century Club',
                description: 'Complete 100 days',
                isUnlocked: false,
              ),
              _buildAchievementCard(
                emoji: '🔒',
                title: 'Perfect Month',
                description: '30 perfect days in a row',
                isUnlocked: false,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementCard({
    required String emoji,
    required String title,
    required String description,
    required bool isUnlocked,
    Gradient? gradient,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: isUnlocked
            ? (gradient ?? AppColors.electricBlueGradient)
            : null,
        color: isUnlocked ? null : Colors.grey.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: isUnlocked
            ? null
            : Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 2,
                style: BorderStyle.solid,
              ),
        boxShadow: isUnlocked
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            emoji,
            style: TextStyle(
              fontSize: 48,
              color: isUnlocked ? Colors.white : Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              color: isUnlocked ? Colors.white : Colors.grey,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              color: isUnlocked ? Colors.white.withOpacity(0.8) : Colors.grey,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}