class Habit {
  final String id;
  final String name;
  final String icon;
  int streak;
  bool completed;
  Map<String, bool> history; // date -> completed status

  Habit({
    required this.id,
    required this.name,
    required this.icon,
    this.streak = 0,
    this.completed = false,
    Map<String, bool>? history,
  }) : history = history ?? {};

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'streak': streak,
      'completed': completed,
      'history': history,
    };
  }

  // Create from JSON
  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      streak: json['streak'] ?? 0,
      completed: json['completed'] ?? false,
      history: Map<String, bool>.from(json['history'] ?? {}),
    );
  }

  // Copy with method for updates
  Habit copyWith({
    String? id,
    String? name,
    String? icon,
    int? streak,
    bool? completed,
    Map<String, bool>? history,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      streak: streak ?? this.streak,
      completed: completed ?? this.completed,
      history: history ?? this.history,
    );
  }
}
