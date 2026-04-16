class StudySession {
  int duration;
  DateTime date;

  StudySession({required this.duration, required this.date});

  Map<String, dynamic> toJson() {
    return {
      "duration": duration,
      "date": date.toIso8601String(),
    };
  }

  factory StudySession.fromJson(Map<String, dynamic> json) {
    return StudySession(
      duration: json["duration"],
      date: DateTime.parse(json["date"]),
    );
  }
}