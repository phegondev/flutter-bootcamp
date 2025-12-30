import 'package:intl/intl.dart';



/// The [Task] class represents a single To-Do item in the application.
class Task {
  // Unique identifier for each task (usually a UUID)
  final String id;

  // The name or headline of the task
  final String title;

  // Detailed notes about the task
  final String description;

  // The deadline date for the task
  final DateTime dueDate;

  // Status of the task: true if finished, false if pending
  final bool isCompleted;

  // The exact timestamp when the task was first created
  final DateTime createdAt;

  /// Standard constructor for creating a new Task instance
  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    this.isCompleted = false, // Defaults to incomplete when created
    required this.createdAt,
  });

  /// Converts the Task object into a Map (JSON)
  /// This is used for saving the task to local storage (SharedPreferences)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      // DateTime objects must be converted to strings for JSON
      'dueDate': dueDate.toIso8601String(),
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// A Factory constructor to create a Task object from a JSON Map
  /// This is used when loading saved data back into the app
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      // Converts the saved string back into a usable DateTime object
      dueDate: DateTime.parse(json['dueDate']),
      isCompleted: json['isCompleted'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  /// Creates a copy of the existing Task but with specific fields updated.
  /// This is crucial for State Management (immutability).
  /// Instead of modifying the original task, we create a new version of it.
  /// //
    //this will be used whenever you need to update a piece of information about the task without replacing the entire object
  Task copyWith({
    String? title,
    String? description,
    DateTime? dueDate,
    bool? isCompleted,
  }) {
    return Task(
      id: id, // ID never changes
      title: title ?? this.title, // Use new title if provided, else keep old
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt, // Creation date never changes
    );
  }

  /// A helper getter that returns the due date in a human-readable format
  /// Example: "Dec 22, 2025"
  String get formattedDueDate {
    return DateFormat('MMM dd, yyyy').format(dueDate);
  }
  
}
