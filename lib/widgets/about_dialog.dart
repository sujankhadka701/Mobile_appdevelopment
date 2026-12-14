
import 'package:flutter/material.dart';

void showAboutAppDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    icon: const Icon(Icons.close),
                  ),
                ),

                const CircleAvatar(
                  radius: 58,
                  backgroundColor: Color(0xFFF5E4DF),
                  backgroundImage:
                      AssetImage('assets/images/profile.png'),
                ),

                const SizedBox(height: 16),

                const Text(
                  'KHADKA SUJAN',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Student ID: 2024791078',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 12),

                const Chip(
                  avatar: Icon(
                    Icons.restaurant_menu,
                    color: Color(0xFF9C3D33),
                  ),
                  label: Text('SUJAN KITCHEN'),
                  backgroundColor: Color(0xFFFFEDE7),
                ),

                const Divider(height: 32),

                _infoRow(
                  Icons.school,
                  'University',
                  'Kyungsung University',
                ),

                _infoRow(
                  Icons.computer,
                  'Department',
                  'Global IT Engineering',
                ),

                _infoRow(
                  Icons.menu_book,
                  'Subject',
                  'Mobile App Programming',
                ),

                _infoRow(
                  Icons.phone_android,
                  'Application',
                  'SUJAN KITCHEN',
                ),

                _infoRow(
                  Icons.storage,
                  'Recipe Data',
                  'TheMealDB API',
                ),

                const SizedBox(height: 16),

                const Text(
                  'Discover delicious recipes, explore different '
                  'cuisines, and save your favorite meals!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _infoRow(IconData icon, String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: const Color(0xFF9C3D33)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
