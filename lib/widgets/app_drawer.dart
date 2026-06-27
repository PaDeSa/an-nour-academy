import 'package:flutter/material.dart';
import '../screens/khassida_list_screen.dart';
import '../screens/placeholder_screen.dart';
import '../theme/app_theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, this.currentTitle});

  final String? currentTitle;

  static const List<(IconData, String)> items = [
    (Icons.home, 'Accueil'),
    (Icons.newspaper, 'Actualités'),
    (Icons.abc, 'Apprendre à lire le Coran'),
    (Icons.mosque, 'Enseignements du Prophète'),
    (Icons.history_edu, 'Enseignements de Serigne Touba'),
    (Icons.library_music, 'Khassidas'),
    (Icons.calendar_month, 'Calendrier musulman'),
    (Icons.celebration, 'Événements religieux'),
  ];

  void _navigate(BuildContext context, String title) {
    Navigator.pop(context); // ferme le drawer
    if (title == 'Accueil') {
      Navigator.popUntil(context, (route) => route.isFirst);
      return;
    }
    if (title == currentTitle) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => title == 'Khassidas'
            ? const KhassidaListScreen()
            : PlaceholderScreen(title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [kPrimaryGreen, Color(0xFF0F5C29)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.school, color: Colors.white, size: 28),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Xam Xam Academy',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: items.map((item) {
                final (icon, title) = item;
                final isSelected = title == currentTitle;
                return ListTile(
                  leading: Icon(
                    icon,
                    color: isSelected ? kPrimaryGreen : null,
                  ),
                  title: Text(
                    title,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: kPrimaryGreen,
                  selectedTileColor: kPrimaryGreen.withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onTap: () => _navigate(context, title),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
