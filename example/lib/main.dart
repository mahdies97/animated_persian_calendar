import 'package:animated_persian_calendar/animated_persian_calendar.dart';
import 'package:animated_persian_calendar/calendar/date_picker.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PersianCalendar(title: 'Flutter Demo Home Page'),
    );
  }
}

class PersianCalendar extends StatefulWidget {
  final String title;

  const PersianCalendar({super.key, required this.title});

  @override
  State<PersianCalendar> createState() => _PersianCalendarState();
}

class _PersianCalendarState extends State<PersianCalendar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: TextButton(
          onPressed: () {
            AnimatedPersianCalendar.open(context);
          },
          child: Text('open'),
        ),
      ),
    );
  }
}
