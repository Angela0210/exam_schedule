// модел за еден испит
class Exam {
  String subjectName;
  DateTime dateTime;
  List<String> rooms;

  Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });
}
