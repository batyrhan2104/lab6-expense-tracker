import 'package:flutter/material.dart';
import '../models/item_model.dart';

class DetailScreen extends StatelessWidget {
  final Expense expense;

  const DetailScreen({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Толық ақпарат'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 24),
                    Text('ID: ${expense.id}'),
                    const SizedBox(height: 8),
                    Text('Санаты: ${expense.category}'),
                    const SizedBox(height: 8),
                    Text('Сомасы: ${expense.amount.toStringAsFixed(0)} тг'),
                    const SizedBox(height: 8),
                    Text(
                      'Күйі: ${expense.isPaid ? "Төленді" : "Төленбеді"}',
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(context, true);
                },
                icon: const Icon(Icons.delete),
                label: const Text('Өшіру (Delete)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}