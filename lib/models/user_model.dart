class UserModel {
  String name;
  String role;
  String learningStyle;
  List<String> subjects;

  UserModel({
    required this.name,
    required this.role,
    required this.learningStyle,
    required this.subjects,
  });

  // Convert object → JSON
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "role": role,
      "learningStyle": learningStyle,
      "subjects": subjects,
    };
  }

  // Convert JSON → object
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"],
      role: json["role"],
      learningStyle: json["learningStyle"],
      subjects: List<String>.from(json["subjects"]),
    );
  }
}