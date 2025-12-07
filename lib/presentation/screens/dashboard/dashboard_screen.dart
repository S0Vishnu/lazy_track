import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/date_formatters.dart';
import '../../../presentation/providers/auth_providers.dart';
import '../../../presentation/providers/reminder_providers.dart';
import '../../../presentation/providers/transaction_providers.dart';
import '../reminders/reminder_list_screen.dart';
import '../transactions/transaction_list_screen.dart';
import '../settings/settings_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserStreamProvider);
    final userId = userAsync.value?.id;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: userId == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGreeting(context, ref),
                  const SizedBox(height: 24),
                  _buildRemindersSection(context, ref, userId),
                  const SizedBox(height: 24),
                  _buildMoneySection(context, ref, userId),
                ],
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Reminders'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Money'),
        ],
        onTap: (index) {
          switch (index) {
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReminderListScreen()),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TransactionListScreen()),
              );
              break;
          }
        },
      ),
    );
  }

  Widget _buildGreeting(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserStreamProvider);
    final userName = userAsync.value?.displayName ?? userAsync.value?.email ?? 'User';
    final greeting = _getGreeting();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$greeting, $userName',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              DateFormatters.formatDateDisplay(DateTime.now()),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRemindersSection(
    BuildContext context,
    WidgetRef ref,
    String userId,
  ) {
    final remindersAsync = ref.watch(upcomingRemindersProvider(userId));

    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ReminderListScreen()),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Reminders',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              const SizedBox(height: 16),
              remindersAsync.when(
                data: (reminders) {
                  final todayReminders = reminders
                      .where((r) => DateFormatters.isToday(r.date))
                      .length;
                  if (reminders.isEmpty) {
                    return const Text('No upcoming reminders');
                  }
                  final next = reminders.first;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$todayReminders reminders due today'),
                      const SizedBox(height: 8),
                      Text(
                        'Next: ${next.title}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        DateFormatters.formatTimeDisplay(next.time),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  );
                },
                loading: () => const CircularProgressIndicator(),
                error: (_, __) => const Text('Error loading reminders'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoneySection(
    BuildContext context,
    WidgetRef ref,
    String userId,
  ) {
    final transactionsAsync = ref.watch(
      transactionsStreamProvider(
        TransactionFilter(userId: userId),
      ),
    );

    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TransactionListScreen()),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Money',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              const SizedBox(height: 16),
              transactionsAsync.when(
                data: (transactions) {
                  final now = DateTime.now();
                  final thisMonth = transactions.where((t) {
                    return t.date.year == now.year && t.date.month == now.month;
                  }).toList();

                  double income = 0;
                  double expense = 0;
                  for (final t in thisMonth) {
                    if (t.type.toString().contains('income')) {
                      income += t.amount;
                    } else {
                      expense += t.amount;
                    }
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'This Month',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Income',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                '\$${income.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Expense',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                '\$${expense.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Balance',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                '\$${(income - expense).toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  );
                },
                loading: () => const CircularProgressIndicator(),
                error: (_, __) => const Text('Error loading transactions'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }
}

