import 'package:material_ui/material_ui.dart';

class NavSectionItem {
  const NavSectionItem({
    required this.label,
    required this.sectionKey,
    required this.icon,
  });

  final String label;
  final GlobalKey sectionKey;
  final IconData icon;
}
