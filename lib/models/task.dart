// Part A (c): Task model class with serialization support for local storage
class Task {
  final String title;
  final String courseCode;
  final DateTime dueDate;
  bool isComplete;

  Task({
    required this.title,
    required this.courseCode,
    required this.dueDate,
    this.isComplete = false,
  });

  // Convert a Task object into a map for saving to SharedPreferences
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'courseCode': courseCode,
      'dueDate': dueDate.toIso8601String(),
      'isComplete': isComplete,
    };
  }

  // Create a Task object from a map (loaded from SharedPreferences)
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      courseCode: json['courseCode'],
      dueDate: DateTime.parse(json['dueDate']),
      isComplete: json['isComplete'],
    );
  }
}
