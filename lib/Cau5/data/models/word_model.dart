class WordModel {
  int? id;
  String word;
  String meaning;

  WordModel({this.id, required this.word, required this.meaning});

  factory WordModel.fromMap(Map<String, dynamic> json) => WordModel(
    id: json['id'],
    word: json['word'],
    meaning: json['meaning'],
  );

  Map<String, dynamic> toMap() => {'id': id, 'word': word, 'meaning': meaning};
}