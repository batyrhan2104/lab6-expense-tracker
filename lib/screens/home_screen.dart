import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../models/user_profile.dart';
import 'add_item_screen.dart';
import 'detail_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final UserProfile userProfile;

  const HomeScreen({super.key, required this.userProfile});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Expense> _expenses = [
    Expense(
      id: '1',
      title: 'Түскі ас (Асхана)',
      amount: 1850,
      category: 'Тамақ',
      isPaid: true,
    ),
    Expense(
      id: '2',
      title: 'Автобус жолақысы',
      amount: 400,
      category: 'Көлік',
      isPaid: true,
    ),
    Expense(
      id: '3',
      title: 'Интернет төлемі',
      amount: 5500,
      category: 'Байланыс',
      isPaid: false,
    ),
    Expense(
      id: '4',
      title: 'Кеңсе тауарлары (дәптер, қалам)',
      amount: 1200,
      category: 'Оқу',
      isPaid: false,
    ),
    Expense(
      id: '5',
      title: 'Азық-түлік дүкені',
      amount: 4300,
      category: 'Азық-түлік',
      isPaid: true,
    ),
  ];

  double get _totalAmount {
    double sum = 0;
    for (final item in _expenses) {
      sum += item.amount;
    }
    return sum;
  }

  int get _paidCount {
    return _expenses.where((item) => item.isPaid).length;
  }

  Future<void> _openAddScreen() async {
    final Expense? newExpense = await Navigator.push<Expense>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddItemScreen(),
      ),
    );

    if (newExpense != null) {
      setState(() {
        _expenses.add(newExpense);
      });
    }
  }

  Future<void> _openDetailScreen(int index) async {
    final Expense current = _expenses[index];
    final bool? shouldDelete = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(expense: current),
      ),
    );

    if (shouldDelete == true) {
      setState(() {
        _expenses.removeAt(index);
      });
    } else {
      setState(() {});
    }
  }

  void _openProfileScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileScreen(
          userProfile: widget.userProfile,
          expenseCount: _expenses.length,
          totalAmount: _totalAmount,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Күнделікті шығындар трекері'),
        actions: [
          IconButton(
            onPressed: _openProfileScreen,
            icon: const Icon(Icons.person),
            tooltip: 'Профиль',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Қош келдіңіз, ${widget.userProfile.fullName}!',
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  'Жалпы шығын: ${_totalAmount.toStringAsFixed(0)} тг',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Жазбалар: ${_expenses.length} | Төленгені: $_paidCount',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: _expenses.isEmpty
                ? const Center(child: Text('Шығындар тізімі бос'))
                : ListView.builder(
                    itemCount: _expenses.length,
                    itemBuilder: (context, index) {
                      final expense = _expenses[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        child: ListTile(
                          onTap: () => _openDetailScreen(index),
                          leading: Checkbox(
                            value: expense.isPaid,
                            onChanged: (value) {
                              setState(() {
                                expense.isPaid = value ?? false;
                              });
                            },
                          ),
                          title: Text(expense.title),
                          subtitle: Text(
                            '${expense.category} • ${expense.isPaid ? "Төленді" : "Төленбеді"}',
                          ),
                          trailing: Text(
                            '${expense.amount.toStringAsFixed(0)} тг',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}