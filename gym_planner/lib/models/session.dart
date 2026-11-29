class Session{
  String day;
  String title;
  List<String> muscles;

  Session({required this.day, required this.title, required this.muscles});

  @override
  String toString() {
    return 'Session{day: $day, title: $title, muscles: $muscles}';
  }
}