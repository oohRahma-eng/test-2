import 'package:flutter/material.dart';
import 'screens/portfolio_screen.dart';
import 'models/portfolio_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create your portfolio data
    final portfolioData = PortfolioData(
      name: 'RAMATU ZAKARI MOHAMMED',
      title: '300 Level IT in EDUCATION Student',
      bio: 'I am a passionate IT in EDUCATION student with interest in mobile app development. Currently learning Flutter to build beautiful cross-platform applications.',
      skills: ['Flutter', 'Dart', 'Firebase', 'Git', 'REST APIs', 'UI/UX Design'],
      education: [
        Education(
          institution: 'Valley View University',
          degree: 'BSc. Computer Science',
          year: '2023-Present',
        ),
      ],
    );

    return MaterialApp(
      title: 'Professional Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: PortfolioScreen(data: portfolioData),
      debugShowCheckedModeBanner: false,
    );
  }
}