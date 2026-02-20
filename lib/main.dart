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
      name: 'RAMATU ZAKARI MOHAMMED', // Change this to your name
      title: '300 Level IT in EDUCATION Student', // Change your title
      bio: 'I am a passionate IT in EDUCATION student with interest in mobile app development. Currently learning Flutter to build beautiful cross-platform applications.', // Change your bio
      skills: ['Flutter', 'Dart', 'Firebase', 'Git', 'REST APIs', 'UI/UX Design'],
      education: [
        Education(
          institution: 'Valley View University',
          degree: 'BSc. Computer Science',
          year: '2023-Present',
        ),
        // Add more education if needed
        // Education(
        //   institution: 'Your High School',
        //   degree: 'High School Diploma',
        //   year: '2019-2023',
        // ),
      ],
    );

    return MaterialApp(
      title: 'My Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 4,
        ),
      ),
      home: PortfolioScreen(data: portfolioData),
      debugShowCheckedModeBanner: false,
    );
  }
}