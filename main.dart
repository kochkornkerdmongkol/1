import 'package:flutter/material.dart';
import 'namproject/calendar_widget.dart';
import 'namproject/name_project_ui.dart';
import 'namproject/name_project.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // คำนวณจำนวนวันของเดือนปัจจุบัน
    final now = DateTime.now();
    final daysThisMonth = DateUtils.getDaysInMonth(now.year, now.month);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Combined App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        // ✅ ต้องใส่ daysInMonth เสมอ
        '/': (_) => CalendarWidget(daysInMonth: daysThisMonth),

        '/project': (_) => NameProjectUI(
          project: NameProject(
            title: 'Name Project',
            countdowns: 45,
            progress: 100.0,
            appointment: DateTime(2025, 7, 22),
          ),
        ),
      },
    );
  }
}
