import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Recipe Explorer')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 55,
                backgroundColor: Color(0xFFDCEFE3),
                child: Icon(
                  Icons.restaurant_menu,
                  size: 55,
                  color: Color(0xFF26734D),
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'Recipe Explorer',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                'Discover delicious recipes from around the world.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              _infoTile('Developer', 'Sujan Khadka'),
              _infoTile('Student ID', '********78'),
              _infoTile('University', 'Kyungsung University'),
              _infoTile('Department', 'Global IT Engineering'),
              _infoTile('Course', 'Mobile App Design'),
              _infoTile('Project', 'Final Project 2026'),

              const SizedBox(height: 25),

              const Text(
                'Built with Flutter and TheMealDB API',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
