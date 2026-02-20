import 'package:flutter/material.dart';
import '../widgets/header_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/education_section.dart';
import '../models/portfolio_data.dart';

class PortfolioScreen extends StatelessWidget {
  final PortfolioData data;
  
  const PortfolioScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Professional Portfolio'),
        elevation: 4,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderSection(name: data.name, title: data.title),
              const SizedBox(height: 32),
              
              // Bio section
              const Text(
                'About Me',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                data.bio,
                style: TextStyle(fontSize: 16, color: Colors.grey[800]),
              ),
              const SizedBox(height: 24),
              
              SkillsSection(skills: data.skills),
              const SizedBox(height: 24),
              
              EducationSection(education: data.education),
            ],
          ),
        ),
      ),
    );
  }
}