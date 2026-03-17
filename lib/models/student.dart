// Part A (b): Student model class containing student details
class Student {
  final String name;
  final String studentId;
  final String programme;
  final int level;

  Student({
    required this.name,
    required this.studentId,
    required this.programme,
    required this.level,
  });

  // Helper method for the CircleAvatar initial
  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';
}
