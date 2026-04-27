class TaskModel {
  int? id;
  String title;
  bool isDone;

  TaskModel({this.id, required this.title, this.isDone = false});

  // Chuyển từ Map (SQLite)
  factory TaskModel.fromMap(Map<String, dynamic> json) => TaskModel(
    id: json['id'],
    title: json['title'],
    isDone: json['isDone'] == 1,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'isDone': isDone ? 1 : 0,
  };

  // Chuyển sang JSON để Export/Import
  Map<String, dynamic> toJson() => {'title': title, 'isDone': isDone};

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      TaskModel(title: json['title'], isDone: json['isDone']);
}