import 'package:flutter/material.dart';

import '/core/theme/app_colors.dart';

class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FinTrack'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'Welcome back!',
              style: Theme.of(context).textTheme.headlineLarge,
            ),

            const SizedBox(height: 4),

            Text(
              'Here is your financial overview.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 24),

            // Balance Card
            Card(
              color: AppColors.primaryDark,
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Total Balance',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'RM 8,450.00',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Row(
                      children: [
                        Icon(
                          Icons.trending_up,
                          color: Colors.greenAccent,
                        ),

                        SizedBox(width: 6),

                        Text(
                          '+12.5% this month',
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Financial Summary',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    title: 'Income',
                    amount: 'RM 4,500',
                    icon: Icons.arrow_downward,
                    color: AppColors.income,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _summaryCard(
                    title: 'Expenses',
                    amount: 'RM 2,300',
                    icon: Icons.arrow_upward,
                    color: AppColors.expense,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Text(
              'Components Preview',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Transaction name',
                hintText: 'e.g. Groceries',
                prefixIcon: Icon(Icons.shopping_bag_outlined),
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {},
              child: const Text('Primary Button'),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {},
              child: const Text('Secondary Button'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String amount,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Icon(icon, color: color),

            const SizedBox(height: 12),

            Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              amount,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}