class Transaction {
  final String id;
  final String title;
  final double amount;
  final String type; // 'income' or 'expense'
  final DateTime date;
  final String? description;
  final String categoryName;
  final String accountName;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
    this.description,
    required this.categoryName,
    required this.accountName,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      title: json['title'],
      amount: (json['amount'] ?? 0).toDouble(),
      type: json['type'],
      date: DateTime.parse(json['date']),
      description: json['description'],
      categoryName: json['category']?['name'] ?? 'Uncategorized',
      accountName: json['account']?['name'] ?? 'Unknown Account',
    );
  }
}
