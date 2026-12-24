const categories = ['Food', 'Transport', 'Data', 'Other'];

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.isIncome,
  });
  final String id, title, category;
  final double amount;
  final DateTime date;
  final bool isIncome;
}
