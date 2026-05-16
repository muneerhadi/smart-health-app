import 'package:flutter/material.dart';
import 'screens/dashboard_page.dart';
import 'screens/heart_rate_page.dart';
import 'screens/details_page.dart';
import 'screens/feedback_page.dart';

void main() {
  runApp(const SmartHealthApp());
}

class SmartHealthApp extends StatelessWidget {
  const SmartHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Health Monitor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00C8B4),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      // Named routes (Bonus Task)
      initialRoute: '/',
      onGenerateRoute: (settings) {
        // Bonus Task: onGenerateRoute with argument handling
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const DashboardPage(),
            );
          case '/heart-rate':
            return MaterialPageRoute(
              builder: (_) => const HeartRatePage(),
            );
          case '/details':
            final int heartRate = settings.arguments as int? ?? 78;
            return MaterialPageRoute(
              builder: (_) => DetailsPage(heartRate: heartRate),
            );
          case '/feedback':
            final int heartRate = settings.arguments as int? ?? 78;
            return MaterialPageRoute(
              builder: (_) => FeedbackPage(heartRate: heartRate),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const DashboardPage(),
            );
        }
      },
    );
  }
}
