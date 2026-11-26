class Expense {
  final String id;
  final String title;
  final double amount;
  final String category;
  bool isPaid;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    this.isPaid = false,
  });
}