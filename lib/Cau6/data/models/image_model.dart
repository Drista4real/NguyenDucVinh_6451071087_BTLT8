class ImageModel {
  int? id;
  String path;

  ImageModel({this.id, required this.path});

  factory ImageModel.fromMap(Map<String, dynamic> json) => ImageModel(
    id: json['id'],
    path: json['path'],
  );

  Map<String, dynamic> toMap() => {'id': id, 'path': path};
}