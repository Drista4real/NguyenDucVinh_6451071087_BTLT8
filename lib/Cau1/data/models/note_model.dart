class NoteModel {
  int? id;
  String title;
  String content;

  NoteModel({this.id, required this.title, required this.content});

  // Chuyển từ Map (Database) sang Object
  factory NoteModel.fromMap(Map<String, dynamic> json) => NoteModel(
    id: json['id'],
    title: json['title'],
    content: json['content'],
  );

  // Chuyển từ Object sang Map để lưu vào Database
  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'content': content,
  };
}