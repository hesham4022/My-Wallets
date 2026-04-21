import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/core/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:table_calendar/table_calendar.dart';

class CalenderPage extends StatefulWidget {
  const CalenderPage({super.key});

  @override
  State<CalenderPage> createState() => _CalenderPageState();
}

class _CalenderPageState extends State<CalenderPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        final transactions = state.transactions.where((tx) {
          final selected = _selectedDay;
          if (selected == null) return false;
          return tx.createdAt.year == selected.year &&
              tx.createdAt.month == selected.month &&
              tx.createdAt.day == selected.day;
        }).toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TableCalendar(
              locale: 'ar_EG',
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2035, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              eventLoader: (day) => state.transactions.where((tx) {
                return tx.createdAt.year == day.year &&
                    tx.createdAt.month == day.month &&
                    tx.createdAt.day == day.day;
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text(
              _selectedDay == null
                  ? 'اختر يوماً لعرض المعاملات'
                  : 'معاملات ${formatTransactionDate(_selectedDay!)}',
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),
            if (_selectedDay != null && transactions.isEmpty)
              const Text('لا توجد معاملات في هذا اليوم',
                  textAlign: TextAlign.right),
            ...transactions.map(
              (tx) => Card(
                child: ListTile(
                  title: Text(tx.title, textAlign: TextAlign.right),
                  subtitle: Text(tx.note, textAlign: TextAlign.right),
                  trailing: Text(formatMoney(tx.amount)),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
