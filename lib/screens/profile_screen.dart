import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final UserProfile userProfile;
  final int expenseCount;
  final double totalAmount;

  const ProfileScreen({
    super.key,
    required this.userProfile,
    required this.expenseCount,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Пайдаланушы профилі'),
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
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          child: Icon(Icons.person, size: 32),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                userProfile.fullName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(userProfile.role),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text('Email: ${userProfile.email}'),
                    const SizedBox(height: 8),
                    Text('Шығын саны: $expenseCount'),
                    const SizedBox(height: 8),
                    Text('Жалпы шығын: ${totalAmount.toStringAsFixed(0)} тг'),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('Аккаунттан шығу'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}