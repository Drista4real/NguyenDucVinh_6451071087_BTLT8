class NoteModel {
  int? id;
  String title;
  String content;
  int categoryId;
  String? categoryName; // Để hiển thị tên danh mục mà không cần query thêm

  NoteModel({this.id, required this.title, required this.content, required this.categoryId, this.categoryName});

  factory NoteModel.fromMap(Map<String, dynamic> json) => NoteModel(
    id: json['id'],
    title: json['title'],
    content: json['content'],
    categoryId: json['categoryId'],
    categoryName: json['categoryName'], // Lấy từ kết quả JOIN
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'content': content,
    'categoryId': categoryId,
  };
}