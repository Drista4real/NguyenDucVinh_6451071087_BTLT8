class CourseModel {
  int? id;
  String name;

  CourseModel({this.id, required this.name});

  factory CourseModel.fromMap(Map<String, dynamic> json) =>
      CourseModel(id: json['id'], name: json['name']);

  Map<String, dynamic> toMap() => {'id': id, 'name': name};
}