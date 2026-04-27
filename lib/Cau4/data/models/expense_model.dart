class ExpenseModel {
  int? id;
  double amount;
  String note;
  int categoryId;
  String? categoryName;

  ExpenseModel({this.id, required this.amount, required this.note, required this.categoryId, this.categoryName});

  factory ExpenseModel.fromMap(Map<String, dynamic> json) => ExpenseModel(
    id: json['id'],
    amount: json['amount'],
    note: json['note'],
    categoryId: json['categoryId'],
    categoryName: json['categoryName'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'amount': amount,
    'note': note,
    'categoryId': categoryId,
  };
}